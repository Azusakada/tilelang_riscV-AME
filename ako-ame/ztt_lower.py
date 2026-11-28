"""Lower scalar-ABI AME helpers in canonical MLIR using the BOSC v0.6 encoding table."""
import json
from pathlib import Path
import re

SPEC = {row['name']:row for row in json.loads((Path(__file__).with_name('knowledge')/'boscztt-v0.6.json').read_text())}
FUNC = re.compile(r'^  func.func (?:private )?@([\w.$-]+)\(([^\n]*)\)( -> i64)? \{\n(.*?)^  \}',re.M|re.S)
TYPE = r'!llvm\.target<"riscv\.ztt\.(matrix|acc)", (?:i8|i16|i32|bf16|f16|f32), 4, 4>'
OP = re.compile(r'(?:(%\w+)(:2)? = )?"ame\.([\w.]+)"\(([^)]*)\) : \((.*?)\) -> (.*)')
SCALAR_TEMPS=(5,6,7,28,29,30,31)


def referenced(value, lines):
    return any(re.search(re.escape(value)+r'(?![\w#])',line) for line in lines)


def bank_for_field(field):
    if field in ('rd','rs1','rs2'):
        return 'scalar'
    return 'acc' if field in ('acc','ad') else 'matrix'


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


def lower_leaf(symbol, args, signature, body):
    values={}
    counts={'matrix':0,'acc':0}
    lines=['.text','.p2align 4',f'.globl {symbol}',f'{symbol}:']
    for i,item in enumerate(args.split(', ') if args else []):
        m=re.fullmatch(r'(%\w+): (i64|!llvm\.ptr)',item)
        if not m or i>=8:
            raise ValueError(f'{symbol}: expected up to eight pointer/i64 arguments')
        values[m[1]]=('scalar',i+10)
    instructions=[s.strip() for s in body.strip().splitlines()]
    for pos,line in enumerate(instructions):
        rest=instructions[pos+1:]
        if line.startswith('return') and not rest:
            if signature:
                m=re.fullmatch(r'return (%.+) : i64',line)
                if not m or values[m[1]][0]!='scalar':
                    raise ValueError('expected an i64 return value')
                lines.append(f'  mv a0, x{values[m[1]][1]}')
            elif line!='return':
                raise ValueError('expected a void return')
            continue
        undef=re.fullmatch(r'(%\w+) = llvm.mlir.undef : '+TYPE,line)
        if undef:
            bank=undef[2]
            stride,limit=(4,32) if bank=='matrix' else (1,4)
            reg=counts[bank]*stride
            if reg>=limit:
                raise ValueError(f'{symbol}: portable {bank} register budget exceeded')
            values[undef[1]]=(bank,reg)
            counts[bank]+=1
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
        form=entry['form']
        if form in ('get','extract','acquire'):
            if not result or pair or rtype!='i64':
                raise ValueError(f'{name}: expected one i64 result')
            live={reg for value,(bank,reg) in values.items() if bank=='scalar' and referenced(value,rest)}
            free=next((n for n in SCALAR_TEMPS if n not in live),None)
            if free is None:
                raise ValueError(f'{name}: scalar register budget exceeded')
            values[result]=('scalar',free)
            regs.insert(0,values[result])
        elif form in ('store','release'):
            if result or rtype!='()':
                raise ValueError(f'{name}: expected no result')
        else:
            arity=2 if form=='zip' else 1
            banks=re.findall(TYPE,rtype)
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
        word=encode(entry,regs)
        lines.append(f'  .word 0x{word:08x}  # {name}')
    return '\n'.join(lines+['  ret',''])


def lower(text):
    leaves=[]
    def replace(match):
        name,args,signature,body=match.groups()
        if '"ame.' not in body:
            return match[0]
        leaves.append(lower_leaf(name,args,signature,body))
        return f'  func.func private @{name}({args}){signature or ""}'
    host=FUNC.sub(replace,text)
    if '"ame.' in host:
        raise ValueError('portable AME lowering expects straight-line scalar-ABI tile helpers')
    return host,'\n'.join(leaves)
