"""Numerically check emitted AME semantics, original CPU MLIR and handwritten AME."""
import ctypes as C
import json
from pathlib import Path
import re
import torch
from compile_kernels import OUT, lower_file
from cpu_model import expand

torch.set_num_threads(1)
NAMES={"fwd":("engram_gate_fwd_kernel","gate_forward"),
       "bwd":("engram_gate_bwd_kernel","gate_backward")}

class Kernel:
    def __init__(self,path,name):
        self.lib=C.CDLL(str(path.resolve()))
        self.f=getattr(self.lib,name)
        self.f.restype=None
    def __call__(self,inputs,templates):
        outputs=[torch.full_like(t,float("nan")) for t in templates]
        vals,types=[],[]
        for t in [*inputs,*outputs]:
            vals.extend([t.data_ptr(),t.data_ptr(),0,*t.shape,*t.stride()])
            types.extend([C.c_void_p,C.c_void_p]+[C.c_int64]*(1+2*t.ndim))
        self.f.argtypes=types
        self.f(*vals)
        return outputs

def implementations(d,kind):
    auto,hand=NAMES[kind]
    result={"cpu":Kernel(d/"canonical.so",auto),"auto":Kernel(d/"auto_model.so",auto),"packed":Kernel(d/"packed_model.so",auto)}
    if (d/"hand_model.so").is_file():
        result["hand"]=Kernel(d/"hand_model.so",hand)
    return result

def equal_bits(lhs,rhs):
    t=torch.int16 if lhs.dtype==torch.bfloat16 else torch.int32
    return int((lhs.view(t)!=rhs.view(t)).sum())

def compare(named,ref,labels,tols):
    row={}
    for name,actual in named.items():
        stats={}
        for key,a,b,(atol,rtol),base in zip(labels,actual,ref,tols,named["cpu"],strict=True):
            assert torch.isfinite(a).all() and torch.isfinite(b).all()
            off=int((~torch.isclose(a,b,atol=atol,rtol=rtol)).sum())
            bits=equal_bits(a,base)
            stats[key]={"elements":a.numel(),"outside_reference_tolerance":off,"bit_differences_from_cpu":bits,
                        "max_abs_from_reference":float((a.float()-b.float()).abs().max()),"atol":atol,"rtol":rtol}
        row[name]=stats
    return row

def fwd_ref(x,k,v,w,scale):
    dot=(x*k*w).sum(-1)
    rx=torch.rsqrt(x.square().mean(-1)+1e-6)
    rk=torch.rsqrt(k.square().mean(-1)+1e-6)
    z=dot*rx*rk*scale
    g=torch.sigmoid(torch.copysign(z.abs().clamp_min(1e-6).sqrt(),z))
    return x+g.unsqueeze(-1)*v.unsqueeze(1),dot,g,rx,rk

def forward(d,width):
    impl=implementations(d,"fwd")
    cases={}
    for n in (1,2,3,4):
        for case in ("random","identity","ordered"):
            torch.manual_seed(width+19*n)
            x=torch.randn(n,4,width).bfloat16()
            k=torch.randn_like(x); v=torch.randn(n,width).bfloat16(); w=torch.randn(4,width)
            if case=="identity":
                for t in range(n): x[t].fill_(t+1)
                k.fill_(1); v.zero_(); w.fill_(1)
            elif case=="ordered":
                # Vary within tiles, across heads and across sequence positions.
                i=torch.arange(n*4*width).reshape(n,4,width)
                x=(((i%37)-18)/32).bfloat16()
                k=((((i//5)%23)-9)/16).bfloat16()
                j=torch.arange(n*width).reshape(n,width)
                v=(((j%29)-11)/8).bfloat16()
                w=(((i[0]%13)-7)/8).float()
            y,*extra=fwd_ref(x.float(),k.float(),v.float(),w,.75)
            refs=[y.bfloat16(),*extra]
            named={name:kernel([x,k,v,w],refs) for name,kernel in impl.items()}
            tol=[(0,0) if case=="identity" else (1e-5,.016)]+[(2e-5,1e-4)]*4
            cases[f"{n}-{case}"]=compare(named,refs,["output","dot","gate","rx","rk"],tol)
    return cases

def backward(d):
    impl=implementations(d,"bwd")
    cases={}
    for n in (1,2,3,4):
        for case in ("random","zero_dy"):
            torch.manual_seed(231+n)
            x=torch.randn(n,4,1024).bfloat16()
            k=torch.randn_like(x); v=torch.randn(n,1024).bfloat16()
            dy=torch.randn_like(x) if case=="random" else torch.zeros_like(x)
            w=(torch.randn(4,1024)*.2).requires_grad_()
            xf,kf,vf=[a.float().requires_grad_() for a in (x,k,v)]
            y,dot,g,rx,rk=fwd_ref(xf,kf,vf,w,.05)
            dx,dk,dv,dw=torch.autograd.grad(y,(xf,kf,vf,w),dy.float(),retain_graph=True)
            parts=[]
            for block in range(2):
                span=(n+1)//2; mask=torch.zeros_like(dy); mask[block*span:(block+1)*span]=dy[block*span:(block+1)*span]
                parts.append(torch.autograd.grad(y,w,mask.float(),retain_graph=True)[0])
            refs=[dx.bfloat16(),dk.bfloat16(),dv.bfloat16(),torch.stack(parts)]
            named={name:kernel([dy,x,k,v,w,dot,g,rx,rk],refs) for name,kernel in impl.items()}
            for ys in named.values(): ys.append(ys[-1].sum(0))
            refs.append(dw)
            tol=[(0,0) if case=="zero_dy" else (.002,.02)]*5
            cases[f"{n}-{case}"]=compare(named,refs,["dx","dk","dv","dw_by_block","dw_sum"],tol)
    return cases

def run_all():
    report={}
    for name,width in [("fwd512",512),("fwd768",768),("fwd4096",4096),("bwd1024",0)]:
        d=OUT/name
        vals=forward(d,width) if width else backward(d)
        report[name]=vals
        (OUT/"numerical.json").write_text(json.dumps(report,indent=2)+"\n")
        print(name, {impl:sum(m["outside_reference_tolerance"] for case in vals.values() for m in case[impl].values())
                     for impl in next(iter(vals.values()))},flush=True)
    failures=[(name,k,variant,label,m) for name,cases in report.items() for k,row in cases.items()
        for variant,checks in row.items() for label,m in checks.items()
        if m["outside_reference_tolerance"] or (variant in ("auto","packed") and m["bit_differences_from_cpu"])]
    if failures: raise AssertionError((len(failures),failures[:4]))

if __name__=="__main__":
    run_all()
