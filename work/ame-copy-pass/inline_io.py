"""Link only the bounded C copies into the kernel so LLVM sees their sizes and uses."""
from pathlib import Path
import re
import subprocess
import sys

tiles, kernel, output = map(Path, sys.argv[1:])
definitions = tiles.read_text().split("void ztt_load8(", 1)[1].split("void ztt_mul(", 1)[0]
source = output.parent / "tile_io.c"
source.write_text(("void ztt_load8(" + definitions).replace("void ztt_", "__attribute__((always_inline)) void ztt_"))
names = set(re.findall(r"void (ztt_\w+)\(", source.read_text()))
if names != {"ztt_load8", "ztt_load16", "ztt_store8", "ztt_store16"}:
    raise ValueError(f"Unexpected copy helpers: {names}")
symbols = re.findall(r"^define void @(\w+)\(", kernel.read_text(), re.M)
if len(symbols) != 1:
    raise ValueError(f"Expected a single exported kernel: {symbols}")
flags = ["-target", "riscv64-unknown-elf", "-march=rv64gc", "-mabi=lp64d",
         "-O2", "-mcmodel=medany", "-ffreestanding", "-fno-builtin", "-fno-vectorize",
         "-fno-slp-vectorize", "-ffp-contract=off"]
io = source.with_suffix(".ll")
linked = output.parent / "linked-io.bc"
subprocess.run(["clang", *flags, "-S", "-emit-llvm", source, "-o", io], check=True)
# The MLIR translator emitted a target-neutral function. Give it the same
# concrete target as the two compilation steps; LLVM otherwise refuses to
# inline the RISC-V-specific helper into a function with unknown features.
attrs = dict(re.findall(r'"(target-cpu|target-features)"="([^"]+)"', io.read_text()))
if set(attrs) != {"target-cpu", "target-features"}:
    raise ValueError("Missing target description")
targeted = output.parent / "target-kernel.ll"
attributes = " ".join(f'"{k}"="{v}"' for k,v in sorted(attrs.items()))
module, matches = re.subn(r'(^define void @\w+\([^\n]*\)) \{', lambda m:m[1]+" "+attributes+" {",
                          kernel.read_text(), flags=re.M)
if matches != 1:
    raise ValueError("Unexpected function attributes in lowered kernel")
targeted.write_text(module)
subprocess.run(["llvm-link", targeted, io, "-o", linked], check=True)
subprocess.run(["opt", "-passes=internalize,always-inline,globaldce",
                "--internalize-public-api-list=" + symbols[0], "-S", linked, "-o", output], check=True)
text = output.read_text()
if re.search(r"\bcall\b[^\n]*@ztt_(load|store)(8|16)\(", text):
    raise ValueError("Bounded copy call survived")
if not re.search(r"\bcall\b[^\n]*@ztt_mul\(", text):
    raise ValueError("Matrix compute disappeared")
