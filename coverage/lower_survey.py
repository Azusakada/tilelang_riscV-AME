"""Compile archived original PrimFuncs with the RISC-V backend and keep each first failing stage."""
import argparse
import ctypes
import gzip
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import zipfile

def save(path, value):
    temp = path.with_suffix(".tmp")
    temp.write_text(json.dumps(value, indent=2) + "\n")
    temp.replace(path)

def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod

def compile_batch(args, keys, archive, result):
    import tilelang
    from tilelang import tvm
    if args.host_plugin:
        ctypes.CDLL(str(args.host_plugin.resolve()))
        tilelang.__path__.append(str(args.repo.resolve() / "tilelang"))
        load_module("tilelang.engine.phase", args.repo / "tilelang/engine/phase.py")
        lower = load_module("pinned_lower", args.repo / "tilelang/engine/lower.py").lower
    else:
        lower = tilelang.lower
    if args.frontend_ops:
        ctypes.CDLL(str(args.frontend_ops.resolve()))
    libgen = load_module("pinned_libgen", args.repo / "tilelang/jit/adapter/riscv/libgen.py")
    target = tvm.target.Target("riscv")
    env = dict(os.environ)
    if args.dylib_dirs:
        env["DYLD_LIBRARY_PATH"] = args.dylib_dirs
    def run(cmd):
        p = subprocess.run(cmd, capture_output=True, text=True, env=env, timeout=90)
        if p.returncode:
            raise RuntimeError(p.stderr.strip() or f"{cmd[0]} exited {p.returncode}")
    for key in keys:
        path = result / key
        path.mkdir(exist_ok=True)
        state = {"tir": key, "stage": "load_tir", "status": "running"}
        def stage(name):
            state["stage"] = name
            save(result / "current.json", state)
        try:
            stage("load_tir")
            func = tvm.ir.load_json(gzip.decompress(archive.read(f"tir/{key}.json.gz")).decode())
            if hashlib.sha256(func.script().encode()).hexdigest() != key:
                raise ValueError("input TIR digest changed")
            stage("tilelang_to_mlir")
            with tvm.transform.PassContext(opt_level=3):
                art = lower(func, target=target)
            mlir = art.kernel_source
            if "func.func @" not in mlir or "Placeholder MLIR" in mlir:
                raise ValueError("backend returned no MLIR function")
            (path / "structured.mlir").write_text(mlir)
            (path / "device.tir").write_text(art.device_mod.script())
            state["symbol"] = str(func.attrs["global_symbol"])
            state["input_shapes"] = [list(map(str,func.buffer_map[v].shape)) if v in func.buffer_map else None for v in func.params]
            stage("linalg_to_loops")
            prep = ",".join(libgen._PRE_LOW_PRECISION_LEGALIZATION_PASSES)
            run([args.mlir_opt, path/"structured.mlir", f"--pass-pipeline=builtin.module({prep})", "-o", path/"loops.mlir"])
            loops = libgen._legalize_low_precision_conversions_for_riscv((path/"loops.mlir").read_text())
            (path/"legal.mlir").write_text(libgen._legalize_unsupported_math_ops_for_riscv(loops))
            stage("mlir_to_llvm_dialect")
            passes = list(libgen._POST_LOW_PRECISION_LEGALIZATION_PASSES)
            # MLIR 20 has no include-f4e2m1 flag. The fork's scalar legalization runs above.
            if args.host_plugin:
                passes[passes.index("arith-expand{include-f4e2m1=true}")] = "arith-expand"
            passes.insert(0, "func.func(llvm-request-c-wrappers)")
            run([args.mlir_opt,path/"legal.mlir","--pass-pipeline=builtin.module("+",".join(passes)+")","-o",path/"llvm.mlir"])
            stage("llvm_ir")
            run([args.mlir_translate,"--mlir-to-llvmir",path/"llvm.mlir","-o",path/"kernel.ll"])
            stage("rv64_object")
            run([args.llc,"-O2","-mtriple=riscv64-unknown-elf","-mattr=+m,+a,+f,+d,+c",
                 "-target-abi=lp64d","-filetype=obj",path/"kernel.ll","-o",path/"kernel.o"])
            blob = (path/"kernel.o").read_bytes()
            if blob[:6] != b"\x7fELF\x02\x01" or int.from_bytes(blob[18:20],"little") != 243:
                raise ValueError("expected a little-endian ELF64 RISC-V object")
            state.update(status="ok", object_sha256=hashlib.sha256(blob).hexdigest())
        except Exception as exc:
            state.update(status="failed", error=str(exc)[-4000:])
        save(path/"result.json",state)

def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ["repo","archive","out","mlir-opt","mlir-translate","llc"]:
        p.add_argument("--"+name,required=True,type=Path)
    p.add_argument("--frontend-ops",type=Path)
    p.add_argument("--host-plugin",type=Path)
    p.add_argument("--dylib-dirs")
    p.add_argument("--match",help="regex against original pytest IDs")
    p.add_argument("--worker",action="store_true",help=argparse.SUPPRESS)
    args = p.parse_args()
    result = args.out.resolve()
    result.mkdir(parents=True,exist_ok=True)
    os.environ.setdefault("TILELANG_CACHE_DIR",str(result.parent/"cache"))
    os.environ.setdefault("TVM_FFI_DISABLE_TORCH_C_DLPACK","1")
    with zipfile.ZipFile(args.archive) as archive:
        summary = json.loads(archive.read("summary.json"))
        cases = {n:r["tir"] for n,r in summary["cases"].items() if r.get("tir")
                 and (not args.match or re.search(args.match,n))}
        if not cases:
            p.error("no input programs matched")
        keys = list(dict.fromkeys(cases.values()))
        if args.worker:
            compile_batch(args, [k for k in keys if not (result/k/"result.json").exists()], archive, result)
            return
    # A new directory binds results to this run's inputs, tools and configuration.
    if any(result.iterdir()):
        p.error("use a new output directory")
    while True:
        proc = subprocess.run([sys.executable,__file__,*sys.argv[1:],"--worker"])
        if proc.returncode == 0:
            break
        current = result/"current.json"
        if not current.exists():
            raise RuntimeError(f"worker initialization failed ({proc.returncode})")
        row = json.loads(current.read_text())
        dest = result/row["tir"]/"result.json"
        if dest.exists():
            raise RuntimeError(f"worker failed outside a new program ({proc.returncode})")
        row.update(status="worker_exit",returncode=proc.returncode)
        save(dest,row)
    rows = {k:json.loads((result/k/"result.json").read_text()) for k in keys}
    from collections import Counter
    counts = dict(Counter((r["stage"]+"."+r["status"]) for r in rows.values()))
    save(result/"summary.json",{"counts_unique_programs":counts,"cases":cases,"results":rows})
    print(counts)

if __name__ == "__main__":
    main()
