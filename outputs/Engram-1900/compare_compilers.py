"""Call the real TileLang JIT on SG2044 for four configurations and compare five outputs."""
import hashlib
import json
import os
from pathlib import Path
import sys
from unittest.mock import patch
import tilelang
import torch
import tvm
import tile_kernels.engram.engram_gate_kernel as gate

here = Path(__file__).resolve().parent
variant = sys.argv[1]
dst = here/"results"/variant
dst.mkdir(parents=True, exist_ok=True)
libpath = Path(tilelang._LIB_PATH).resolve()
expected = here/"isolated" if variant == "patched" else Path(os.environ["ENGRAM_REPO"])
assert libpath.is_relative_to(expected), (variant,libpath,expected)
torch.set_num_threads(1)
report = {"variant":variant, "loaded_library":str(libpath),
          "library_sha256":hashlib.sha256(libpath.read_bytes()).hexdigest(), "shapes":{}}
def inputs(n,h,w,case):
    torch.manual_seed(4000+n+w)
    x = torch.randn(n,h,w).bfloat16()
    k = torch.randn_like(x)
    v = torch.randn(n,w).bfloat16()
    weight = torch.randn(h,w)
    if case == "identity":
        for i in range(n):
            x[i].fill_(i+1)
        k.fill_(1); v.zero_(); weight.fill_(1)
    return x,k,v,weight

def reference(x,k,v,w):
    x,k,v = x.float(),k.float(),v.float()
    dot = (x*k*w).sum(-1)
    rx,rk = (torch.rsqrt(a.square().mean(-1)+1e-6) for a in (x,k))
    z = dot*rx*rk*.75
    g = torch.sigmoid(torch.copysign(z.abs().clamp_min(1e-6).sqrt(),z))
    return (x+g.unsqueeze(-1)*v.unsqueeze(1)).bfloat16(),dot,g,rx,rk

for h,w,sms,shared in [(4,512,1,8192),(4,768,1,10240),(2,1024,2,8192),(4,4096,1,49152)]:
    shape=f"h{h}-d{w}-sm{sms}"
    records={}
    report["shapes"][shape]=records
    with patch.object(gate,"get_max_smem_per_sm",return_value=shared):
        fn=gate.get_engram_gate_fwd_kernel.get_tir(w,1e-6,.75,h*w,w,w,sms,clamp_value=1e-6,hc_mult=h)
    with tvm.transform.PassContext(opt_level=3):
        ir=tilelang.lower(fn,target="riscv")
    (dst/(shape+".mlir")).write_text(ir.kernel_source)
    kernel=tilelang.compile(fn,out_idx=[4,5,6,7,8],target="riscv")
    try:
        for n in (1,2,3,4):
            for case in ("identity","random"):
                args=inputs(n,h,w,case)
                actual=kernel(*args)
                metrics={}
                for key,got,ref in zip(("output","dot","gate","rx","rk"),actual,reference(*args)):
                    if case=="identity" and key=="output": atol,rtol=0,0
                    elif key=="output": atol,rtol=1e-5,.016
                    else: atol,rtol=2e-5,1e-4
                    metrics[key]={"outside_tolerance":int((~torch.isclose(got,ref,atol=atol,rtol=rtol)).sum()),
                                  "bitwise_differences":int((got.view(torch.int16 if got.dtype==torch.bfloat16 else torch.int32)!=ref.view(torch.int16 if ref.dtype==torch.bfloat16 else torch.int32)).sum()),
                                  "elements":got.numel()}
                records[f"{n}-{case}"]=metrics
    finally:
        kernel.close()
    (dst/"checks.json").write_text(json.dumps(report,indent=2)+"\n")
    print(variant,shape,sum(m["outside_tolerance"] for row in records.values() for m in row.values()),flush=True)
