"""Compare final TileLang TIR, first structured MLIR, and a PyTorch reference.

Use the same --repo, --archive, --host-plugin, --frontend-ops, --llc and
--dylib-dirs as lower_survey.py. Pass that run's directory as --survey and
the directory containing the MLIR 20 CLIs as --mlir-bin. A new --out directory
retains the actual input/output buffers and both sides of the IR boundary.

The default case filter selects nine fixtures in input-tir-20261122.zip.
For gate forward, take gate-input.zip from verified-boundary.zip and select
--match '::test_engram_gate_kernel_runtime_compare$'. Build its frontend
registration with build_frontend_ops.py --with-async-copy HOST_INCLUDE and
run lower_survey.py on that input first. With the original backend add
--expect-gate-regression. Rebuild with build_host_codegen.py --shared-copy-fix,
repeat lower_survey.py in a fresh directory, and omit the expected-failure flag.
The previous suite's output is always kept for comparison.
"""
import argparse
import ctypes
import gzip
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import subprocess
import zipfile

import ml_dtypes
import numpy as np
import torch

from check_pilot import descriptor, fixture
from lower_survey import load_module, save
from tir_reference import evaluator


def digest(data):
    return hashlib.sha256(data).hexdigest()


def swap_inputs(mlir, opcode):
    pattern = (r"(arith\.subf )(%[\w.]+), (%[\w.]+)( : f32)" if opcode == "sub" else
               r"(linalg\.matmul ins\()(%[\w.]+), (%[\w.]+)( :)")
    altered, count = re.subn(pattern, r"\g<1>\g<3>, \g<2>\g<4>", mlir)
    if count != 1 or altered == mlir:
        raise ValueError("expected one distinct operand pair to swap")
    line = next(i for i, (a,b) in enumerate(zip(mlir.splitlines(),altered.splitlines()), 1) if a != b)
    return altered, {"line": line, "before": mlir.splitlines()[line-1].strip(),
                     "after": altered.splitlines()[line-1].strip()}


def compile_mlir(source, directory, opts, libgen, symbol):
    directory.mkdir()
    inputs = directory / "first.mlir"
    inputs.write_text(source)
    env = dict(os.environ, DYLD_LIBRARY_PATH=opts.dylib_dirs)
    def run(command):
        subprocess.run(command, check=True, env=env, timeout=120)
    def passes(src, names, out):
        run([opts.mlir_bin / "mlir-opt", src, "--pass-pipeline=builtin.module("+",".join(names)+")",
             "-o", out])
    loops = directory / "loops.mlir"
    passes(inputs, libgen._PRE_LOW_PRECISION_LEGALIZATION_PASSES, loops)
    legalized = libgen._legalize_low_precision_conversions_for_riscv(loops.read_text())
    legal = directory / "legal.mlir"
    legal.write_text(libgen._legalize_unsupported_math_ops_for_riscv(legalized))
    post = ["func.func(llvm-request-c-wrappers)"] + [
        "arith-expand" if p == "arith-expand{include-f4e2m1=true}" else p
        for p in libgen._POST_LOW_PRECISION_LEGALIZATION_PASSES]
    passes(legal, post, directory / "llvm.mlir")
    run([opts.mlir_bin / "mlir-translate", "--mlir-to-llvmir", directory / "llvm.mlir", "-o", directory / "host.ll"])
    run([opts.llc, "-O2", "-mtriple=arm64-apple-macosx14.0", "-mattr=+fullfp16", "-filetype=obj",
         directory / "host.ll", "-o", directory / "host.o"])
    support = directory / "math.c"
    support.write_text("#include <math.h>\nfloat rsqrtf(float x) { return 1.0f/sqrtf(x); }\n")
    dylib = directory / "host.dylib"
    run(["clang", "-dynamiclib", directory / "host.o", support, "-o", dylib])
    kernel = getattr(ctypes.CDLL(str(dylib.resolve())), "_mlir_ciface_" + symbol)
    kernel.restype = None
    return kernel


def run_native(kernel, inputs, expected):
    storage, tensors = [], []
    for i, t in enumerate(inputs + expected):
        backing = torch.full((t.numel()+128,), -123.5, dtype=t.dtype)
        view = backing[64:-64].view_as(t)
        if i < len(inputs):
            view.copy_(t)
        else:
            view.fill_(float("nan"))
        storage.append(backing)
        tensors.append(view)
    descriptors = [descriptor(t) for t in tensors]
    kernel.argtypes = [ctypes.c_void_p] * len(descriptors)
    kernel(*[ctypes.byref(d) for d in descriptors])
    for b in storage:
        if not ((b[:64] == -123.5).all() and (b[-64:] == -123.5).all()):
            raise ValueError("native buffer guard changed")
    for original, observed in zip(inputs, tensors):
        torch.testing.assert_close(original, observed, rtol=0, atol=0)
    outputs = [as_numpy(t).copy() for t in tensors[len(inputs):]]
    if not all(np.isfinite(a).all() for a in outputs):
        raise ValueError("non-finite or unwritten output on finite fixture")
    return outputs


