"""Pytest plugin: record original Engram tests without changing their assertions."""
import datetime
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import traceback

import pytest

ROOT = Path(os.environ["ENGRAM_TRACE_DIR"])
REPO = Path(os.environ["ENGRAM_REPO"])
CURRENT = None
CASES = []
REPORTS = []


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n")


def git(*args):
    return subprocess.check_output(["git", "-C", str(REPO), *args], text=True).strip()


def pytest_configure(config):
    import tilelang
    import torch

    ROOT.mkdir(parents=True, exist_ok=False)
    snapshots = ROOT / "sources"
    snapshots.mkdir()
    paths = [
        "3rdparty/TileKernels/tile_kernels/engram/engram_fused_weight_kernel.py",
        "3rdparty/TileKernels/tile_kernels/engram/engram_gate_kernel.py",
        "testing/python/riscv/TileKernels/test_engram_fused_weight_kernel.py",
        "testing/python/riscv/TileKernels/test_engram_gate_kernel.py",
    ]
    source_hashes = {}
    for name in paths:
        p = REPO / name
        shutil.copy2(p, snapshots / p.name)
        source_hashes[name] = hashlib.sha256(p.read_bytes()).hexdigest()
    write_json(ROOT / "environment.json", {
        "started_at_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "machine": platform.machine(), "python": platform.python_version(),
        "tilelang_path": tilelang.__file__, "torch": torch.__version__,
        "tilelang_commit": git("rev-parse", "HEAD"),
        "tilekernels_commit": git("-C", "3rdparty/TileKernels", "rev-parse", "HEAD"),
        "tracked_source_status": git("status", "--porcelain", "--untracked-files=no"),
        "source_sha256": source_hashes,
        "execution_note": "Original pytest functions, reference computations and assertion tolerances unchanged. Existing tests patch hardware smem queries. Compile wrapper enables built-in TVM DumpIR and records MLIR.",
        "env": {k: os.environ.get(k) for k in ["TILELANG_DISABLE_CACHE", "TILELANG_RISCV_MLIR_MODE", "TILELANG_RISCV_LLVM_ROOT"]},
    })
    original_compile = tilelang.compile
    original_assert_close = torch.testing.assert_close

    def compile_with_trace(func, *args, **kwargs):
        case_dir = ROOT / CURRENT.split("::")[-1]
        case_dir.mkdir()
        (case_dir / "00_input_tir.py").write_text(func.script())
        configs = dict(kwargs.get("pass_configs") or {})
        configs.update({"tl.enable_dump_ir": True, "tl.dump_ir_path": str(case_dir / "tir_passes")})
        kwargs["pass_configs"] = configs
        record = {"nodeid": CURRENT, "directory": case_dir.name, "target": str(kwargs.get("target")), "out_idx": kwargs.get("out_idx"), "assertions": [], "compile_status": "started"}
        CASES.append(record)
        try:
            kernel = original_compile(func, *args, **kwargs)
            (case_dir / "01_lowered_tir.py").write_text(kernel.artifact.device_mod.script())
            (case_dir / "02_structured.mlir").write_text(kernel.artifact.kernel_source)
            record["compile_status"] = "passed"
            record["tir_passes"] = [p.name for p in sorted((case_dir / "tir_passes").glob("*.py"))]
            record["boundary_note"] = "01_lowered_tir is artifact.device_mod. Codegen internally calls LowerInitBlock again; inspect final tir_passes snapshot for the immediate codegen input. 02_structured.mlir is the emitted MLIR before later MLIR lowering."
            return kernel
        except Exception:
            record["compile_status"] = "failed"
            (case_dir / "compile_error.txt").write_text(traceback.format_exc())
            raise
        finally:
            write_json(ROOT / "cases.json", CASES)

    def checked_assert_close(actual, expected, *args, **kwargs):
        matches = [c for c in CASES if c["nodeid"] == CURRENT]
        if matches and isinstance(actual, torch.Tensor) and isinstance(expected, torch.Tensor):
            a, b = actual.detach().double(), expected.detach().double()
            entry = {
                "shape": list(actual.shape), "dtype": str(actual.dtype),
                "explicit_tolerances": {k: kwargs[k] for k in ("rtol", "atol") if k in kwargs},
                "tolerance_note": "Absent explicit values use this installed PyTorch assert_close defaults.",
                "max_abs_error": float((a-b).abs().max()) if a.numel() else 0.0,
                "actual_all_finite": bool(torch.isfinite(a).all()),
                "expected_all_finite": bool(torch.isfinite(b).all()),
                "passed": False,
            }
            matches[-1]["assertions"].append(entry)
            try:
                result = original_assert_close(actual, expected, *args, **kwargs)
                entry["passed"] = True
                return result
            finally:
                write_json(ROOT / "cases.json", CASES)
        return original_assert_close(actual, expected, *args, **kwargs)

    tilelang.compile = compile_with_trace
    torch.testing.assert_close = checked_assert_close


def pytest_runtest_setup(item):
    global CURRENT
    CURRENT = item.nodeid


@pytest.hookimpl(hookwrapper=True)
def pytest_runtest_makereport(item, call):
    outcome = yield
    report = outcome.get_result()
    REPORTS.append({"nodeid": report.nodeid, "when": report.when, "outcome": report.outcome, "duration": report.duration})
    write_json(ROOT / "test_reports.json", REPORTS)


def pytest_sessionfinish(session, exitstatus):
    write_json(ROOT / "completion.json", {"exit_code": int(exitstatus), "finished_at_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(), "tracked_source_status": git("status", "--porcelain", "--untracked-files=no")})
    files = {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(ROOT.rglob("*")) if p.is_file() and p.name != "sha256.json"}
    write_json(ROOT / "sha256.json", files)
