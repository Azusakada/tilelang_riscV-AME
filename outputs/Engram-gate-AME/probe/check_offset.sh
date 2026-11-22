#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
buddy-opt offset.mlir --lower-bosc-ame --expand-strided-metadata --lower-affine --convert-arith-to-llvm --convert-func-to-llvm --finalize-memref-to-llvm --reconcile-unrealized-casts -o offset.llvm.mlir
buddy-translate offset.llvm.mlir --buddy-to-llvmir -o offset.ll
"$ENGRAM_HOME/tools-llvm/bin/opt" -S -passes=instcombine offset.ll -o offset.opt.ll
python - <<'PY'
import re
from pathlib import Path
s=Path("offset.opt.ll").read_text()
row=re.search(r'define void @probe_offset\((.*?)\)',s)[1].split(', ')[7].split()[-1]
name=r'(%[.\w]+)'
mul=re.search(name+r' = shl i64 '+re.escape(row)+r', 5\b',s)
assert mul, "expected eight FP32 elements (32 bytes) per row"
ptr=re.search(name+r' = getelementptr i8, ptr %1, i64 '+re.escape(mul[1])+r'\b',s)
assert ptr
assert re.search(r'call .*?@llvm.riscv.bosc.mlce32.m[^\n]*\(ptr '+re.escape(ptr[1])+r', i64 16\)',s)
print("verified AME load address = aligned base + row * 32 bytes")
PY
