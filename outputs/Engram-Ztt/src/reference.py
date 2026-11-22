"""Host CPU entry ABI and independent PyTorch definition used for Engram checks."""
import ctypes as C
import torch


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


def fwd_ref(x,k,v,w,scale):
    dot=(x*k*w).sum(-1)
    rx=torch.rsqrt(x.square().mean(-1)+1e-6)
    rk=torch.rsqrt(k.square().mean(-1)+1e-6)
    z=dot*rx*rk*scale
    g=torch.sigmoid(torch.copysign(z.abs().clamp_min(1e-6).sqrt(),z))
    return x+g.unsqueeze(-1)*v.unsqueeze(1),dot,g,rx,rk