def compare(observed, reference, atol, rtol):
    mismatch, maximum, example = 0, 0., None
    per_output = []
    for output, (a, b) in enumerate(zip(observed, reference, strict=True)):
        if a.shape != b.shape or a.dtype != b.dtype:
            raise ValueError("output signature mismatch")
        a, b = a.astype(np.float64), b.astype(np.float64)
        if not (np.isfinite(a).all() and np.isfinite(b).all()):
            raise ValueError("non-finite value on finite fixture")
        err = np.abs(a-b)
        maximum = max(maximum, float(err.max()))
        abs_tol = atol[output] if isinstance(atol, list) else atol
        rel_tol = rtol[output] if isinstance(rtol, list) else rtol
        bad = err > abs_tol + rel_tol * np.abs(b)
        mismatch += int(bad.sum())
        per_output.append(dict(elements=int(bad.size), mismatches=int(bad.sum()), max_abs=float(err.max())))
        if example is None and bad.any():
            index = tuple(np.argwhere(bad)[0])
            example = dict(output=output, index=list(map(int,index)),
                           observed=float(a[index]), reference=float(b[index]))
    return dict(mismatches=mismatch, max_abs=maximum, first_mismatch=example, per_output=per_output)


def case_fixture(test, seed):
    if "/test_engram_fused_weight_kernel.py" in test:
        rng = torch.Generator().manual_seed(seed)
        a, b = [torch.randn(4, 256, dtype=torch.bfloat16, generator=rng) for _ in range(2)]
        return [a, b], [a.float() * b.float()], (0., 0.)
    if test.endswith("::test_engram_gate_kernel_runtime_compare"):
        # Both the single-token path and the next-token prefetch run on the
        # same compiled dynamic-shape function.
        tokens = {7: 1, 29: 2, 101: 3}[seed]
        rng = torch.Generator().manual_seed(seed)
        x, k = [torch.randn(tokens, 4, 512, generator=rng).bfloat16() for _ in range(2)]
        v = torch.randn(tokens, 512, generator=rng).bfloat16()
        w = torch.randn(4, 512, generator=rng)
        xf, kf = x.float(), k.float()
        dot = (xf * kf * w).sum(-1)
        rx, rk = [torch.rsqrt(a.square().mean(-1) + 1e-6) for a in (xf,kf)]
        raw = dot * rx * rk * 0.75
        score = torch.sigmoid(torch.copysign(raw.abs().clamp_min(1e-6).sqrt(), raw))
        y = (xf + score.unsqueeze(-1) * v.float().unsqueeze(1)).bfloat16()
        return [x,k,v,w], [y,dot,score,rx,rk], ([1e-5]*5, [0.016]+[1.3e-6]*4)
    return fixture(test, seed)


def as_numpy(tensor):
    if tensor.dtype == torch.bfloat16:
        return tensor.view(torch.int16).numpy().view(ml_dtypes.bfloat16)
    return tensor.numpy()


