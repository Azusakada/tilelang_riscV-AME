"""Run from the experiment directory after sourcing the SG2044 environment."""
import ctypes as C
import json
import os
from pathlib import Path
import platform
import re
import subprocess as sp

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "evidence"
PASS = ROOT / "build/ame-pointwise"
LOWER = [
    "--arith-expand", "--convert-math-to-llvm", "--lower-bosc-ame",
    "--expand-strided-metadata", "--lower-affine", "--convert-scf-to-cf",
    "--convert-cf-to-llvm", "--convert-arith-to-llvm", "--convert-func-to-llvm",
    "--finalize-memref-to-llvm", "--reconcile-unrealized-casts",
]
TARGET = ["-mtriple=riscv64-unknown-elf", "-mattr=+m,+a,+f,+d,+c,-v,+xboscame",
          "-target-abi=lp64d"]
NAME = "engram_fused_weight_kernel"


def run(*args, stdout=None):
    proc = sp.run([str(x) for x in args], capture_output=True, text=True)
    if proc.returncode:
        raise RuntimeError(f"{' '.join(map(str,args))}\n{proc.stderr}")
    if stdout is not None:
        stdout.write_text(proc.stdout)
    return proc


def generic(src, dest):
    run("buddy-opt", src, "--canonicalize", "--cse", "--mlir-print-op-generic","-o",dest)


def rewrite(src, dest, mode):
    proc = run(PASS, mode, src, stdout=dest)
    return int(re.search(r"matched_loops=(\d+)", proc.stderr)[1])


def native_lib(directory, src, label):
    llvm = directory / (label + ".llvm.mlir")
    ll = directory / (label + ".ll")
    so = directory / (label + ".so")
    run("buddy-opt", src, *LOWER, "-o", llvm)
    run("buddy-translate", llvm, "--buddy-to-llvmir", "-o", ll)
    rt = Path.home() / "tilelang-riscv-update-work/runtime/libclang_rt.bfloat16.a"
    run("clang", "--gcc-toolchain=/opt/gcc-14", "-O2", "-shared", "-fPIC",
        "-march=rv64gcv_zfh_zvfh", "-mabi=lp64d", ll, rt, "-lm", "-o", so)
    return so


def compile_shape(h, w):
    import tilelang, tvm
    from tile_kernels.engram.engram_fused_weight_kernel import get_engram_fused_weight_kernel
    directory = OUT / f"{h}x{w}"
    directory.mkdir(parents=True, exist_ok=True)
    fn = get_engram_fused_weight_kernel.get_tir(w, h)
    (directory/"input_tir.py").write_text(fn.script())
    with tvm.transform.PassContext(opt_level=3):
        art = tilelang.lower(fn, target="riscv")
    (directory/"tilelang.mlir").write_text(art.kernel_source)
    run("buddy-opt",directory/"tilelang.mlir","--canonicalize","--cse","-o",directory/"canonical.mlir")
    generic(directory/"canonical.mlir", directory/"input.generic.mlir")
    matched = rewrite(directory/"input.generic.mlir",directory/"selected.mlir","ame")
    assert matched == 1, (h, w, matched)
    run("buddy-opt",directory/"selected.mlir","--canonicalize","--cse","-o",directory/"ame.mlir")
    run("buddy-opt",directory/"ame.mlir",*LOWER,"-o",directory/"ame.llvm.mlir")
    run("buddy-translate",directory/"ame.llvm.mlir","--buddy-to-llvmir","-o",directory/"ame.ll")
    for ext, kind in [("s","asm"),("o","obj")]:
        run("buddy-llc",directory/"ame.ll",*TARGET,"-filetype="+kind,"-o",directory/("ame."+ext))
    asm = (directory/"ame.s").read_text()
    mnemonics = [line.strip() for line in asm.splitlines() if re.match(r"^\s*m(?:set|lce|fmul|sce)",line)]
    assert sum("mfmul.f.mm" in line for line in mnemonics) == 1, mnemonics
    assert (directory/"ame.o").read_bytes()[:4] == b"\x7fELF"
    count = rewrite(directory/"input.generic.mlir",directory/"reference.mlir","reference")
    assert count == matched
    return directory, mnemonics


