"""Smoke-test each portable MLIR operation through the RV64 object writer."""
import json
import os
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory
from ame import ROOT
from runtime import compiler_tools
from toolchain import paths
from ztt_lower import SPEC, bank_for_field, lower

def sample(row):
    name=row['name']
    form=row['form']
    header='  func.func private @sample_'+name.replace('.','_')+'(%arg: i64)'
    scalar=form in ('get','extract','acquire')
    lines=[header+(' -> i64 {' if scalar else ' {')]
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

def check():
    tools=paths(ROOT)
    env=dict(os.environ)
    loader='DYLD_LIBRARY_PATH' if sys.platform=='darwin' else 'LD_LIBRARY_PATH'
    env[loader]=os.pathsep.join(filter(None,[str(tools['llvm'].parent/'lib'),os.getenv('AME_MLIR_LIB','/private/tmp/engram-mlir-20-lib/lib'),env.get(loader)]))
    run,_,_,assemble=compiler_tools(tools['llvm'],tools['config'].parent/'common',env)
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        aliases='!m = !llvm.target<"riscv.ztt.matrix", i32, 4, 4>\n!a = !llvm.target<"riscv.ztt.acc", i32, 4, 4>\n'
        (d/'all.mlir').write_text(aliases+'module {\n'+'\n'.join(sample(row) for row in SPEC.values())+'\n}\n')
        run(tools['mlir']/'mlir-opt','--allow-unregistered-dialect',d/'all.mlir','-o',d/'parsed.mlir')
        _,asm=lower((d/'parsed.mlir').read_text())
        if set(re.findall(r'# ([\w.]+)$',asm,re.M))!=set(SPEC):
            raise ValueError('missing lowered operation')
        (d/'all.s').write_text(asm)
        assemble(d/'all.s',d/'all.o')
        elf=(d/'all.o').read_bytes()
        if elf[:6]!=b'\x7fELF\x02\x01' or int.from_bytes(elf[18:20],'little')!=243:
            raise ValueError('invalid RV64 ELF object')
        return {'lowered_to_rv64_object':len(SPEC),'gem5_executed_by_this_test':0}

if __name__=='__main__':
    print(json.dumps(check()))
