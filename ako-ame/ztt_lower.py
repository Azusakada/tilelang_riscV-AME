"""Lower scalar-ABI AME helpers in canonical MLIR using the BOSC v0.6 encoding table."""
import json
from pathlib import Path
import re

SPEC = {row['name']:row for row in json.loads((Path(__file__).with_name('knowledge')/'boscztt-v0.6.json').read_text())}
FUNC = re.compile(r'^  func.func (?:private )?@([\w.$-]+)\(([^\n]*)\)( -> i64)?( attributes \{[^\n]*\})? \{\n(.*?)^  \}',re.M|re.S)
TYPE = r'!llvm\.target<"riscv\.ztt\.(?:matrix|acc)", (?:i8|i16|i32|bf16|f16|f32), 4, 4>'
BANKED_TYPE = r'!llvm\.target<"riscv\.ztt\.(?P<bank>matrix|acc)", (?:i8|i16|i32|bf16|f16|f32), 4, 4>'
OP = re.compile(r'(?:(%\w+)(:2)? = )?"ame\.([\w.]+)"\(([^)]*)\) : \((.*?)\) -> (.*)')
UNDEF = re.compile(r'(?P<name>%\w+) = llvm\.mlir\.undef : '+BANKED_TYPE+r'$')
# %lane = "ame.subreg"(%base) {offset = k : i64} : (!m) -> !m   (register alias, emits nothing)
SUBREG = re.compile(r'(?P<dst>%\w+) = "ame\.subreg"\((?P<base>%\w+)\) \{offset = (?P<offset>\d+) : i64\} : \((?P<kind>'+TYPE+r')\) -> (?P=kind)$')
GROUP_NAME = re.compile(r'%group(\d+)$')
SCALAR_TEMPS=(5,6,7,28,29,30,31)
# Marker that lets inline_mnemonics() read inline instructions back out of the final LLVM IR.
MARK='ame:'


def referenced(value, lines):
    return any(re.search(re.escape(value)+r'(?![\w#])',line) for line in lines)


def bank_for_field(field):
    if field in ('rd','rs1','rs2'):
        return 'scalar'
    return 'acc' if field in ('acc','ad') else 'matrix'


def bank_limit(bank):
    return 32 if bank=='matrix' else 4


def tile_bank(raw):
    m=re.fullmatch(BANKED_TYPE,raw)
    return m['bank'] if m else None


def subreg_register(base, offset, symbol):
    """Physical register ``base + offset`` after the 0..3 and < 32 range checks."""
    if not 0<=offset<=3:
        raise ValueError(f'{symbol}: ame.subreg offset must be in 0..3, got {offset}')
    if not 0<=base[1]+offset<bank_limit(base[0]):
        raise ValueError(f'{symbol}: ame.subreg {base[0]} register {base[1]} + {offset} exceeds the bank')
    return (base[0], base[1]+offset)


def named_group(name, bank, symbol):
    """``%group<N>`` names aligned physical register N; other undefs return None."""
    g=GROUP_NAME.fullmatch(name)
    if not g:
        return None
    stride=4 if bank=='matrix' else 1
    number=int(g[1])
    if number%stride or not 0<=number<bank_limit(bank):
        raise ValueError(f'{symbol}: {name} is not an aligned {bank} register')
    return (bank,number)


def split_operands(text):
    """Split a comma list on commas that are not inside <...>."""
    out=[];depth=0;cur=''
    for ch in text:
        if ch=='<': depth+=1
        elif ch=='>': depth-=1
        if ch==',' and depth==0:
            out.append(cur.strip());cur=''
        else: cur+=ch
    if cur.strip(): out.append(cur.strip())
    return out


def is_inline(attrs):
    return bool(attrs and re.search(r'[{, ]ame\.inline[,}]',attrs))


def encode(entry, registers):
    word=int(entry['match'],16)
    if len(entry['args'])!=len(registers):
        raise ValueError(f'{entry["name"]}: expected operands {entry["args"]}')
    for field, (bank, number) in zip(entry['args'],registers):
        high,low=entry['fields'][field]
        if bank!=bank_for_field(field) or not 0<=number<1<<(high-low+1):
            raise ValueError(f'{entry["name"]}: invalid {field} register {bank} {number}')
        word|=number<<low
    return word


