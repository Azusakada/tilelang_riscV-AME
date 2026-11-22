"""Run the host scalar reference build of real lowered kernels against independent PyTorch outputs."""
import argparse
import ctypes
import hashlib
import json
from pathlib import Path
import platform
import subprocess

import torch

def fixture(test, seed):
    gen = torch.Generator().manual_seed(seed)
    def rand(*shape):
        return torch.randn(shape,generator=gen)
    if "gemm_basic" in test and "dtype0-False-False" in test:
        a,b = rand(5,16).half(),rand(16,7).half()
        return [a,b],[(a.float() @ b.float()).half()], (2e-3,1e-2)
    if "rms_norm_float32" in test:
        fused = "fused_add" in test
        width = 256 if fused else 257
        x,w = rand(2,width),rand(width)
        inputs = [x]
        if fused:
            residual = rand(2,width)
            inputs.append(residual)
            x = x + residual
        y = x * torch.rsqrt(x.square().mean(dim=1,keepdim=True)+1e-5) * w
        return inputs+[w], ([y,x] if fused else [y]), (1e-4,1e-4)
    for name,fn in [("Add",torch.add),("Sub",torch.sub),("Mul",torch.mul)]:
        if f"[{name}FwdKernel-" in test:
            x,y = rand(256),rand(256)
            return [x,y],[fn(x,y)],(1e-6,1e-6)
    for name,fn,tol in [("Silu",torch.nn.functional.silu,1e-5),("Relu",torch.relu,1e-6),("Neg",torch.neg,1e-6)]:
        if f"[{name}FwdKernel-" in test:
            x = rand(256)
            return [x],[fn(x)],(tol,tol)
    raise ValueError("no reference for "+test)

def descriptor(tensor):
    fields = [("allocated",ctypes.c_void_p),("aligned",ctypes.c_void_p),("offset",ctypes.c_int64),
              ("sizes",ctypes.c_int64*tensor.ndim),("strides",ctypes.c_int64*tensor.ndim)]
    desc = type("RankedMemRef",(ctypes.Structure,),{"_fields_":fields})
    return desc(tensor.data_ptr(),tensor.data_ptr(),0,tuple(tensor.shape),tuple(tensor.stride()))

def check(kernel, test, directory, seed):
    inputs, expected, (atol,rtol) = fixture(test,seed)
    storage, tensors, meta = [], [], []
    directory.mkdir(parents=True,exist_ok=True)
    for i, original in enumerate(inputs+expected):
        raw = torch.full((original.numel()+128,),-123.5,dtype=original.dtype)
        inner = raw[64:-64].view(original.shape)
        if i < len(inputs):
            inner.copy_(original)
        else:
            inner.fill_(float("nan"))
        original.contiguous().numpy().tofile(directory/f"buffer-{i}.bin")
        meta.append({"shape":list(original.shape),"dtype":str(original.dtype),
                     "role":"input" if i<len(inputs) else "output",
                     "sha256":hashlib.sha256((directory/f"buffer-{i}.bin").read_bytes()).hexdigest()})
        storage.append(raw)
        tensors.append(inner)
    descs = [descriptor(t) for t in tensors]
    kernel.argtypes = [ctypes.c_void_p]*len(descs)
    kernel.restype = None
    kernel(*[ctypes.byref(d) for d in descs])
    for raw in storage:
        if not (torch.all(raw[:64] == -123.5) and torch.all(raw[-64:] == -123.5)):
            raise AssertionError("overwrote buffer guard")
    for produced, original in zip(tensors,inputs):
        torch.testing.assert_close(produced,original,rtol=0,atol=0)
    errors = []
    for produced, ref in zip(tensors[len(inputs):],expected,strict=True):
        torch.testing.assert_close(produced,ref,atol=atol,rtol=rtol)
        errors.append((produced.float()-ref.float()).abs().max().item())
    record = dict(seed=seed,buffers=meta,atol=atol,rtol=rtol,max_abs_errors=errors)
    (directory/"fixture.json").write_text(json.dumps(record,indent=2)+"\n")
    return errors

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("survey",type=Path)
    p.add_argument("--llc",required=True,type=Path)
    p.add_argument("--out",required=True,type=Path)
    args = p.parse_args()
    result = args.out.resolve()
    result.mkdir(exist_ok=False,parents=True)
    support = result/"math.c"
    support.write_text("#include <math.h>\nfloat rsqrtf(float x) { return 1.0f/sqrtf(x); }\n")
    info = json.loads((args.survey/"summary.json").read_text())
    rows = {}
    for test, key in info["cases"].items():
        kernel = args.survey/key/"kernel.ll"
        out = result/key
        out.mkdir(exist_ok=True)
        symbol = info["results"][key]["symbol"]
        subprocess.run([args.llc,"-O2","-mtriple=arm64-apple-macosx14.0","-mattr=+fullfp16",
                        "-filetype=obj",kernel,"-o",out/"host.o"],check=True)
        subprocess.run(["clang","-dynamiclib",out/"host.o",support,"-o",out/"host.dylib"],check=True)
        library = ctypes.CDLL(str(out/"host.dylib"))
        entry = getattr(library,"_mlir_ciface_"+symbol)
        rows[test] = {str(seed):check(entry,test,out/str(seed),seed) for seed in (7,29,101)}
    (result/"checks.json").write_text(json.dumps({"machine":platform.machine(),"results":rows},indent=2)+"\n")
    print(f"{len(rows)} original kernels passed all three host fixtures")

if __name__ == "__main__":
    main()
