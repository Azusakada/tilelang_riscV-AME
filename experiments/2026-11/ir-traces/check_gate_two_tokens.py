"""Execute an Agent-proposed gate-forward counterexample on the existing CPU backend."""
import json
import os
from pathlib import Path
import sys

repo = Path(os.environ.get("ENGRAM_REPO", "~/tilelang-riscv-latest"))
sys.path[:0] = [str(repo), str(repo / "3rdparty/TileKernels")]
os.environ.setdefault("TVM_FFI_DISABLE_TORCH_C_DLPACK", "1")

import torch
import tilelang
import tile_kernels.engram.engram_gate_kernel as gate_module


def main():
    root = Path(sys.argv[1])
    root.mkdir(parents=True, exist_ok=False)
    old_query = gate_module.get_max_smem_per_sm
    gate_module.get_max_smem_per_sm = lambda: 8192
    try:
        func = gate_module.get_engram_gate_fwd_kernel.get_tir(
            512, 1e-6, 0.75, 2048, 512, 512, 1,
            clamp_value=1e-6, hc_mult=4,
        )
    finally:
        gate_module.get_max_smem_per_sm = old_query
    (root / "00_input_tir.py").write_text(func.script())
    kernel = tilelang.compile(
        func, out_idx=[4, 5, 6, 7, 8], target="riscv",
        pass_configs={"tl.enable_dump_ir": True, "tl.dump_ir_path": str(root / "tir_passes")},
    )
    (root / "01_lowered_tir.py").write_text(kernel.artifact.device_mod.script())
    (root / "02_structured.mlir").write_text(kernel.artifact.kernel_source)
    reports = []
    try:
        for tokens in (1, 2):
            x = torch.stack([torch.full((4, 512), float(t+1), dtype=torch.bfloat16) for t in range(tokens)])
            k = torch.ones_like(x)
            v = torch.zeros(tokens, 512, dtype=torch.bfloat16)
            w = torch.ones(4, 512, dtype=torch.float32)
            xf, kf, vf = x.float(), k.float(), v.float()
            dot = (xf * kf * w).sum(-1)
            rx = torch.rsqrt(xf.square().mean(-1) + 1e-6)
            rk = torch.rsqrt(kf.square().mean(-1) + 1e-6)
            score = dot * rx * rk * 0.75
            gate = torch.sigmoid(torch.copysign(score.abs().clamp_min(1e-6).sqrt(), score))
            out = (xf + gate.unsqueeze(-1) * vf.unsqueeze(1)).bfloat16()
            expected = (out, dot, gate, rx, rk)
            actual = kernel(x, k, v, w)
            record = {"num_tokens": tokens, "input": "x[token]=token+1; k=1; v=0; w=1; hidden=512; heads=4; scalar=.75; eps=clamp=1e-6", "outputs": {}}
            tensors = {}
            for name, a, b in zip(("output", "dot", "gate_score", "rstd_x", "rstd_k"), actual, expected):
                error = (a.double()-b.double()).abs()
                mismatches = (a != b).nonzero()
                item = {"shape": list(a.shape), "dtype": str(a.dtype), "max_abs_error": float(error.max()), "unequal_elements_exact": len(mismatches)}
                try:
                    torch.testing.assert_close(a, b)
                    item["assert_close"] = "passed"
                except AssertionError as e:
                    item["assert_close"] = "failed"
                    item["assertion"] = str(e)
                if len(mismatches):
                    pos = tuple(mismatches[0].tolist())
                    item["first_unequal"] = {"index": list(pos), "actual": float(a[pos]), "expected": float(b[pos])}
                if name == "output":
                    # v is identically zero, so this expectation is independent of the gate formula.
                    item["identity_out_equals_x"] = bool(torch.equal(a, x))
                    item["actual_token0_head0_0_16"] = a[0, 0, :16].float().tolist()
                    item["expected_token0_head0_0_16"] = x[0, 0, :16].float().tolist()
                record["outputs"][name] = item
                tensors[name] = {"actual": a.float().tolist(), "expected": b.float().tolist()}
            record["all_outputs_passed"] = all(i["assert_close"] == "passed" for i in record["outputs"].values())
            (root / f"values_tokens_{tokens}.json").write_text(json.dumps(tensors))
            reports.append(record)
    finally:
        kernel.close()
    (root / "counterexample_results.json").write_text(json.dumps(reports, indent=2) + "\n")
    print(json.dumps(reports, indent=2))
    return 0 if all(r["all_outputs_passed"] for r in reports) else 1


if __name__ == "__main__":
    raise SystemExit(main())