def schedule_leaf(symbol, args, signature, body):
    """Resolve every helper operand to a physical register.

    Returns one row per emitted instruction as ``(word, name, registers, scalars, result)``:
    ``word`` is the 32-bit encoding, ``name`` the mnemonic, ``registers`` the
    (bank, number) pairs in encoding-table ``args`` order, ``scalars`` the SSA
    name feeding each scalar operand and ``result`` the SSA name that receives
    the i64 value of a get/extract/acquire form. The trailing ``return`` of an
    i64 helper becomes the row ``('return', scalar)``. Both the external and
    inline forms consume these rows, so they cannot disagree on an encoding.
    """
    values={}
    counts={'matrix':0,'acc':0}
    for i,item in enumerate(args.split(', ') if args else []):
        m=re.fullmatch(r'(%\w+): (i64|!llvm\.ptr)',item)
        if not m or i>=8:
            raise ValueError(f'{symbol}: expected up to eight pointer/i64 arguments')
        values[m[1]]=('scalar',i+10)
    instructions=[s.strip() for s in body.strip().splitlines()]
    rows=[]
    for pos,line in enumerate(instructions):
        rest=instructions[pos+1:]
        if line.startswith('return') and not rest:
            if signature:
                m=re.fullmatch(r'return (%.+) : i64',line)
                if not m or values[m[1]][0]!='scalar':
                    raise ValueError('expected an i64 return value')
                rows.append(('return',values[m[1]][1],m[1]))
            elif line=='return':
                rows.append(('return',None,None))
            else:
                raise ValueError('expected a void return')
            continue
        undef=UNDEF.fullmatch(line)
        if undef:
            name,bank=undef['name'],undef['bank']
            named=named_group(name,bank,symbol)
            if named is not None:
                values[name]=named
                continue
            stride,limit=(4,32) if bank=='matrix' else (1,4)
            reg=counts[bank]*stride
            if reg>=limit:
                raise ValueError(f'{symbol}: portable {bank} register budget exceeded')
            values[name]=(bank,reg)
            counts[bank]+=1
            continue
        sub=SUBREG.fullmatch(line)
        if sub:
            dst,base,offset=sub['dst'],sub['base'],int(sub['offset'])
            bank=tile_bank(sub['kind'])
            if base not in values or values[base][0]!=bank:
                raise ValueError(f'{symbol}: ame.subreg base {base} is not a {bank} register')
            values[dst]=subreg_register(values[base],offset,symbol)
            continue
        op=OP.fullmatch(line)
        if not op:
            raise ValueError(f'{symbol}: unsupported operation: {line}')
        if (op[3] not in SPEC and 'ame.'+op[3] not in SPEC):
            raise ValueError(f'{symbol}: unsupported tile helper operation: {line}')
        result,pair,name,operands,_,rtype=op.groups()
        name=name if name in SPEC else 'ame.'+name
        entry=SPEC[name]
        args=operands.split(', ') if operands else []
        regs=[values[arg] for arg in args]
        scalars=[arg if values[arg][0]=='scalar' else None for arg in args]
        form=entry['form']
        produced=None
        if form in ('get','extract','acquire'):
            if not result or pair or rtype!='i64':
                raise ValueError(f'{name}: expected one i64 result')
            live={reg for value,(bank,reg) in values.items() if bank=='scalar' and referenced(value,rest)}
            free=next((n for n in SCALAR_TEMPS if n not in live),None)
            if free is None:
                raise ValueError(f'{name}: scalar register budget exceeded')
            values[result]=('scalar',free)
            regs.insert(0,values[result])
            scalars.insert(0,result)
            produced=result
        elif form in ('store','release'):
            if result or rtype!='()':
                raise ValueError(f'{name}: expected no result')
        else:
            arity=2 if form=='zip' else 1
            banks=re.findall(BANKED_TYPE,rtype)
            if not result or bool(pair)!=(arity==2) or len(banks)!=arity or len(args)<arity:
                raise ValueError(f'{name}: expected {arity} tile result(s)')
            if arity==2 and regs[0]==regs[1]:
                raise ValueError(f'{name}: zip requires two distinct registers')
            for i in range(arity):
                if referenced(args[i],rest):
                    raise ValueError(f'{name}: old tied destination {args[i]} remains live')
                if banks[i]!=regs[i][0]:
                    raise ValueError(f'{name}: result register bank mismatch')
                values[result+(f'#{i}' if pair else '')]=values.pop(args[i])
        rows.append((encode(entry,regs),name,regs,scalars,produced))
    return rows


def lower_leaf(symbol, args, signature, body):
    """External form: one self-contained ``.s`` leaf with a scalar ABI."""
    lines=['.text','.p2align 4',f'.globl {symbol}',f'{symbol}:']
    for row in schedule_leaf(symbol,args,signature,body):
        if row[0]=='return':
            # The last row names the scalar returned in a0; None ends a void leaf.
            if row[1] is not None:
                lines.append('  mv a0, x%d'%row[1])
            continue
        lines.append('  .word 0x%08x  # %s'%(row[0],row[1]))
    return '\n'.join(lines+['  ret',''])


