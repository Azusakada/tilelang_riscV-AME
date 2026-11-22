"""One controlled change to the two invariant copies of fp32 weight in backward.

Each source is a read-only kernel argument and each destination is a private
4x512 half. Both halves are consumed in later loops. Keep every other operation
in its original iteration. The checksum pins these dataflow assumptions.
"""
from pathlib import Path
import difflib
import hashlib
import sys
src,dst=map(Path,sys.argv[1:])
raw=src.read_bytes()
assert hashlib.sha256(raw).hexdigest()=="9f2c5be63b8cc3d3da46cfd67ae89003b5b0759572e15bfa820f8478bb4d27ba"
before=raw.decode().splitlines(keepends=True)
out=[]
sites=[]
for i,line in enumerate(before):
    if (line.startswith("          memref.copy ") and "memref<4x512xf32" in line and
        "memref.subview %arg4[" in before[i-2] and "memref.subview %alloca_28[" in before[i-1]):
        assert "%arg15" not in "".join(before[i-2:i+1])
        out.extend(["          %copy_first_lane = arith.cmpi eq, %arg15, %c0 : index\n",
                    "          scf.if %copy_first_lane {\n","  "+line,"          }\n"])
        sites.append(i+1)
    else:
        out.append(line)
assert len(sites)==2
dst.write_text("".join(out))
dst.with_suffix(".diff").write_text("".join(difflib.unified_diff(before,out,fromfile=src.name,tofile=dst.name)))
print("Invariant weight copies at lines",sites)
