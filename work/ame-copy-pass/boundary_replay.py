"""Replay a captured structured-IR checkpoint, the copy pass, and Buddy AME's scalar model."""
from pathlib import Path
import difflib
import hashlib
import json
import os
import subprocess
import sys

from capture_boundary import diagnose
home = Path(os.environ["ENGRAM_HOME"])
sys.path.insert(0,str(home/"Engram-gate-AME/src"))
from check_values import Kernel
from compile_kernels import lower_file
from cpu_model import expand

root=Path(__file__).resolve().parent
folder=Path(sys.argv[1]).resolve()
def run(*args):
    return subprocess.run(args, check=True, text=True, capture_output=True)
def compare(a,b):
    aa=a.read_bytes()
    bb=b.read_bytes()
    row={"original_sha256":hashlib.sha256(aa).hexdigest(),"patched_sha256":hashlib.sha256(bb).hexdigest(),"same":aa==bb}
    if aa!=bb:
        hunk=next((line for line in difflib.unified_diff(aa.decode().splitlines(),bb.decode().splitlines(),n=0)
                   if line.startswith("@@")), None)
        row["first_changed_hunk"]=hunk
    return row
before, after = folder/"original", folder/"patched"
tir = [item.relative_to(before) for item in sorted((before/"tir_passes").glob("*.py"))]
assert tir and tir==[item.relative_to(after) for item in sorted((after/"tir_passes").glob("*.py"))]
checkpoints=[Path("input.tir"), *tir, Path("device.tir"), Path("structured.mlir")]
rows = {str(f):compare(before/f,after/f) for f in checkpoints}
result={"captured_stages":rows,"first_textual_difference":next((k for k,v in rows.items() if not v["same"]),None),
        "executions":{}}

for variant in ("original","patched"):
    out=folder/variant
    result["executions"][variant]=stages={"jit":json.loads((out/"jit-check.json").read_text())}
    stages_ir=out/"replay"
    stages_ir.mkdir(exist_ok=True)
    canonical=stages_ir/"canonical.mlir"
    optimized=stages_ir/"optimized.mlir"
    run("buddy-opt",out/"structured.mlir","--canonicalize","--cse","-o",canonical)
    pass_log=run("mlir-opt","--load-pass-plugin="+str(root/"build/copy-pass.so"),
                 "--pass-pipeline=builtin.module(func.func(tilelang-dedup-copies),canonicalize,cse)",
                 canonical,"-o",optimized)
    (stages_ir/"copy.log").write_text(pass_log.stderr)
    generic=stages_ir/"generic.mlir"
    run("buddy-opt",optimized,"--mlir-print-op-generic","-o",generic)
    selected=run(home/"Engram-Ztt/fresh-trace/build-gate/select-ame-products",generic)
    (stages_ir/"selected.mlir").write_text(selected.stdout)
    ame=stages_ir/"ame.mlir"
    run("buddy-opt",stages_ir/"selected.mlir","--canonicalize","--cse","-o",ame)
    model=stages_ir/"ame_model.mlir"
    model.write_text(expand(ame.read_text()))
    for tag,path in [("structured",out/"structured.mlir"),("canonicalized",canonical),
                     ("copy_pass",optimized),("ame_scalar_model",model)]:
        lower_file(path,False)
        impl=Kernel(path.with_suffix(".so"),"engram_gate_fwd_kernel")
        stages[tag]=diagnose(impl)
    (folder/"replay.json").write_text(json.dumps(result,indent=2,allow_nan=False))
    for stage,values in stages.items():
        print(variant,stage,{n:{k:v["mismatches"] for k,v in fields.items() if v["mismatches"]}
                             for n,fields in values.items()},flush=True)
print("First textual difference:",result["first_textual_difference"],flush=True)
for variant, stages in result["executions"].items():
    for name,sizes in stages.items():
        assert all(row["mismatches"]==0 for row in sizes["1"].values()),(variant,name)
        assert (sizes["2"]["output"]["mismatches"]>0)==(variant=="original"),(variant,name)
        if variant=="patched":
            assert not any(row["mismatches"] for row in sizes["2"].values()),name
