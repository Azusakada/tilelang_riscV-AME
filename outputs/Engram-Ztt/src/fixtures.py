"""Prepare fixed inputs and independent PyTorch ground truth on SG2044."""
from pathlib import Path
import json
import sys
import torch

from reference import Kernel, fwd_ref

def raw(t):
    return t.contiguous().view(torch.uint8).numpy().tobytes()

def prepare(dest, kind, n, variant):
    torch.manual_seed(20261121 + n)
    torch.set_num_threads(1)
    if kind=="weight":
        x,k = [torch.randn(4,256).bfloat16() for _ in range(2)]
        inputs=[x,k]
        refs=[x.float()*k.float()]
        labels=["weight"]
        tol=[(0,0)]
        auto="engram_fused_weight_kernel"
        hand="fused_weight" 
    else:
        width=512 if kind=="forward" else 1024
        x,k=[torch.randn(n,4,width).bfloat16() for _ in range(2)]
        v=torch.randn(n,width).bfloat16()
        w=(torch.randn(4,width)*.2).requires_grad_()
        xf,kf,vf=[t.float().requires_grad_() for t in (x,k,v)]
        scale=.75 if kind=="forward" else .05
        y,dot,g,rx,rk=fwd_ref(xf,kf,vf,w,scale)
        if kind=="forward":
            inputs=[x,k,v,w]
            refs=[y.bfloat16(),dot,g,rx,rk]
            labels=["y","dot","gate","rx","rk"]
            tol=[(1e-5,.016)]+[(2e-5,1e-4)]*4
            auto,hand="engram_gate_fwd_kernel","gate_forward"
        else:
            dy=torch.randn_like(x)
            dx,dk,dv,dw=torch.autograd.grad(y,(xf,kf,vf,w),dy.float(),retain_graph=True)
            parts=[]
            span=(n+1)//2
            for block in range(2):
                mask=torch.zeros_like(dy)
                mask[span*block:span*(block+1)]=dy[span*block:span*(block+1)]
                parts.append(torch.autograd.grad(y,w,mask.float(),retain_graph=True)[0])
            inputs=[dy,x,k,v,w,dot,g,rx,rk]
            refs=[dx.bfloat16(),dk.bfloat16(),dv.bfloat16(),torch.stack(parts)]
            labels=["dx","dk","dv","dw_by_block"]
            tol=[(.002,.02)]*4
            auto,hand="engram_gate_bwd_kernel","gate_backward"
    cpu=Kernel(dest/"cpu.so",auto)(inputs,refs)
    symbol=hand if variant=="hand" else auto
    tensors=inputs+refs
    asm=['.section .rodata,"a",@progbits']
    c=['#include "ztt_llm_case.h"', 'extern uint64_t ztt_products;']
    decl,args,checks,output=[],[],[],[]
    for i,t in enumerate(tensors):
        name=f"buf{i}"
        if i<len(inputs):
            fp=dest/f"{name}.bin"
            fp.write_bytes(raw(t.detach()))
            asm.extend([".balign 64",f".globl {name}",f"{name}:",f'.incbin "{fp.resolve()}"'])
            c.append(f"extern unsigned char {name}[];")
        else:
            size=t.numel()*t.element_size()
            c.append(f"static unsigned char guard{i}[{size}+128] __attribute__((aligned(64)));")
            c.append(f"#define {name} (guard{i}+64)")
            checks.extend([f"memset(guard{i}, 0xa5, sizeof guard{i});",f"memset({name}, 0xff, {size});"])
            output.append((name,size,i))
        desc=[0,*t.shape,*t.stride()]
        decl.extend(["void *","void *",*(["long"]*len(desc))])
        args.extend([name,name,*[str(v)+"L" for v in desc]])
    c.extend(['extern void ztt_init_tls(void);'])
    c.append(f'extern void {symbol}('+', '.join(decl)+');')
    c.extend(['int main(int argc, char **argv) {','if (argc != 3) return 80;','ztt_init_tls();',*checks,
               'ztt_llm_acquire();', 'uint64_t begin,end;', 'asm volatile("rdcycle %0" : "=r"(begin) :: "memory");', f'{symbol}('+', '.join(args)+');',
              'asm volatile("rdcycle %0" : "=r"(end) :: "memory");', 'uint64_t status=ztt_llm_release();','int guards=1;'])
    for name,size,i in output:
        c.append(f'for (unsigned j=0; j<64; ++j) if (guard{i}[j]!=0xa5 || guard{i}[{64+size}+j]!=0xa5) guards=0;')
    c.extend(['FILE *r=fopen(argv[1],"w");','if (!r) return 81;',
              'fprintf(r,"status %llu\\nproducts %llu\\nguards %u\\ncycles %llu\\n",(unsigned long long)status,(unsigned long long)ztt_products,guards,(unsigned long long)(end-begin));',
              'if (fclose(r)) return 82;', 'FILE *data=fopen(argv[2],"wb");','if (!data) return 83;'])
    for name,size,i in output:
        c.append(f'for (unsigned j=0;j<{size};++j) if (fputc({name}[j],data)==EOF) return 84;')
    c.extend(['if (fclose(data)) return 85;','return status || !guards || !ztt_products;', '}'])
    (dest/"driver.c").write_text("\n".join(c)+"\n")
    (dest/"inputs.s").write_text("\n".join(asm)+"\n")
    for label,ref,base in zip(labels,refs,cpu):
        (dest/(label+".torch")).write_bytes(raw(ref.detach()))
        (dest/(label+".cpu")).write_bytes(raw(base))
    if kind=="backward":
        (dest/"dw_sum.torch").write_bytes(raw(dw.detach()))
    (dest/"fixture.json").write_text(json.dumps({"kind":kind,"n":n,"variant":variant,"seed":20261121+n,
         "outputs":[dict(name=l,shape=list(t.shape),dtype=str(t.dtype).split(".")[1],atol=a,rtol=r)
         for l,t,(a,r) in zip(labels,refs,tol)]},indent=2)+"\n")

if __name__=="__main__":
    prepare(Path(sys.argv[1]),sys.argv[2],int(sys.argv[3]),sys.argv[4])
