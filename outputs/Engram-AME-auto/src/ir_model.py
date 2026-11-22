"""Test oracle for the one BOSCAME block. Read the actual operands, dimensions and byte strides.

Accept only the verified buddy-opt printed straight-line block in this experiment.
Other opcodes, layouts or dynamically configured sizes require another model.
"""
import re

SSA = r"(%[\w.$]+)"
TILE = r"vector<(\d+)x(\d+)xf32>"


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
    def lanes(rows,cols,stride):
        assert int(rows)==config["msettilemi"] and int(cols)==config["msettileni"]
        assert config["msettypei"] == 32
        stride_bytes = int(constants[stride])
        assert stride_bytes%4 == 0
        offsets = [r*(stride_bytes//4)+c for r in range(int(rows)) for c in range(int(cols))]
        assert all(0 <= i < 8 for i in offsets), offsets
        return [emit(f"arith.constant {i} : index") for i in offsets]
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
                            r" : memref<8xf32> -> "+TILE,op)
        if load:
            dest,buf,stride,rows,cols = load.groups()
            tiles[dest] = [emit(f"memref.load {buf}[{i}] : memref<8xf32>")
                           for i in lanes(rows,cols,stride)]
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
                             " : "+TILE+r", memref<8xf32>",op)
        if store:
            tile,buf,stride,rows,cols = store.groups()
            for value,idx in zip(tiles[tile],lanes(rows,cols,stride),strict=True):
                output.append(f"{indent}memref.store {value}, {buf}[{idx}] : memref<8xf32>")
            continue
        raise ValueError(f"unmodeled AME instruction: {op}")
    assert serial > 0
    return "\n".join(output)+"\n"


def materialize(directory):
    (directory/"decoded.mlir").write_text(expand((directory/"ame.mlir").read_text()))
