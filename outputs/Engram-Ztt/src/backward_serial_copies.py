"""Controlled experiment on the pinned serial backward IR for disjoint tensor arguments."""
from pathlib import Path
import hashlib
import difflib
import re
import sys
src,dst=map(Path,sys.argv[1:])
raw=src.read_bytes()
assert hashlib.sha256(raw).hexdigest()=="9f2c5be63b8cc3d3da46cfd67ae89003b5b0759572e15bfa820f8478bb4d27ba"
before=raw.decode().splitlines(keepends=True)
out=before.copy()
outer="        scf.for %arg15 = %c0 to %c256 step %c1 {\n"
for number in (168,282,953,1139):
    i=number-1
    assert before[i]==outer
    end=before.index("        }\n",i+1)
    body="".join(before[i+1:end])
    assert "%arg15" not in body
    assert set(re.findall(r"memref\.load (%\w+)\[",body)) <= {"%arg0","%arg1","%arg2","%arg3"}
    assert set(re.findall(r"memref\.store %\w+, (%\w+)\[",body)) <= {"%alloca_29","%alloca_30","%alloca_31","%alloca_32"}
    out[i]=before[i].replace("to %c256","to %c1")
# The mixed loop also computes lane-specific gradients. Only guard its three
# private input tile fills and the first weight slice. No input or target
# of these copies is modified by another lane in this pinned loop.
for start,end in [(789,810),(811,838),(839,866),(867,869)]:
    block="".join(before[start-1:end])
    assert "%arg15" not in block
    assert "memref.store" in block or "memref.copy" in block
    predicate=f"%copy_first_{start}"
    out[start-1]=f"          {predicate} = arith.cmpi eq, %arg15, %c0 : index\n          scf.if {predicate} {{\n  "+out[start-1]
    for i in range(start,end): out[i]="  "+out[i]
    out[end-1]+="          }\n"
dst.write_text("".join(out))
dst.with_suffix(".diff").write_text("".join(difflib.unified_diff(before,out,fromfile=src.name,tofile=dst.name)))