def run_kernel(so, *tensors):
    lib = C.CDLL(str(so))
    f = getattr(lib, NAME)
    args = []
    kinds = []
    for t in tensors:
        args.extend((t.data_ptr(),t.data_ptr(),0,*t.shape,*t.stride()))
        kinds.extend((C.c_void_p,C.c_void_p,C.c_int64,*([C.c_int64]*4)))
    f.argtypes = kinds
    f.restype = None
    f(*args)


def numbers(directory, h, w, libraries):
    import torch
    torch.set_num_threads(1)
    torch.manual_seed(911+h+w)
    lane = torch.arange(h*w).reshape(h,w)
    a = torch.randn(h,w).bfloat16()
    b = torch.randn(h,w).bfloat16()
    special = torch.tensor([0.,-0.,1.,-1.,float("inf"),float("-inf"),float("nan"),1.5],dtype=torch.bfloat16)
    cases = {
        "random":(a,b),"rounding":(torch.full_like(a,129/128),torch.full_like(b,129/128)),
        "lane_order":((lane%71-34).bfloat16(),((lane*3)%23-10).bfloat16()),
        "special":(special[lane%8],special[(lane//8)%8]),
    }
    result = {}
    for name,(left,right) in cases.items():
        ref = left.float() * right.float()
        label_results = {}
        for label,so in libraries.items():
            guard = torch.full((h*w+16,), -12345.5)
            out = guard[8:-8].view(h,w)
            run_kernel(so,left,right,out)
            is_nan = ref.isnan()
            exact = torch.where(is_nan, out.isnan(), out.view(torch.int32)==ref.view(torch.int32))
            assert exact.all(), (name,label,(~exact).sum().item())
            assert bool((guard[:8] == -12345.5).all() and (guard[-8:] == -12345.5).all())
            label_results[label] = int(exact.sum())
        result[name] = {"elements_checked_per_program":label_results}
        if name == "rounding":
            result[name].update(fp32=ref[0,0].item(),rounded_to_bf16=ref.bfloat16().float()[0,0].item())
    return result


def controls():
    src = (OUT / "4x256/canonical.mlir").read_text()
    tests = {
        "renamed":(src.replace(NAME,"another_symbol"),1),
        "add":(src.replace("arith.mulf","arith.addf"),0),
        "fastmath":(re.sub(r"(arith.mulf [^:\n]+) : f32",r"\1 fastmath<fast> : f32",src),0),
        "repeated_load":(src.replace("memref.load %alloca[%arg5]", "memref.load %alloca[%c0]"),0),
        "incomplete_initialization":(src.replace("%alloca[%arg5] : memref<8xf32>","%alloca[%c0] : memref<8xf32>",1),0),
    }
    directory = OUT / "controls"
    directory.mkdir(exist_ok=True)
    for gate in ("gate_forward","gate_backward"):
        # The two original TileLang outputs, from the preceding trace capture.
        tests[gate] = ((Path(os.environ["ENGRAM_HOME"])/"fresh"/gate/"kernel.mlir").read_text(),0)
    result = {}
    for name,(test,expected) in tests.items():
        assert test != src
        before = directory/(name+".input.mlir")
        after = directory/(name+".output.mlir")
        before.write_text(test)
        generic(before,directory/"scratch.mlir")
        matched = rewrite(directory/"scratch.mlir",after,"ame")
        checked = run("buddy-opt",after,"--canonicalize","--cse").stdout
        if matched == 0:
            original = run("buddy-opt",directory/"scratch.mlir","--canonicalize","--cse").stdout
            assert checked == original, name
        assert matched == expected and checked.count("bosc_ame.mfmul.f.mm") == expected, name
        result[name] = {"matched_loops":matched,"unchanged_when_skipped":True if matched==0 else None}
    return result


def main():
    from ir_model import materialize
    OUT.mkdir(exist_ok=True)
    report = {"host":platform.machine(),"shapes":{}}
    for h,w in [(4,256),(1,256),(3,512)]:
        directory, asm = compile_shape(h,w)
        materialize(directory)
        libraries = {
            label:native_lib(directory,directory/filename,label)
            for label,filename in [("original","canonical.mlir"),("reference","reference.mlir"),("decoded","decoded.mlir")]
        }
        report["shapes"][f"{h}x{w}"] = {"selected_assembly":asm,"cases":numbers(directory,h,w,libraries)}
        print("verified",h,w,flush=True)
    report["controls"] = controls()
    (OUT/"checks.json").write_text(json.dumps(report,indent=2)+"\n")
    print("all controls verified",flush=True)


if __name__ == "__main__":
    main()
