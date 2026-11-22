"""Lower validated FP32 tile snapshots to Ztt v0.6 typed LLVM values for the gem5 profile."""
from collections import Counter
from pathlib import Path
import re

MATRIX = 'target("riscv.ztt.matrix", float, 4, 4)'
MANGLED = "triscv.ztt.matrix_f32_4_4t"
SET = f"llvm.riscv.ztt.msettyp.{MANGLED}.i64"
LOAD = f"llvm.riscv.ztt.mls.rm.{MANGLED}"
MUL = f"llvm.riscv.ztt.mmul.ew.{MANGLED}.{MANGLED}.{MANGLED}"
STORE = f"llvm.riscv.ztt.mss.rm.{MANGLED}"
MEMCPY = "llvm.memcpy.p0.p0.i64"
ZERO = "llvm.memset.p0.i64"
# ZTT_DTYPE_FP32_RNE in the pinned gem5 example/common/ztt_gemm_test.h.
FORMAT = 0x20300120
CALL = re.compile(r"  call void @ztt_(load8|load16|store8|store16|mul)\(([^()]*)\)")
SCRATCH = re.compile(r"  (%\d+) = getelementptr \[16 x float\], ptr (%ztt_scratch_\d+), i64 0, i64 0")
ALLOC = re.compile(r"  (%ztt_scratch_\d+) = alloca \[16 x float\], align 64")

def lower(text):
    if "@llvm.riscv.ztt." in text or "@ztt_products" in text or "%nt_" in text:
        raise ValueError("Reserved names present")
    if not re.search(r"^define void ",text,re.M):
        raise ValueError("No kernel")
    output, allocated, slots, tiles, counts = [], set(), set(), {}, Counter()
    serial = 0
    def emit(instruction):
        output.append("  " + instruction)
    def value(instruction):
        nonlocal serial
        serial += 1
        result = f"%nt_{serial}"
        emit(f"{result} = {instruction}")
        return result
    def initialized():
        return value(f"call {MATRIX} @{SET}({MATRIX} undef, i64 {FORMAT})")
    def copy(destination, da, source, sa, size):
        emit(f"call void @{MEMCPY}(ptr align {da} {destination}, ptr align {sa} {source}, i64 {size}, i1 false)")

    for line in text.splitlines():
        if line.startswith("define "):
            allocated.clear()
            slots.clear()
            tiles.clear()
        if re.match(r"^[-.\w]+:",line):
            tiles.clear()
        if alloc := ALLOC.fullmatch(line):
            allocated.add(alloc[1])
        if slot := SCRATCH.fullmatch(line):
            if slot[2] not in allocated:
                raise ValueError(line)
            slots.add(slot[1])
        if line.startswith("declare void @ztt_"):
            continue
        m = CALL.fullmatch(line)
        if not m:
            if "@ztt_" in line:
                raise ValueError(line)
            output.append(line)
            continue
        op = m[1]
        operands = m[2].split(", ")
        if not all(re.fullmatch(r"ptr %\d+",a) for a in operands):
            raise ValueError(line)
        args = [a.split()[1] for a in operands]
        counts[op] += 1
        if op.startswith("load"):
            dest, source = args
            lanes = int(op[4:])
            if dest not in slots or dest in tiles:
                raise ValueError(line)
            copy(dest,64,source,1,4*lanes)
            if lanes==8:
                high=value(f"getelementptr i8, ptr {dest}, i64 32")
                emit(f"call void @{ZERO}(ptr align 32 {high}, i8 0, i64 32, i1 false)")
            initial=initialized()
            v=value(f"call {MATRIX} @{LOAD}({MATRIX} {initial}, ptr {dest})")
            tiles[dest]=(v,lanes)
        elif op=="mul":
            dest,left,right=args
            if dest not in slots or dest in tiles or tiles[left][1]!=tiles[right][1]:
                raise ValueError(line)
            initial=initialized()
            v=value(f"call {MATRIX} @{MUL}({MATRIX} {initial}, {MATRIX} {tiles[left][0]}, {MATRIX} {tiles[right][0]})")
            tiles[dest]=(v,tiles[left][1])
            count=value("load i64, ptr @ztt_products, align 8")
            plus=value(f"add i64 {count}, 1")
            emit(f"store i64 {plus}, ptr @ztt_products, align 8")
        else:
            dest, source=args
            matrix,lanes=tiles[source]
            if lanes!=int(op[5:]) or source not in slots:
                raise ValueError(line)
            emit(f"call void @{STORE}({MATRIX} {matrix}, ptr {source})")
            copy(dest,1,source,64,4*lanes)
    if not counts["mul"]:
        raise ValueError("No tile products")
    output.extend(["@ztt_products = external global i64",
        f"declare {MATRIX} @{SET}({MATRIX}, i64)",f"declare {MATRIX} @{LOAD}({MATRIX}, ptr)",
        f"declare {MATRIX} @{MUL}({MATRIX}, {MATRIX}, {MATRIX})",f"declare void @{STORE}({MATRIX}, ptr)"])
    for name, signature in [(MEMCPY,"ptr, ptr, i64, i1 immarg"),(ZERO,"ptr, i8, i64, i1 immarg")]:
        if not re.search(r"^declare void @"+re.escape(name)+r"\(",text,re.M):
            output.append(f"declare void @{name}({signature})")
    return "\n".join(output)+"\n",dict(counts)

if __name__=="__main__":
    import sys
    source,target=map(Path,sys.argv[1:])
    result,counts=lower(source.read_text())
    target.write_text(result)
    print(counts)
