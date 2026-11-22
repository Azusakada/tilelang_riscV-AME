"""Recheck every saved numerical comparison in the boundary experiment (NumPy only)."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import zipfile

import numpy as np


def sha(data):
    return hashlib.sha256(data).hexdigest()


def numbers(payload, tag):
    if tag["dtype"] == "bfloat16":
        if payload.dtype != np.uint16:
            raise ValueError("invalid BF16 storage")
        value = (payload.astype(np.uint32) << 16).view(np.float32)
    else:
        if str(payload.dtype) != tag["dtype"]:
            raise ValueError("dtype mismatch")
        value = payload
    if list(value.shape) != tag["shape"] or not np.isfinite(value).all():
        raise ValueError("invalid shape or value")
    return value.astype(np.float64)


def check(path):
    gate = {}
    with zipfile.ZipFile(path) as z:
        manifests = {run:json.loads(z.read(run+"/checks.json")) for run in ("nine","gate-old","gate-fixed")}
        if [len(records) for records in manifests.values()] != [9,1,1]:
            raise ValueError("incomplete experiment")
        for run, records in manifests.items():
            for name, row in records.items():
                prefix = run+"/"+row["source"]+"/"
                for file, key in [("final.tir","final_tir_sha256"),("first.mlir","first_mlir_sha256")]:
                    if sha(z.read(prefix+file)) != row[key]:
                        raise ValueError(f"{run} {file} hash mismatch")
                if set(row["seeds"]) != {"7","29","101"}:
                    raise ValueError("incomplete seeds")
                injected = row.get("injected_operand_swap")
                if injected and sha(z.read(prefix+"swapped.mlir")) != injected["mlir_sha256"]:
                    raise ValueError("mutation hash mismatch")
                for seed, case in row["seeds"].items():
                    raw = case["raw_outputs"]
                    blob = z.read(prefix+f"seed-{seed}.npz")
                    if sha(blob) != raw["sha256"]:
                        raise ValueError("numerical evidence hash mismatch")
                    pairs = [("mlir","tir"),("tir","torch"),("mlir","torch")]
                    if injected:
                        pairs.append(("injected","tir"))
                    with np.load(io.BytesIO(blob),allow_pickle=False) as arrays:
                        if set(arrays.files) != set(raw["buffers"]):
                            raise ValueError("unexpected arrays")
                        nout = sum(k.startswith("torch_") for k in arrays.files)
                        for left,right in pairs:
                            key = "injected_mlir_vs_tir" if left == "injected" else f"{left}_vs_{right}"
                            measured = case[key]
                            if nout != len(measured["per_output"]):
                                raise ValueError("missing output")
                            mismatches = 0
                            for i, stats in enumerate(measured["per_output"]):
                                a,b = [numbers(arrays[k],raw["buffers"][k]) for k in
                                       (left+"_"+str(i),right+"_"+str(i))]
                                atol,rtol = [t[i] if isinstance(t,list) else t for t in
                                             (case["atol"],case["rtol"])]
                                err = np.abs(a-b)
                                n = int((err > atol+rtol*np.abs(b)).sum())
                                if stats != dict(elements=int(a.size),mismatches=n,max_abs=float(err.max())):
                                    raise ValueError(f"{name} {seed} output {i}: discrepancy")
                                mismatches += n
                            should_fail = (left == "injected" or
                                           (run == "gate-old" and seed != "7" and left == "mlir"))
                            if mismatches != measured["mismatches"] or bool(mismatches) != should_fail:
                                raise ValueError(f"{name} {seed}: unexpected comparison outcome")
                        if run.startswith("gate-"):
                            gate[run,seed] = {k:sha(arrays[k].tobytes()) for k in arrays.files
                                              if k.startswith(("inputs_","tir_","torch_"))}
        old, fixed = [next(iter(manifests[r].values())) for r in ("gate-old","gate-fixed")]
        if old["final_tir_sha256"] != fixed["final_tir_sha256"] or old["first_mlir_sha256"] == fixed["first_mlir_sha256"]:
            raise ValueError("unexpected gate IR boundary")
        for seed in ("7","29","101"):
            if gate["gate-old",seed] != gate["gate-fixed",seed]:
                raise ValueError("changed gate inputs, reference, or TIR outputs")
    print("Verified 10 operators, both injected operand swaps, and the gate regression before and after repair.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    check(parser.parse_args().archive)
