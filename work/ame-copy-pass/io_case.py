"""Build a separate ELF with visible tile copies and time it with the existing driver."""
from pathlib import Path
import os
import shutil
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parent
archive = Path(os.environ["ENGRAM_HOME"]) / "Engram-Ztt"
kind, prepass = sys.argv[1:3]
if kind not in {"weight", "forward", "backward"} or prepass not in {"raw","dedup"}:
    raise ValueError((kind, prepass))
mode = sys.argv[3] if len(sys.argv)>3 else "io"
if mode not in {"io","separate"}:
    raise ValueError(mode)
n = sys.argv[4] if len(sys.argv)>4 else ("2" if kind=="forward" else "1")
if not n.isdecimal() or not 1 <= int(n) <= 4:
    raise ValueError(n)
work = Path(tempfile.mkdtemp(prefix=f"{mode}-{kind}-{prepass}-n{n}-", dir=root))
shutil.copytree(archive/"src", work/"src")
(work/"ir").mkdir()
source = archive if prepass=="raw" else root/f"target-whole-{kind}"
for module in ["auto", "cpu"]:
    shutil.copyfile(source/"ir"/f"{kind}-{module}.ll",work/"ir"/f"{kind}-{module}.ll")
shutil.copyfile(root/"inline_io.py",work/"src/inline_io.py")
build = work/"src/build.sh"
anchor = 'clang "${flags[@]}" -c -fintegrated-as kernel.ll -o kernel.o'
text = build.read_text()
if text.count(anchor) != 1:
    raise ValueError("Unexpected build recipe")
if mode == "io":
    build.write_text(text.replace(anchor, 'python "$src/inline_io.py" "$src/tiles.c" kernel.ll visible-io.ll\n' +
                                  anchor.replace('kernel.ll', 'visible-io.ll')))
name = f"{kind}-{n}-{mode}"
print(work, flush=True)
subprocess.run(["bash",build,kind,n,mode],check=True)
subprocess.run(["bash",work/"src/sim.sh",name],check=True)
