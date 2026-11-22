"""Capture the same PrimFunc on both compiler builds and execute two diagnostic inputs."""
from pathlib import Path
import hashlib
import json
import os
import sys
from unittest.mock import patch
import tilelang
import torch
from tile_kernels.engram import engram_gate_kernel as gate

root = Path(__file__).resolve().parent
sys.path.insert(0, str(Path(os.environ["ENGRAM_HOME"])/"Engram-Ztt/src"))
from reference import fwd_ref

def diagnose(call):
    records = {}
    for n in (1,2):
        x = torch.ones(n,4,512,dtype=torch.bfloat16)
        for t in range(n):
            x[t].fill_(t+1)
        k = torch.ones_like(x)
        v = torch.zeros(n,512,dtype=torch.bfloat16)
        w = torch.ones(4,512)
        y, *extras = fwd_ref(x.float(), k.float(), v.float(), w, .75)
        refs = [y.bfloat16(), *extras]
        actual = call([x,k,v,w], refs)
        fields = {}
        for idx, (name, observed, ref) in enumerate(zip(["output","dot","gate","rx","rk"], actual, refs, strict=True)):
            atol,rtol = (0,0) if idx==0 else (2e-5,1e-4)
            bad = (~torch.isclose(observed,ref,atol=atol,rtol=rtol)).nonzero()
            row = {"total": ref.numel(), "mismatches": len(bad)}
            if len(bad):
                point = tuple(bad[0].tolist())
                row["first"] = {"index": point, "expected": float(ref[point]), "observed": str(float(observed[point]))}
            fields[name] = row
        records[str(n)] = fields
    return records

def capture(variant, folder):
    home = Path(os.environ["ENGRAM_HOME"])
    loaded = Path(tilelang._LIB_PATH).resolve()
    expected = home/"Engram-1900/isolated" if variant=="patched" else Path(os.environ["ENGRAM_REPO"])
    if not loaded.is_relative_to(expected):
        raise ValueError((loaded,expected))
    torch.set_num_threads(1)
    out = folder/variant
    out.mkdir(parents=True, exist_ok=False)
    with patch.object(gate,"get_max_smem_per_sm",return_value=8192):
        fn = gate.get_engram_gate_fwd_kernel.get_tir(512,1e-6,.75,2048,512,512,1,
                                                     hc_mult=4,clamp_value=1e-6)
    (out/"input.tir").write_text(fn.script())
    kernel = tilelang.compile(fn, out_idx=[4,5,6,7,8], target="riscv",
              pass_configs={"tl.enable_dump_ir":True,"tl.dump_ir_path":str(out/"tir_passes")})
    try:
        (out/"device.tir").write_text(kernel.artifact.device_mod.script())
        (out/"structured.mlir").write_text(kernel.artifact.kernel_source)
        result = diagnose(lambda inputs, refs: kernel(*inputs))
    finally:
        kernel.close()
    (out/"jit-check.json").write_text(json.dumps(result,indent=2,allow_nan=False))
    (out/"origin.json").write_text(json.dumps({"loaded":str(loaded),
        "library_sha256":hashlib.sha256(loaded.read_bytes()).hexdigest()},indent=2))
    print(variant, {n:{name:v["mismatches"] for name,v in fields.items()} for n,fields in result.items()}, flush=True)

if __name__=="__main__":
    capture(sys.argv[1], Path(sys.argv[2]).resolve())
