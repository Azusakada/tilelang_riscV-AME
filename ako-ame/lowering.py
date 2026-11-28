"""Translate the Engram leaf ABI and its 4x4 FP32 load/multiply/store subset."""
import re

NAME = r'%[A-Za-z_0-9]+'
LEAF = re.compile(r'^  func.func (?:private )?@(single|product)\((.*?)\) \{\n(.*?)^  \}', re.M | re.S)
VEC = 'vector<4x4xf32>'
TILE = 'memref<4x4xf32>'
VIEW = 'memref<4x4xf32, strided<[4, 1], offset: ?>>'


def emit_leaf(name, params, body):
    # Match the pointer order in prepare.host_lower, which also applies view offsets.
    order = [2, 0, 1] if name == 'single' else list(range(5))
    pointers = {params[i][0]:f'a{a}' for a,i in enumerate(order)}
    types = dict(params)
    symbol = 'agent_tile_mul' if name == 'single' else 'chain_product'
    asm = ['.text', '.p2align 6', f'.globl {symbol}', symbol+':']
    stride = None
    instructions = []
    for line in body.splitlines():
        line = line.split('//')[0].strip()
        if not line or line == 'return':
            continue
        const = re.fullmatch(fr'({NAME}) = arith.constant 16 : i64', line)
        if const and stride is None:
            stride = const[1]
            continue
        op = re.fullmatch(fr'(?:({NAME}) = )?"bosc_ame\.([\w.]+)"\(([^()]*)\) : (.+)',line)
        if not op:
            raise ValueError(f'unsupported leaf instruction: {line}')
        dst, opcode, operands, signature = op.groups()
        args = [x.strip() for x in operands.split(',')]
        instructions.append((dst,opcode,args,signature))
    last_use = {arg:i for i,(_,_,args,_) in enumerate(instructions) for arg in args}
    regs = {}
    for i,(dst,op,a,sig) in enumerate(instructions):
        regs = {v:r for v,r in regs.items() if last_use.get(v,-1)>=i}
        if dst:
            free = next((r for r in ('x0','x4','x8') if r not in regs.values()),None)
            if free is None:
                raise ValueError('unsupported leaf register pressure: more than three live tiles')
        if op=='mlce32.m' and dst and len(a)==2 and a[1]==stride and a[0] in pointers and sig==f'({types[a[0]]}, i64) -> {VEC}':
            fields=f'0x51,{free},{pointers[a[0]]},x24'
        elif op=='mfmul.f.mm' and dst and len(a)==2 and all(v in regs for v in a) and sig==f'({VEC}, {VEC}) -> {VEC}':
            fields=f'0x0c,{free},{regs[a[0]]},{regs[a[1]]}'
        elif op=='msce32.m' and not dst and len(a)==3 and a[0] in regs and a[1] in pointers and a[2]==stride and sig==f'({VEC}, {types[a[1]]}, i64) -> ()':
            fields=f'0x51,{regs[a[0]]},{pointers[a[1]]},x27'
        else:
            raise ValueError(f'unsupported AME operation or operands: {op} {a}')
        if dst:
            regs[dst]=free
        asm.append('  .insn r 0x2b,0,'+fields)
    return '\n'.join(asm+['  ret',''])


def lower(source, case, host_lower):
    fragments = []
    start = 0
    asm = []
    for m in LEAF.finditer(source):
        name,header,body=m.groups()
        if '"bosc_ame.' not in body:
            continue
        params = re.findall(fr'({NAME}): ({re.escape(TILE)}|{re.escape(VIEW)})',header)
        expected = ([TILE,TILE,VIEW if case=='weight' else TILE] if name=='single' else [TILE]*5)
        if [t for _,t in params]!=expected or ', '.join(f'{v}: {t}' for v,t in params)!=header:
            raise ValueError(f'unsupported @{name} signature')
        asm.append(emit_leaf(name,params,body))
        fragments.extend([source[start:m.start()],host_lower(m[0]).replace('@tl_tile_mul','@agent_tile_mul')])
        start=m.end()
    host=''.join([*fragments,source[start:]])
    if 'bosc_ame.' in host:
        raise ValueError('untranslated AME operation outside a supported helper')
    return host,'\n'.join(asm)
