"""Fresh TileLang lowering, structural selection, executable object generation and CPU models."""
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess as sp
from unittest.mock import patch
import tilelang
import tvm
import tile_kernels.engram.engram_gate_kernel as gate
from cpu_model import expand

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "results"
SG = Path(os.environ["ENGRAM_HOME"])
TARGET = ["-mtriple=riscv64-unknown-elf","-mattr=+m,+a,+f,+d,+c,-v,+xboscame","-target-abi=lp64d"]
LOWER = ["--arith-expand","--convert-math-to-llvm","--lower-bosc-ame","--convert-linalg-to-loops",
         "--expand-strided-metadata","--lower-affine","--convert-scf-to-cf","--convert-cf-to-llvm",
         "--convert-arith-to-llvm","--convert-func-to-llvm","--finalize-memref-to-llvm","--reconcile-unrealized-casts"]

def run(*args, stdout=None):
    p=sp.run(list(map(str,args)),capture_output=True,text=True)
    if p.returncode: raise RuntimeError(f"{args}\n{p.stderr}")
    if stdout: stdout.write_text(p.stdout)
    return p

def lower_file(p, target):
    mlir=p.with_suffix(".llvm.mlir"); ll=p.with_suffix(".ll")
    run("buddy-opt",p,*LOWER,"-o",mlir)
    run("buddy-translate",mlir,"--buddy-to-llvmir","-o",ll)
    if target:
        # The patched Buddy emitter produces real custom instruction words here.
        run("buddy-llc",ll,*TARGET,"-o",p.with_suffix(".s"))
        run("buddy-llc",ll,*TARGET,"-filetype=obj","-o",p.with_suffix(".o"))
        assert p.with_suffix(".o").read_bytes()[:4]==b"\x7fELF"
    else:
        runtime=Path.home()/"tilelang-riscv-update-work/runtime/libclang_rt.bfloat16.a"
        run("clang","--gcc-toolchain=/opt/gcc-14","-march=rv64gcv_zfh_zvfh","-mabi=lp64d",
            "-O2","-shared","-fPIC",ll,runtime,SG/"tools-llvm/lib/libmlir_c_runner_utils.so",
            "-Wl,-rpath,"+str(SG/"tools-llvm/lib"),"-Wl,-z,defs","-lm","-o",p.with_suffix(".so"))

def select_file(src,dest,packed=False):
    generic=src.with_suffix(".generic.mlir")
    run("buddy-opt",src,"--mlir-print-op-generic","-o",generic)
    temp=dest.with_suffix(".raw.mlir")
    log=run(ROOT/"build/select-ame-products",generic,*(["--packed"] if packed else []),stdout=temp).stderr
    run("buddy-opt",temp,"--canonicalize","--cse","-o",dest)
    n,m,d,p=map(int,re.fullmatch(r"matched_loops=(\d+) selected_products=(\d+) direct_loads=(\d+) packed_loads=(\d+)\s*",log).groups())
    return {"matched_loops":n,"selected_products":m,"direct_load_sites":d,"packed_load_sites":p}

def details(path):
    ir=path.read_text(); asm=path.with_suffix(".s").read_text()
    return {"tile_types":sorted(set(re.findall(r"vector<\d+x\d+xf32>",ir))),
            "ir_mul_sites":ir.count("bosc_ame.mfmul.f.mm"),
            "asm_mul_sites":len(re.findall(r"^\s*mfmul\.f\.mm\s",asm,re.M)),
            "ame_tile_load_sites":ir.count("bosc_ame.mlce32.m"),
            "ame_tile_store_sites":ir.count("bosc_ame.msce32.m"),
            "helper_calls":len(re.findall(r"\bcall @mul_tile",ir)),
            "sha256_object":hashlib.sha256(path.with_suffix(".o").read_bytes()).hexdigest()}

def build(name,fn,hand=None):
    d=OUT/name;d.mkdir(parents=True,exist_ok=True)
    (d/"input_tir.py").write_text(fn.script())
    with tvm.transform.PassContext(opt_level=3):
        lowered=tilelang.lower(fn,target="riscv")
    (d/"tilelang.mlir").write_text(lowered.kernel_source)
    canonical=d/"canonical.mlir"
    run("buddy-opt",d/"tilelang.mlir","--canonicalize","--cse","-o",canonical)
    ame=d/"auto.mlir"
    stats=select_file(canonical,ame)
    assert stats["matched_loops"] and stats["selected_products"]>0, (name,stats)
    lower_file(ame,True)
    stats["automatic"]=details(ame)
    assert stats["automatic"]["ir_mul_sites"]==stats["selected_products"]
    assert stats["automatic"]["asm_mul_sites"]>0
    assert stats["direct_load_sites"]>0 and stats["packed_load_sites"]==0
    packed=d/"packed.mlir"
    control=select_file(canonical,packed,True)
    assert control["selected_products"]==stats["selected_products"] and control["packed_load_sites"]==stats["direct_load_sites"]
    stats["packed_control"]=control
    lower_file(packed,True)
    control_model=d/"packed_model.mlir";control_model.write_text(expand(packed.read_text()));lower_file(control_model,False)
    lower_file(canonical,False)
    model=d/"auto_model.mlir";model.write_text(expand(ame.read_text()));lower_file(model,False)
    if hand:
        manual=d/"hand.mlir"
        run("buddy-opt",ROOT/"handwritten"/(hand+".mlir"),"--canonicalize","--cse","-o",manual)
        lower_file(manual,True)
        stats["handwritten"]=details(manual)
        model=d/"hand_model.mlir";model.write_text(expand(manual.read_text()));lower_file(model,False)
    (d/"selection.json").write_text(json.dumps(stats,indent=2)+"\n")
    print(name,stats,flush=True)

if __name__ == "__main__":
    assert Path(tilelang._LIB_PATH).resolve().is_relative_to(SG/"Engram-1900/isolated")
    for width,smem in [(512,8192),(768,10240),(4096,49152)]:
        with patch.object(gate,"get_max_smem_per_sm",return_value=smem):
            fn=gate.get_engram_gate_fwd_kernel.get_tir(width,1e-6,.75,4*width,width,width,1,hc_mult=4,clamp_value=1e-6)
        build(f"fwd{width}",fn,"gate_forward" if width==512 else None)
    with patch.object(gate,"get_max_smem_per_sm",return_value=65536):
        fn=gate.get_engram_gate_bwd_kernel.get_tir(1024,.05,4096,1024,1024,2)
    build("bwd1024",fn,"gate_backward")
