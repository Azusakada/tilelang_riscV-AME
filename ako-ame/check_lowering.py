"""Smoke-test each portable MLIR operation through the RV64 object writer.

Covers the external ``.s`` leaf form, the ``ame.inline`` inline-assembly form and
``ame.subreg`` register aliases, and checks that both forms encode every
operation to the same 32-bit word.
"""
import json
import os
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory
from ame import ROOT
from runtime import compiler_tools
from toolchain import paths
from ztt_lower import SPEC, bank_for_field, inline_mnemonics, lower

TILE='!llvm.target<"riscv.ztt.matrix", i32, 4, 4>'
ACC='!llvm.target<"riscv.ztt.acc", i32, 4, 4>'
ALIASES='!m = '+TILE+'\n!a = '+ACC+'\n'
SUBREG_LOW,SUBREG_HIGH=9,31


def sample(row, attrs=''):
    """A straight-line helper that exercises one operation of the encoding table."""
    name=row['name']
    form=row['form']
    scalar=form in ('get','extract','acquire')
    header='  func.func private @sample_'+name.replace('.','_')+'(%arg: i64)'+(' -> i64' if scalar else '')
    lines=[header+((' '+attrs) if attrs else '')+' {']
    operands=[]
    types=[]
    for field in row['args']:
        if field=='rd':
            continue
        bank=bank_for_field(field)
        if bank=='scalar':
            value,typ='%arg','i64'
        else:
            value,typ='%'+field,('!a' if bank=='acc' else '!m')
            lines.append('    '+value+' = llvm.mlir.undef : '+typ)
        operands.append(value)
        types.append(typ)
    if form in ('store','release'):
        prefix,result='','()'
    elif form=='zip':
        prefix,result='%v:2 = ','(!m, !m)'
    else:
        prefix,result='%v = ',('i64' if scalar else types[0])
    op=name if name.startswith('ame.') else 'ame.'+name
    lines.append('    '+prefix+'"'+op+'"('+', '.join(operands)+') : ('+', '.join(types)+') -> '+result)
    return '\n'.join([*lines,'    return'+(' %v : i64' if scalar else ''),'  }'])


def module(bodies):
    return ALIASES+'module {\n'+'\n'.join(bodies)+'\n}\n'


def subreg_helper(reg):
    """Load into matrix register ``reg`` by naming its aligned group and stepping.

    ``%group<N>`` must name a 4-aligned register, so registers that are not a
    group base are reached with an ``ame.subreg`` offset of 1..3.
    """
    base=reg-reg%4
    group=f'%group{base}'
    lines=[f'  func.func private @subreg_{reg}(%src: i64) attributes {{ame.inline}} {{',
           f'    {group} = llvm.mlir.undef : !m']
    if reg%4:
        lines.append(f'    %lane = "ame.subreg"({group}) {{offset = {reg%4} : i64}} : (!m) -> !m')
        lines.append('    %r = "ame.mls.rm"(%lane, %src) : (!m, i64) -> !m')
    else:
        lines.append(f'    %r = "ame.mls.rm"({group}, %src) : (!m, i64) -> !m')
    lines+=['    return','  }']
    return '\n'.join(lines)


def words(text, marker=''):
    """``(mnemonic, word)`` rows in emission order, tagged ``# <marker><name>``.

    A raw ``.word 0x...`` yields its word. A ``.insn r`` still carries ``$N``
    placeholders for the scalar fields LLVM allocates, so its word is not known
    here; the row carries ``None`` and ``encode_insn()`` resolves it against a
    concrete register map for the byte-level comparison.
    """
    rows=[(name,word) for word,name in re.findall(r'\.word 0x([0-9a-f]{8})\s+# '+re.escape(marker)+r'([\w.]+)',text)]
    rows+=[(name,None) for _,name in insns(text,marker)]
    return rows


def insns(text, marker=''):
    """``(mnemonic, operands)`` for every ``.insn r`` row in emission order."""
    return re.findall(r'\.insn r ([^\n#]*?)\s+# '+re.escape(marker)+r'([\w.]+)',text)


