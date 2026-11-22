"""Test oracle for contiguous 2x4 and 4x4 FP32 accumulator tiles. Read the actual operands, dimensions and byte strides.

Read only buddy-opt-verified AME operations in the emitted and handwritten modules.
Other opcodes, layouts or dynamically configured sizes require another model.
"""
import re

SSA = r"(%[\w.$]+)"
TILE = r"vector<(\d+)x(\d+)xf32>"
MEM = r"(memref<(?:8xf32(?:, strided<\[1\], offset: \?>)?|4x4xf32)>)"


def expand(source):
    if "%model_" in source:
        raise ValueError("reserved SSA prefix")
    constants = dict(re.findall(SSA + r" = arith.constant (\d+) : i64",source))
    config, tiles, output = {}, {}, []
    serial = 0
    def emit(instruction):
        nonlocal serial
        serial += 1
        name = f"%model_{serial}"
        output.append(f"{indent}{name} = {instruction}")
        return name
    def lanes(rows,cols,stride,shape):
        assert int(rows)==config["msettilemi"] and int(cols)==config["msettileni"]
        assert config["msettypei"] == 32
        stride_bytes = int(constants[stride])
        assert stride_bytes%4 == 0
        offsets = [r*(stride_bytes//4)+c for r in range(int(rows)) for c in range(int(cols))]
        dims = [4,4] if shape.startswith("memref<4x4") else [8]
        assert dims in ([8],[4,4])
        indices = []
        for offset in offsets:
            assert 0 <= offset < (8 if len(dims)==1 else 16)
            coord = [offset] if len(dims)==1 else divmod(offset,dims[1])
            indices.append(", ".join(emit(f"arith.constant {i} : index") for i in coord))
        return indices
    for line in source.splitlines():
        if "bosc_ame." not in line:
            output.append(line)
            continue
        indent = line[:len(line)-len(line.lstrip())]
        op = line.strip()
        cfg = re.fullmatch(SSA+r" = bosc_ame\.(msettypei|msettile[mnk]i) (\d+) : i64",op)
        if cfg:
            dst, which, val = cfg.groups()
            config[which] = int(val)
            # These configuration results have no uses in the emitted module.
            continue
        load = re.fullmatch(SSA+r" = bosc_ame\.mlce32\.m "+SSA+", "+SSA+
                            r" : "+MEM+r" -> "+TILE,op)
        if load:
            dest,buf,stride,shape,rows,cols = load.groups()
            tiles[dest] = [emit(f"memref.load {buf}[{i}] : {shape}")
                           for i in lanes(rows,cols,stride,shape)]
            continue
        mul = re.fullmatch(SSA+r" = bosc_ame\.mfmul\.f\.mm "+SSA+", "+SSA+
                           r" : "+TILE+", "+TILE+" -> "+TILE,op)
        if mul:
            dest,lhs,rhs,*shapes = mul.groups()
            assert shapes[:2] == shapes[2:4] == shapes[4:]
            assert len(tiles[lhs]) == len(tiles[rhs]) == int(shapes[0])*int(shapes[1])
            tiles[dest] = [emit(f"arith.mulf {x}, {y} : f32")
                           for x,y in zip(tiles[lhs],tiles[rhs])]
            continue
        store = re.fullmatch(r"bosc_ame\.msce32\.m "+SSA+", "+SSA+", "+SSA+
                             " : "+TILE+r", "+MEM,op)
        if store:
            tile,buf,stride,rows,cols,shape = store.groups()
            for value,idx in zip(tiles[tile],lanes(rows,cols,stride,shape),strict=True):
                output.append(f"{indent}memref.store {value}, {buf}[{idx}] : {shape}")
            continue
        raise ValueError(f"unmodeled AME instruction: {op}")
    assert serial > 0
    return "\n".join(output)+"\n"