def save_outputs(path, groups):
    buffers, meta = {}, {}
    for group, arrays in groups.items():
        for i, arr in enumerate(arrays):
            name = f"{group}_{i}"
            meta[name] = {"shape": list(arr.shape), "dtype": str(arr.dtype)}
            # A uint16 view preserves BF16 payloads for NumPy-only offline readers.
            buffers[name] = arr.view(np.uint16) if arr.dtype == ml_dtypes.bfloat16 else arr
    np.savez_compressed(path, **buffers)
    return {"sha256": digest(path.read_bytes()), "buffers": meta}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for arg in ["repo", "archive", "survey", "host-plugin", "frontend-ops", "mlir-bin", "llc", "out"]:
        parser.add_argument("--"+arg, type=Path, required=True)
    parser.add_argument("--dylib-dirs", required=True)
    parser.add_argument("--match", default=(
        r"\[(?:Relu|Silu|Neg|Add|Sub|Mul)FwdKernel-|/test_engram_fused_weight_kernel.py|"
        r"::test_gemm_basic_runtime_compare\[dtype0-False-False\]$|::test_rms_norm_float32_runtime_compare$"
    ), help="regular expression selecting cases from the survey")
    parser.add_argument("--expect-gate-regression", action="store_true",
                        help="require the unfixed gate to disagree on both multi-position inputs")
    opts = parser.parse_args()
    if platform.system() != "Darwin" or platform.machine() != "arm64":
        parser.error("this native MLIR runner targets macOS arm64")
    opts.out.mkdir(parents=True, exist_ok=False)
    os.environ.setdefault("TILELANG_CACHE_DIR", str(opts.out.parent / "cache"))
    os.environ.setdefault("TVM_FFI_DISABLE_TORCH_C_DLPACK", "1")
    import tilelang
    from tilelang import tvm
    repo = opts.repo.resolve()
    ctypes.CDLL(str(opts.host_plugin.resolve()))
    tilelang.__path__.append(str(repo / "tilelang"))
    load_module("tilelang.engine.phase", repo / "tilelang/engine/phase.py")
    lower = load_module("pinned_lower", repo / "tilelang/engine/lower.py").lower
    ctypes.CDLL(str(opts.frontend_ops.resolve()))
    libgen = load_module("pinned_libgen", repo / "tilelang/jit/adapter/riscv/libgen.py")
    target = tvm.target.Target("riscv")
    tests = json.loads((opts.survey / "summary.json").read_text())["cases"]
    if opts.match:
        tests = {n:k for n,k in tests.items() if re.search(opts.match, n)}
    if not tests:
        parser.error("no matching fixtures")
    if opts.expect_gate_regression and (len(tests) != 1 or not next(iter(tests)).endswith(
            "::test_engram_gate_kernel_runtime_compare")):
        parser.error("--expect-gate-regression requires selecting only Engram gate forward")
    rows = {}
    with zipfile.ZipFile(opts.archive) as archive:
        for test, key in tests.items():
            directory = opts.out / key
            directory.mkdir()
            func = tvm.ir.load_json(gzip.decompress(archive.read(f"tir/{key}.json.gz")).decode())
            if digest(func.script().encode()) != key:
                raise ValueError("original input program hash mismatch")
            with tvm.transform.PassContext(opt_level=3):
                art = lower(func, target=target)
                final = tvm.tir.transform.LowerInitBlock()(art.device_mod)
            fn, = final.functions.values()
            evaluate = evaluator(fn)
            mlir = art.kernel_source
            if mlir.encode() != (opts.survey/key/"structured.mlir").read_bytes():
                raise ValueError("fresh first MLIR differs from archived first MLIR")
            tir = final.script()
            (directory/"final.tir").write_text(tir)
            (directory/"final.tvm.json").write_text(tvm.ir.save_json(final))
            symbol = str(fn.attrs["global_symbol"])
            kernel = compile_mlir(mlir, directory/"baseline", opts, libgen, symbol)
            record = dict(source=key, final_tir_sha256=digest(tir.encode()),
                          first_mlir_sha256=digest(mlir.encode()),
                          lower_init_block_unchanged=bool(tvm.ir.structural_equal(final, art.device_mod)),
                          seeds={})
            mutation = None
            if "SubFwdKernel" in test or "gemm_basic" in test:
                changed, details = swap_inputs(mlir, "sub" if "SubFwdKernel" in test else "gemm")
                mutation = compile_mlir(changed, directory/"swapped", opts, libgen, symbol)
                record["injected_operand_swap"] = {**details, "mlir_sha256":digest(changed.encode())}
            for seed in (7, 29, 101):
                inputs, refs, (atol, rtol) = case_fixture(test, seed)
                reference = [as_numpy(t) for t in refs]
                tir_outputs = evaluate([as_numpy(t) for t in inputs], reference)
                native = run_native(kernel, inputs, refs)
                result = dict(atol=atol, rtol=rtol,
                              elements=sum(a.size for a in reference),
                              mlir_vs_tir=compare(native, tir_outputs, atol, rtol),
                              tir_vs_torch=compare(tir_outputs, reference, atol, rtol),
                              mlir_vs_torch=compare(native, reference, atol, rtol))
                expected_difference = opts.expect_gate_regression and seed in (29,101)
                groups = dict(inputs=[as_numpy(t) for t in inputs], torch=reference,
                              tir=tir_outputs, mlir=native)
                result["expected_difference"] = expected_difference
                record["seeds"][seed] = result
                rows[test] = record
                save(opts.out/"checks.json", rows)
                if (result["tir_vs_torch"]["mismatches"] or
                    bool(result["mlir_vs_tir"]["mismatches"]) != expected_difference or
                    bool(result["mlir_vs_torch"]["mismatches"]) != expected_difference):
                    raise AssertionError((test, seed, result))
                if mutation is not None:
                    fault = run_native(mutation, inputs, refs)
                    groups["injected"] = fault
                    result["injected_mlir_vs_tir"] = compare(fault, tir_outputs, atol, rtol)
                    if not result["injected_mlir_vs_tir"]["mismatches"]:
                        raise AssertionError("injected operand swap was undetected")
                result["raw_outputs"] = save_outputs(directory/f"seed-{seed}.npz", groups)
                record["seeds"][seed] = result
            rows[test] = record
            save(opts.out/"checks.json", rows)
            print(test, "matched expected outcomes", flush=True)


if __name__ == "__main__":
    main()
