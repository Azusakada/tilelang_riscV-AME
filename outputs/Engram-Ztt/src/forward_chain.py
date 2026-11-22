"""Fuse two consecutive FP32 multiplications whose temporary has one use.

The only intervening operation allowed is address formation for the second
private result. Match named Ztt helpers after lowering, inside a basic block.
Keep operand order and a separate rounding step for each matrix multiply.
"""
import re
from pathlib import Path
import sys

def fuse(text):
    call = r"  call void @ztt_mul\(ptr (%\d+), ptr (%\d+), ptr (%\d+)\)"
    single = re.compile(call)
    out = []
    count = 0
    for part in re.split(r"(?m)(?=^define )", text):
        lines = part.splitlines(keepends=True)
        i = 0
        while i < len(lines):
            first = single.fullmatch(lines[i].rstrip("\n"))
            next_call = single.fullmatch(lines[i+2].rstrip("\n")) if i+2<len(lines) else None
            if first and next_call:
                temp,a,b = first.groups()
                dest,lhs,c = next_call.groups()
                gep = re.escape(dest)+r" = getelementptr \[16 x float\], ptr %ztt_scratch_\d+, i64 0, i64 0"
                uses = len(re.findall(re.escape(temp)+r"(?!\d)",part))
                if temp==lhs and uses==3 and re.fullmatch(gep,lines[i+1].strip()):
                    out.extend([lines[i+1],f"  call void @ztt_mul3(ptr {dest}, ptr {a}, ptr {b}, ptr {c})\n"])
                    count += 1
                    i += 3
                    continue
            out.append(lines[i])
            i += 1
    if count == 0:
        raise ValueError("No consecutive, single-use multiplication chain found")
    out.append("declare void @ztt_mul3(ptr, ptr, ptr, ptr)\n")
    return "".join(out),count

if __name__=="__main__":
    path=Path(sys.argv[1])
    result,sites=fuse(path.read_text())
    path.write_text(result)
    print("Fused FP32 chains:",sites)
