"""Controlled counterfactual on the archived gate-forward MLIR for hidden=512, heads=4.

Allow prefetching the next sequence position only on lane 31 of the consumer
loop. Lane 31 has already consumed its first tile when it reaches this site.
Run both versions with the same compiler, BF16 runtime, inputs and tolerances.
"""
import ctypes as C
import difflib
import hashlib
import json
import os
import re
from pathlib import Path
import torch
from experiment import OUT, native_lib, run

HERE = OUT/"gate-prefetch"
HERE.mkdir(parents=True,exist_ok=True)
src = Path(os.environ["ENGRAM_HOME"])/"verified/new/gate_forward/canonical.mlir"
original = src.read_text()
before = """              %33 = arith.cmpi slt, %31, %32 : i32
              scf.if %33 {
                scf.for %arg13 = %c0 to %c256 step %c1 {"""
after = """              %33 = arith.cmpi slt, %31, %32 : i32
              %last_consumer = arith.cmpi eq, %arg11, %c31 : index
              %can_prefetch = arith.andi %33, %last_consumer : i1
              scf.if %can_prefetch {
                scf.for %arg13 = %c0 to %c256 step %c1 {"""
assert original.count(before)==1
def delay_values(body):
    # Match only the two full-width copies from formal argument v into the
    # shared k/v slots in this trace. Keep all input indices and values intact.
    loop = re.compile(r"^          scf\.for %arg12 = %c0 to %c256 step %c1 \{\n.*?^          \}", re.M | re.S)
    count = 0
    def guard(m):
        nonlocal count
        block = m[0]
        if "memref.load %arg2[" not in block:
            return block
        count += 1
        pred = f"%last_key_reader_{count}"
        nested = "\n".join("  "+line for line in block.splitlines())
        return f"          {pred} = arith.cmpi eq, %arg11, %c31 : index\n          scf.if {pred} {{\n{nested}\n          }}"
    ret = loop.sub(guard,body)
    assert count == 2
    return ret

with_prefetch = original.replace(before,after)
with_values = delay_values(original)
fixed = delay_values(with_prefetch)
(HERE/"prefetch.diff").write_text("".join(difflib.unified_diff(original.splitlines(True), fixed.splitlines(True),fromfile="before.mlir",tofile="after.mlir")))
libs = {}
for name,body in [("before",original),("delay_next",with_prefetch),("delay_v",with_values),("after",fixed)]:
    p = HERE/(name+".mlir")
    p.write_text(body)
    # Expand the initialization linalg.fill before the common LLVM pipeline.
    low = HERE/(name+".loops.mlir")
    run("buddy-opt",p,"--convert-linalg-to-loops","-o",low)
    libs[name] = C.CDLL(str(native_lib(HERE,low,name))).engram_gate_fwd_kernel


def call(f, *tensors):
    items, types = [], []
    for t in tensors:
        items.extend([t.data_ptr(),t.data_ptr(),0,*t.shape,*t.stride()])
        types.extend([C.c_void_p,C.c_void_p]+[C.c_int64]*(1+2*t.ndim))
    f.argtypes = types
    f.restype = None
    f(*items)


torch.set_num_threads(1)
torch.manual_seed(41)
results={"source_sha256":hashlib.sha256(original.encode()).hexdigest(),"cases":{}}
for s in (1,2,3,4):
    for name in ("identity","random"):
        x = torch.randn(s,4,512).bfloat16()
        k,v,w = torch.randn_like(x),torch.randn(s,512).bfloat16(),torch.randn(4,512)
        if name == "identity":
            for i in range(s):
                x[i].fill_(i+1)
            k.fill_(1); v.zero_(); w.fill_(1)
        xf,kf,vf = x.float(),k.float(),v.float()
        dot = (xf*kf*w).sum(-1)
        rx,rk = torch.rsqrt(xf.square().mean(-1)+1e-6),torch.rsqrt(kf.square().mean(-1)+1e-6)
        z = dot*rx*rk*.75
        g = torch.sigmoid(torch.copysign(z.abs().clamp_min(1e-6).sqrt(),z))
        reference = [(xf+g.unsqueeze(-1)*vf.unsqueeze(1)).bfloat16(),dot,g,rx,rk]
        case = {}
        for variant,f in libs.items():
            actual = [torch.full_like(t,float("nan")) for t in reference]
            call(f,x,k,v,w,*actual)
            checks = {}
            for key,got,ref in zip(["out","dot","gate","rx","rk"],actual,reference):
                tol = (dict(atol=0,rtol=0) if name=="identity" and key=="out" else
                       dict(atol=1e-5,rtol=.016) if key=="out" else dict(atol=2e-5,rtol=1e-4))
                close = torch.isclose(got,ref,**tol)
                checks[key]={"outside_tolerance":int((~close).sum()),"exact_differences":int((got!=ref).sum())}
                if variant == "after" and not bool(close.all()):
                    print("unexpected mismatch",s,name,key,checks[key],flush=True)
                if name=="identity" and key=="out":
                    bad = (got!=ref)
                    checks[key]["mismatches_by_position"] = bad.sum((1,2)).tolist()
                    if s==2:
                        checks[key]["first_position_head0_intervals"] = [
                            [lo,hi,int(bad[0,0,lo:hi].sum())] for lo,hi in [(0,8),(8,256),(256,512)]]
            case[variant]=checks
        if name=="identity":
            assert case["before"]["out"]["exact_differences"]==(s-1)*992
        results["cases"][f"{s}-{name}"]=case
        print(s,name,case["before"]["out"]["outside_tolerance"],case["after"]["out"]["outside_tolerance"],flush=True)
assert all(m["outside_tolerance"]==0 for case in results["cases"].values() for m in case["after"].values()), results["cases"].keys()
(HERE/"checks.json").write_text(json.dumps(results,indent=2)+"\n")
