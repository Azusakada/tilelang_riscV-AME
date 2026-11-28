"""Regression for reading a shared tile after another simulated lane has reused it."""
import torch
import tilelang
import tile_kernels.engram.engram_gate_kernel as gate


def test_gate_forward_two_sequence_positions(monkeypatch):
    monkeypatch.setattr(gate, "get_max_smem_per_sm", lambda: 8192)
    heads, width = 4, 512
    x = torch.ones(2, heads, width, dtype=torch.bfloat16)
    x[1].fill_(2)
    k = torch.ones_like(x)
    v = torch.zeros(2, width, dtype=torch.bfloat16)
    w = torch.ones(heads, width)
    fn = gate.get_engram_gate_fwd_kernel.get_tir(
        width, 1e-6, .75, heads*width, width, width, 1,
        hc_mult=heads, clamp_value=1e-6,
    )
    kernel = tilelang.compile(fn, out_idx=[4, 5, 6, 7, 8], target="riscv")
    try:
        out, dot, _, _, rstd_k = kernel(x, k, v, w)
    finally:
        kernel.close()
    torch.testing.assert_close(out, x, atol=0, rtol=0)
    torch.testing.assert_close(dot, x.float().sum(-1), atol=0, rtol=0)
    torch.testing.assert_close(rstd_k, torch.rsqrt(k.float().square().mean(-1)+1e-6))
