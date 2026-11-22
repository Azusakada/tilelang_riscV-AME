"""Compile from the archived TileLang MLIR and test original/optimized SG2044 code."""
import json
import os
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent
engram = Path(os.environ["ENGRAM_HOME"]) / "Engram-gate-AME"
sys.path.insert(0, str(engram / "src"))
import check_values as oracle
from compile_kernels import lower_file

out = root / "build/shapes"
out.mkdir(parents=True, exist_ok=True)
def implementations(directory, kind):
    symbol = oracle.NAMES[kind][0]
    return {"cpu": oracle.Kernel(engram / "results" / directory.name / "canonical.so", symbol),
            "optimized": oracle.Kernel(directory / "optimized.so", symbol)}

oracle.implementations = implementations
summary = {}
for name, width in [("fwd512", 512), ("fwd768", 768), ("fwd4096", 4096), ("bwd1024", 0)]:
    case = out / name
    case.mkdir(exist_ok=True)
    before = engram / "results" / name / "canonical.mlir"
    after = case / "optimized.mlir"
    with (case / "remarks.log").open("w") as log:
        subprocess.run(["mlir-opt", "--load-pass-plugin=" + str(root/"build/copy-pass.so"),
            "--pass-pipeline=builtin.module(func.func(tilelang-dedup-copies),canonicalize,cse)",
            before, "-o", after], check=True, stderr=log)
    lower_file(after, False)
    result = oracle.forward(case, width) if width else oracle.backward(case)
    (case / "checks.json").write_text(json.dumps(result, indent=2))
    rows = [metric for c in result.values() for metric in c["optimized"].values()]
    summary[name] = {"cases": len(result), "elements": sum(c["elements"] for c in rows),
        "bit_differences": sum(c["bit_differences_from_cpu"] for c in rows),
        "outside_tolerance": sum(c["outside_reference_tolerance"] for c in rows),
        "rewrites": (case/"remarks.log").read_text().count("remark: collapsed")}
    (out / "summary.json").write_text(json.dumps(summary, indent=2))
    print(name, summary[name], flush=True)
    assert not summary[name]["bit_differences"] and not summary[name]["outside_tolerance"]
