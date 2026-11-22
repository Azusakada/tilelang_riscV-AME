"""Regenerate each original TileKernels operator and compare the emitted Buddy LLVM IR."""
from pathlib import Path
import hashlib
import json
import subprocess as sp
import sys
from unittest.mock import patch
import tilelang
import tvm
from tile_kernels.engram.engram_fused_weight_kernel import get_engram_fused_weight_kernel
from tile_kernels.engram import engram_gate_kernel as gate

root=Path(__file__).resolve().parents[1]
kind=sys.argv[1]
out=root/"fresh-trace"/kind
out.mkdir(parents=True,exist_ok=True)
if kind=="weight":
    fn=get_engram_fused_weight_kernel.get_tir(256,4)
    selector=[root/"fresh-trace/build-weight/ame-pointwise","ame"]
else:
    with patch.object(gate,"get_max_smem_per_sm",return_value=8192 if kind=="forward" else 65536):
        if kind=="forward":
            fn=gate.get_engram_gate_fwd_kernel.get_tir(512,1e-6,.75,2048,512,512,1,hc_mult=4,clamp_value=1e-6)
        elif kind=="backward":
            fn=gate.get_engram_gate_bwd_kernel.get_tir(1024,.05,4096,1024,1024,2)
        else:
            raise ValueError(kind)
    selector=[root/"fresh-trace/build-gate/select-ame-products"]
def run(*args, dest=None):
    if dest:
        with dest.open("w") as f:sp.run(args,stdout=f,check=True)
    else:sp.run(args,check=True)
(out/"input_tir.py").write_text(fn.script())
with tvm.transform.PassContext(opt_level=3):
    (out/"tilelang.mlir").write_text(tilelang.lower(fn,target="riscv").kernel_source)
run("buddy-opt",out/"tilelang.mlir","--canonicalize","--cse","-o",out/"canonical.mlir")
run("buddy-opt",out/"canonical.mlir","--mlir-print-op-generic","-o",out/"generic.mlir")
run(*selector,out/"generic.mlir",dest=out/"raw.mlir")
run("buddy-opt",out/"raw.mlir","--canonicalize","--cse","-o",out/"auto.mlir")
passes=["--arith-expand","--convert-math-to-llvm","--lower-bosc-ame"]
if kind!="weight":passes.append("--convert-linalg-to-loops")
passes+=["--expand-strided-metadata","--lower-affine","--convert-scf-to-cf","--convert-cf-to-llvm","--convert-arith-to-llvm","--convert-func-to-llvm","--finalize-memref-to-llvm","--reconcile-unrealized-casts"]
run("buddy-opt",out/"auto.mlir",*passes,"-o",out/"auto.llvm.mlir")
run("buddy-translate",out/"auto.llvm.mlir","--buddy-to-llvmir","-o",out/"auto.ll")
pairs=[(out/(kindfile),root/"trace"/kind/kindfile) for kindfile in ("input_tir.py","tilelang.mlir","canonical.mlir")]
pairs.extend((out/("auto."+ext),root/"ir"/(kind+"-auto."+ext)) for ext in ("mlir","ll"))
entries={}
for actual,expected in pairs:
    entries[actual.name]={"sha256":hashlib.sha256(actual.read_bytes()).hexdigest(),"matches_archive":actual.read_bytes()==expected.read_bytes()}
(out/"checks.json").write_text(json.dumps(entries,indent=2)+"\n")
assert all(s["matches_archive"] for s in entries.values()),entries
print(kind,"TIR, TileLang MLIR, canonical MLIR, Buddy AME, LLVM IR all match the archive")