def encode_insn(operands, registers):
    """Assemble one ``.insn r`` with each ``$N`` replaced by ``registers[N]``."""
    def concrete(m):
        if int(m[1]) not in registers:
            raise ValueError('$'+m[1]+' has no concrete register')
        return registers[int(m[1])]
    return assemble_word('.insn r '+re.sub(r'\$(\d+)',concrete,operands))


def scalar_registers(name, word):
    """``$N`` index -> ``x<num>`` for one operation, taken from a 32-bit ``word``.

    Mirrors the inline form's contract: ``$0`` is the rd that a get/extract/
    acquire form produces, then every scalar operand follows in encoding-table
    ``args`` order. The register numbers are read from the external ``word``.
    """
    entry=SPEC[name]
    produced=entry['form'] in ('get','extract','acquire')
    out={}
    if produced:
        low=entry['fields']['rd'][1]
        out[0]='x%d'%((word>>low)&0x1f)
    for field in entry['args']:
        if bank_for_field(field)!='scalar' or (produced and field=='rd'):
            continue
        low=entry['fields'][field][1]
        out[len(out)]='x%d'%((word>>low)&0x1f)
    return out


def assemble_word(text):
    """The 32-bit word ``llvm-mc`` produces for one instruction, as hex."""
    tools=paths(ROOT)
    env=dict(os.environ)
    loader='DYLD_LIBRARY_PATH' if sys.platform=='darwin' else 'LD_LIBRARY_PATH'
    env[loader]=os.pathsep.join(filter(None,[str(tools['llvm'].parent/'lib'),os.getenv('AME_MLIR_LIB',str(tools['mlir'].parent/'lib')),env.get(loader)]))
    run,_,_,assemble=compiler_tools(tools['llvm'],tools['config'].parent/'common',env,clang=tools['clang'])
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        (d/'w.s').write_text('.option norvc\n'+text+'\n')
        assemble(d/'w.s',d/'w.o')
        run(tools['llvm']/'llvm-objcopy','--dump-section','.text='+str(d/'text.bin'),d/'w.o')
        return '%08x'%int.from_bytes((d/'text.bin').read_bytes()[:4],'little')


def destination_register(word):
    """The matrix register an ``mls.rm`` encoding writes, from its md field."""
    high,low=SPEC['mls.rm']['fields']['md']
    return (int(word,16)>>low)&((1<<(high-low+1))-1)


