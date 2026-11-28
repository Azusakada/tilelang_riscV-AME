"""Derive four full hand-written operators from the archived reference sources."""
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
OUTPUTS = HERE.parents[1]
TILE = "memref<4x4xf32>"
VIEW = "memref<4x4xf32, strided<[4, 1], offset: ?>>"
VEC = "vector<4x4xf32>"
CHAIN = HERE.parent / "Gate连续乘法"

def single(dest_type):
    return f"""  func.func private @single(%a: {TILE}, %b: {TILE}, %out: {dest_type}) {{
    %s = arith.constant 16 : i64
    %va = "bosc_ame.mlce32.m"(%a, %s) : ({TILE}, i64) -> {VEC}
    %vb = "bosc_ame.mlce32.m"(%b, %s) : ({TILE}, i64) -> {VEC}
    %p = "bosc_ame.mfmul.f.mm"(%va, %vb) : ({VEC}, {VEC}) -> {VEC}
    "bosc_ame.msce32.m"(%p, %out, %s) : ({VEC}, {dest_type}, i64) -> ()
    return
  }}
"""

def source(case,mode):
    if case == "gate":
        raw = (OUTPUTS / "Engram-gate-AME/handwritten/gate_forward.mlir").read_text()
        rest = raw[raw.index("    func.func @gate_forward"):]
        calls = re.compile(r"            func.call @mul_tile_gate_forward\(%xx, %ww, %xw\)[^\n]+\n            func.call @mul_tile_gate_forward\(%xw, %kk, %dotTile\)[^\n]+")
        combined = "            func.call @product(%xx, %ww, %kk, %xw, %dotTile) : (" + ", ".join([TILE]*5) + ") -> ()"
        rest,n = calls.subn(combined,rest)
        assert n==1
        chain = (CHAIN / (mode+".mlir")).read_text().split("module {\n")[1].rsplit("\n}",1)[0]
        return "module {\n"+single(TILE)+chain+"\n"+rest.replace("@mul_tile_gate_forward", "@single")
    raw = (OUTPUTS/"Engram-AME-20261121/handwritten/fused_weight.mlir").read_text()
    rest = raw[raw.index("    func.func @fused_weight"):]
    start = rest.index("          func.call @mul_tile_fused_weight")
    stop = rest.index("        }\n      }\n      return",start)
    original = rest[start:stop]
    call = f"          func.call @single(%aa, %bb, %target) : ({TILE}, {TILE}, {VIEW}) -> ()\n"
    if mode == "copy":
        replace = f"          %target = memref.cast %pp : {TILE} to {VIEW}\n"+call+original.split("\n",1)[1]
    else:
        replace = ("          %row = arith.muli %h, %width : index\n"
                   "          %offset = arith.addi %row, %base : index\n"
                   f"          %target = memref.reinterpret_cast %out to offset: [%offset], sizes: [4, 4], strides: [4, 1] : memref<4x256xf32> to {VIEW}\n")+call
    return "module {\n"+single(VIEW)+rest[:start]+replace+rest[stop:]

def host_lower(text):
    """Use shared fixed-tile leaf functions; lower the entire surrounding MLIR normally."""
    def lower(m):
        name, args = m.group(1,2)
        params = re.findall(r"(%\w+): (memref<4x4xf32(?:, strided<\[4, 1\], offset: \?>)?>)",args)
        assert len(params)==(3 if name=="single" else 5)
        target="tl_tile_mul" if name=="single" else "chain_product"
        arity=", ".join(["index"]*len(params))
        fn=[f"  func.func private @{target}({arity})", f"  func.func private @{name}({args}) {{"]
        for var,typ in params:
            fn.append(f"    {var}_base = memref.extract_aligned_pointer_as_index {var} : {typ} -> index")
            if typ==VIEW:
                fn.extend([f"    %basebuf, %off, %sizes:2, %strides:2 = memref.extract_strided_metadata {var} : {typ} -> memref<f32>, index, index, index, index, index",
                           "    %four_bytes = arith.constant 4 : index",
                           "    %delta = arith.muli %off, %four_bytes : index",
                           f"    {var}_addr = arith.addi {var}_base, %delta : index"])
        # tl_tile_mul uses (output, left, right); chain_product uses MLIR operand order.
        ordered=[params[2],params[0],params[1]] if name=="single" else params
        values=", ".join(v+("_addr" if t==VIEW else "_base") for v,t in ordered)
        fn.extend([f"    func.call @{target}({values}) : ({arity}) -> ()","    return","  }"])
        return "\n".join(fn)
    return re.sub(r"  func.func (?:private )?@(single|product)\((.*?)\) \{\n.*?\n  \}",lower,text,flags=re.S)
