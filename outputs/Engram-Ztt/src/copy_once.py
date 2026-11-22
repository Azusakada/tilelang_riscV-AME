"""A controlled two-line edit of the pinned 4x512 forward IR for attribution."""
import difflib
import hashlib
from pathlib import Path
import re
import sys

source,dest=map(Path,sys.argv[1:])
original=source.read_bytes()
if hashlib.sha256(original).hexdigest()!="d26853f254cfa9d7e4830b8b00ee5821722a4e3309b72e1e700fc95079579349":
    raise ValueError("Expected the audited forward module")
before=original.decode().splitlines(keepends=True)
after=before.copy()
sites=[]
for i,line in enumerate(before):
    if line!="        scf.for %arg11 = %c0 to %c32 step %c1 {\n":
        continue
    j=before.index("        }\n",i+1)
    body="".join(before[i+1:j])
    if (re.findall(r"memref\.load (%\w+)\[",body)==["%arg2"] and
        re.findall(r"memref\.store %\w+, (%\w+)\[",body)==["%alloca_27"] and
        "%arg11" not in body):
        sites.append(i+1)
        after[i]=line.replace("to %c32","to %c1")
if len(sites)!=2:
    raise ValueError(sites)
dest.write_text("".join(after))
dest.with_suffix(".diff").write_text("".join(difflib.unified_diff(before,after,fromfile="forward-auto.mlir",tofile=dest.name)))
print("Invariant V copies at lines",sites)