def check():
    tools=paths(ROOT)
    env=dict(os.environ)
    loader='DYLD_LIBRARY_PATH' if sys.platform=='darwin' else 'LD_LIBRARY_PATH'
    env[loader]=os.pathsep.join(filter(None,[str(tools['llvm'].parent/'lib'),os.getenv('AME_MLIR_LIB',str(tools['mlir'].parent/'lib')),env.get(loader)]))
    run,_,_,assemble=compiler_tools(tools['llvm'],tools['config'].parent/'common',env,clang=tools['clang'])
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        # --- external form: canonical text, assembled to an RV64 object ---------
        (d/'ext.mlir').write_text(module([sample(row) for row in SPEC.values()]))
        run(tools['mlir']/'mlir-opt','--allow-unregistered-dialect',d/'ext.mlir','-o',d/'ext-parsed.mlir')
        _,asm=lower((d/'ext-parsed.mlir').read_text())
        external=dict(words(asm))
        if len(words(asm))!=len(SPEC) or set(external)!=set(SPEC):
            raise ValueError('missing lowered operation')
        (d/'all.s').write_text(asm)
        assemble(d/'all.s',d/'all.o')
        elf=(d/'all.o').read_bytes()
        if elf[:6]!=b'\x7fELF\x02\x01' or int.from_bytes(elf[18:20],'little')!=243:
            raise ValueError('invalid RV64 ELF object')
        # --- inline form: source spelling, one llvm.inline_asm per operation ----
        # mlir-opt renumbers SSA values when it parses, so the inline form is
        # lowered from the source text first and only the result is parsed.
        helpers=[subreg_helper(reg) for reg in range(SUBREG_LOW,SUBREG_HIGH+1)]
        (d/'inl.mlir').write_text(module([sample(row,'attributes {ame.inline}') for row in SPEC.values()]+helpers))
        host,extra=lower((d/'inl.mlir').read_text())
        if extra.strip():
            raise ValueError('inline helpers must not emit external leaves')
        # Every instruction is either a raw word or a .insn r; count both.
        total=len(re.findall(r'\.(?:word 0x[0-9a-f]{8}|insn r [^\n#]*?)\s+# ame:[\w.]+',host))
        if total!=len(SPEC)+len(helpers):
            raise ValueError('unexpected number of inline instructions')
        # Each operation's inline encoding is its ``$N`` placeholders filled with
        # the scalar registers of its external word; the two must then be equal.
        # Equal neighbouring ``$N`` mean one SSA value feeds both fields (the
        # sample passes %arg to every scalar operand), as in the external word.
        inline={}
        for operands,name in insns(host,'ame:'):
            regs=scalar_registers(name,int(external[name],16))
            numbers=sorted({int(n) for n in re.findall(r'\$(\d+)',operands)})
            if numbers!=list(range(len(set(regs.values())))):
                raise ValueError(f'{name}: inline operands {operands} do not use $0..${len(set(regs.values()))-1}')
            # Index N is the Nth distinct scalar operand, so map it to the Nth
            # distinct register of the external word (fields sharing a value
            # share a register there too).
            distinct=sorted(set(regs.values()),key=lambda r:list(regs.values()).index(r))
            inline.setdefault(name,encode_insn(operands,{i:r for i,r in enumerate(distinct)}))
        for name,word in words(host,'ame:'):
            if word is not None:
                inline.setdefault(name,word)
        if set(inline)!=set(SPEC):
            raise ValueError('inline form did not cover every operation')
        mismatched=sorted(name for name in SPEC if inline[name]!=external[name])
        if mismatched:
            raise ValueError('inline encodings differ from external: '+', '.join(mismatched))
        # Every subreg helper writes the matrix register its ame.subreg names.
        # The one-instruction mls.rm sample only writes register 0, so the set of
        # registers written by any mls.rm row must cover the helper range.
        written={destination_register(encode_insn(o,{0:'x10'})) for o,n in insns(host,'ame:') if n=='mls.rm'}
        reached=sorted(r for r in written if SUBREG_LOW<=r<=SUBREG_HIGH)
        if reached!=list(range(SUBREG_LOW,SUBREG_HIGH+1)):
            raise ValueError('ame.subreg did not reach every matrix register in %d..%d'%(SUBREG_LOW,SUBREG_HIGH))
        # --- the inline host must survive parse, translate, always-inline, llc --
        (d/'host.mlir').write_text(host)
        run(tools['mlir']/'mlir-opt','--allow-unregistered-dialect',d/'host.mlir','-o',d/'inl-parsed.mlir')
        host=(d/'inl-parsed.mlir').read_text()
        if host.count("llvm.inline_asm")!=total:
            raise ValueError('inline assembly did not survive parsing')
        (d/'llvm.in.mlir').write_text(host)
        run(tools['mlir']/'mlir-opt',d/'llvm.in.mlir','--pass-pipeline=builtin.module(convert-func-to-llvm,reconcile-unrealized-casts)','-o',d/'llvm.mlir')
        run(tools['mlir']/'mlir-translate','--mlir-to-llvmir',d/'llvm.mlir','-o',d/'before-inline.ll')
        run(tools['mlir']/'opt','-passes=always-inline','-S',d/'before-inline.ll','-o',d/'kernel.ll')
        ir=(d/'kernel.ll').read_text()
        if len(inline_mnemonics(ir))!=total:
            raise ValueError('inline_mnemonics did not recover every inline instruction')
        run(tools['llvm']/'llc','-O2','-mtriple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh','-target-abi=lp64d','-code-model=medium','-filetype=obj',d/'kernel.ll','-o',d/'inline.o')
    return {'lowered_to_rv64_object':len(SPEC),'inline_asm_ops':len(SPEC),
            'subregisters':'[%d, %d]'%(SUBREG_LOW,SUBREG_HIGH),'inline_encodings_match_external':True,
            'gem5_executed_by_this_test':0}


if __name__=='__main__':
    print(json.dumps(check()))