def inline_leaf(symbol, args, signature, body):
    """Inline form: the same encodings as ``llvm.inline_asm`` in a straight-line body.

    Matrix and accumulator registers are physical state that persists between asm
    blocks; ``has_side_effects`` plus ``~{memory}`` keeps the blocks ordered and
    stops LLVM from inventing values for them. Scalars stay SSA: every scalar
    field is a register-allocated ``.insn r`` operand, so no ``mv`` to or from a
    fixed register and no scalar clobber is needed. The mnemonic rides along in
    a trailing comment so inline_mnemonics() can recover it from the final LLVM IR.
    """
    lines=[]
    for row in schedule_leaf(symbol,args,signature,body):
        if row[0]=='return':
            # The last row names the SSA value returned; None ends a void helper.
            lines.append('    return'+('' if row[2] is None else ' %s : i64'%row[2]))
            continue
        word,name,regs,scalars,produced=row
        # $0 is the produced rd of a get/extract/acquire form; scalar inputs
        # are deduplicated after it, in "r" constraint order.
        inputs=[]        # SSA operands, in "r" constraint order
        constraints=['=r'] if produced else []
        source={}        # SSA operand -> index of its "r" input
        if produced:
            source[produced]=0
        for scalar in scalars:
            if scalar is None or scalar==produced:
                continue
            if scalar not in source:
                source[scalar]=len(inputs)+(1 if produced else 0)
                inputs.append(scalar)
                constraints.append('r')
        if not source:
            # No scalar register: the word is complete as it stands.
            text=['.word 0x%08x  # %s%s'%(word,MARK,name)]
        else:
            # .insn r names the rd, rs1 and rs2 bit fields. A field the table
            # assigns to a scalar operand is left to the register allocator; any
            # other field (matrix/acc number, or a fixed sub-opcode) keeps its
            # value from the word.
            scalar_at={SPEC[name]['fields'][f][1]:s for f,s in zip(SPEC[name]['args'],scalars)}
            def operand(low):
                scalar=scalar_at.get(low)
                return '$%d'%source[scalar] if scalar is not None else 'x%d'%((word>>low)&0x1f)
            text=['.insn r %d, %d, %d, %s, %s, %s  # %s%s'%(
                word&0x7f,(word>>12)&7,(word>>25)&0x7f,
                operand(7),operand(15),operand(20),MARK,name)]
        constraints+=['~{memory}']
        # No comma after the constraints string; operands are comma-separated.
        operands=(' '+', '.join(inputs)) if inputs else ''
        types=', '.join('i64' for _ in inputs)
        prefix=(produced+' = ') if produced else ''
        result='i64' if produced else '()'
        lines.append('    %sllvm.inline_asm has_side_effects "%s", "%s"%s : (%s) -> %s'
                     %(prefix,'\\n'.join(text),','.join(constraints),operands,types,result))
    return '\n'.join(lines)


ALIAS = re.compile(r'^!(\w+) = ('+BANKED_TYPE+r'|!llvm\.ptr)\s*$',re.M)


def alias_table(text):
    """Tile and pointer type aliases declared at the top of ``text``."""
    # BANKED_TYPE has a named group, so read the alias target as group 2 explicitly.
    return {m[1]:m[2] for m in ALIAS.finditer(text)}


def expand_aliases(text, aliases):
    """Replace type aliases so the operand regexes see one spelling.

    ``mlir-opt`` renumbers every SSA value when it parses, which would erase the
    ``%group<N>`` names that pin a helper's physical registers. Helpers are
    therefore lowered from the source spelling, where aliases such as ``!m``
    are still in use.
    """
    for name,target in aliases.items():
        text=re.sub(r'!'+re.escape(name)+r'(?![\w<])',lambda _:target,text)
    return text


def lower(text):
    """Split MLIR into host MLIR and the ``.s`` text of external helpers.

    Helpers carrying ``ame.inline`` keep a body of ``llvm.inline_asm`` and gain
    ``llvm.always_inline``; the LLVM inliner expands them later, so matrix
    registers written by one helper are still live in the next. Other helpers
    become declarations backed by an external leaf, exactly as before.
    """
    leaves=[]
    aliases=alias_table(text)
    def replace(match):
        name,args,signature,attrs,body=match.groups()
        if '"ame.' not in body:
            return match[0]
        args=expand_aliases(args,aliases)
        body=expand_aliases(body,aliases)
        declaration=f'  func.func private @{name}({args}){signature or ""}'
        if is_inline(attrs):
            return declaration+f' attributes {{llvm.always_inline}} {{\n'+inline_leaf(name,args,signature,body)+'\n  }'
        leaves.append(lower_leaf(name,args,signature,body))
        return declaration
    host=FUNC.sub(replace,text)
    if '"ame.' in host:
        raise ValueError('portable AME lowering expects straight-line scalar-ABI tile helpers')
    return host,'\n'.join(leaves)


def inline_mnemonics(llvm_ir):
    """Mnemonics of the Ztt instructions that inline assembly carries in ``llvm_ir``, in order."""
    return re.findall(re.escape(MARK)+r'([\w.]+)',llvm_ir)
