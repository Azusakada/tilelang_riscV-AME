"""Build an isolated libtilelang with exactly one new object, using SG2044's saved link command."""
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess as sp

here=Path(__file__).resolve().parent
repo=Path(os.environ["ENGRAM_REPO"])
iso=here/"isolated"
build=repo/"build"
src=Path("src/target/codegen_riscv.cc")
out=iso/"build/lib"
out.mkdir(parents=True,exist_ok=True)
(iso/src).parent.mkdir(parents=True,exist_ok=True)
shutil.copy2(repo/src,iso/src)
sp.run(["patch","--batch","-p1","-i",str(here/"backend.patch")],cwd=iso,check=True)
for p in (repo/"src").iterdir():
    if p.name != "target" and not (iso/"src"/p.name).exists():
        (iso/"src"/p.name).symlink_to(p)
if not (iso/"tilelang").exists():
    shutil.copytree(repo/"tilelang",iso/"tilelang",symlinks=True)
for rel in ("3rdparty","VERSION","version_provider.py","build/tvm"):
    if not (iso/rel).exists(): (iso/rel).symlink_to(repo/rel)
for p in (build/"lib").iterdir():
    if p.name!="libtilelang.so" and not (out/p.name).exists(): (out/p.name).symlink_to(p)
comp=next(e for e in json.loads((build/"compile_commands.json").read_text()) if e["file"]==str(repo/src))
args=shlex.split(comp["command"])
old_obj=args[args.index("-o")+1]
new_obj=str(iso/"codegen_riscv.o")
args=[new_obj if x==old_obj else str(iso/src) if x==str(repo/src) else "-O0" if x=="-O3" else x for x in args]
args+=["-iquote",str((repo/src).parent)]
print("compiling",flush=True)
sp.run(args,cwd=build,check=True)
cmd=shlex.split((repo.parent/"tile-commands.txt").read_text().splitlines()[-1])
assert cmd[:2]==[":","&&"] and cmd[-2:]==["&&",":"] and cmd.count(old_obj)==1
cmd=[new_obj if x==old_obj else str(out/"libtilelang.so") if x=="lib/libtilelang.so" else x for x in cmd[2:-2]]
print("linking",flush=True)
sp.run(cmd,cwd=build,check=True)
print("built",out/"libtilelang.so",flush=True)
