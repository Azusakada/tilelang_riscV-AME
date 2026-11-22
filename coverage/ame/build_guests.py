"""Build scalar and two AME variants from the same structured MLIR and unmodified fixtures."""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import re
import subprocess
import shutil

HERE = Path(__file__).resolve().parent

def make_driver(path, fixtures, symbol, matrix):
    cases = sorted((d for d in fixtures.iterdir() if d.is_dir()),key=lambda p:int(p.name))
    if not cases:
        raise ValueError("missing fixtures")
    entries = []
    for case in cases:
        f = json.loads((case/"fixture.json").read_text())
        if f["seed"] != int(case.name):
            raise ValueError("seed mismatch")
        for i,buf in enumerate(f["buffers"]):
            if hashlib.sha256((case/f"buffer-{i}.bin").read_bytes()).hexdigest()!=buf["sha256"]:
                raise ValueError("fixture hash mismatch")
        entries.append(f)
    specs = entries[0]["buffers"]
    dtype_bytes = {"torch.float16":2,"torch.float32":4}
    lens = [math.prod(b["shape"])*dtype_bytes[b["dtype"]] for b in specs]
    lines = ['#include <stdint.h>','#include <stdio.h>','#include <string.h>',
             'extern uint64_t tl_claim(void), tl_release(void);',
             'extern volatile uint64_t tl_ame_tiles;',
             'static void emit(FILE *f, const void *p, int n){const unsigned char *s=p; while(n--) fputc(*s++,f);}',
             'static inline uint64_t cycles(void){uint64_t t; asm volatile("rdcycle %0":"=r"(t)::"memory"); return t;}',
             'extern void '+symbol+'('+','.join(['void *']*len(specs))+');']
    asm = ['.section .rodata']
    args = []
    for i, (buf,nb) in enumerate(zip(specs,lens)):
        shape = buf["shape"]
        strides = [math.prod(shape[j+1:]) for j in range(len(shape))]
        lines.append(f'static _Alignas(64) unsigned char raw{i}[{nb}+128];')
        lines.append('static struct { void *a,*p; long off,sz[%d],st[%d]; } d%d={raw%d+64,raw%d+64,0,{%s},{%s}};'
                     %(len(shape),len(shape),i,i,i,','.join(map(str,shape)),','.join(map(str,strides))))
        args.append('&d'+str(i))
        if buf["role"] == "input":
            lines.append(f'extern const unsigned char input{i}[];')
            asm.extend(['.balign 64',f'.globl input{i}',f'input{i}:'])
            for case,f in zip(cases,entries):
                if f["buffers"][i]["shape"]!=shape or f["buffers"][i]["dtype"]!=buf["dtype"]:
                    raise ValueError("inconsistent fixtures")
                asm.append(f'.incbin "{(case/f"buffer-{i}.bin").resolve()}"')
    lines.append('int main(int argc,char **argv){ if(argc!=2)return 1; FILE *f=fopen(argv[1],"wb"); if(!f)return 2;')
    lines.append(f'for(unsigned seed=0; seed<{len(cases)}; ++seed) {{')
    for i,(b,n) in enumerate(zip(specs,lens)):
        lines.append(f'memset(raw{i},0xa5,sizeof(raw{i}));')
        if b["role"]=="input":
            lines.append(f'memcpy(raw{i}+64,input{i}+seed*{n},{n});')
        else:
            lines.append(f'memset(raw{i}+64,0xff,{n});')
    if matrix:
        lines.append('if(!(tl_claim()&1))return 3;')
    lines.extend(['tl_ame_tiles=0;', 'uint64_t start=cycles();',symbol+'('+','.join(args)+');',
                  'uint64_t meta[4]={cycles()-start,tl_ame_tiles,0,1};'])
    if matrix:
        lines.append('meta[2]=tl_release();')
    for i,(b,n) in enumerate(zip(specs,lens)):
        lines.append(f'for(int j=0;j<64;j++)if(raw{i}[j]!=0xa5||raw{i}[64+{n}+j]!=0xa5)meta[3]=0;')
        if b["role"]=="input":
            lines.append(f'if(memcmp(raw{i}+64,input{i}+seed*{n},{n}))meta[3]=0;')
    lines.append('emit(f,meta,sizeof(meta));')
    for i,(b,n) in enumerate(zip(specs,lens)):
        if b["role"]=="output": lines.append(f'emit(f,raw{i}+64,{n});')
    lines.append('} return fclose(f)!=0;}')
    (path/"driver.c").write_text('\n'.join(lines)+'\n')
    (path/"inputs.s").write_text('\n'.join(asm)+'\n')
    return [f["seed"] for f in entries]

def compiler_tools(llvm, common, env):
    def run(*cmd, **kwargs): return subprocess.run(cmd,check=True,env=env,**kwargs)
    flags=['--target=riscv64-unknown-elf','-march=rv64gc_zfh','-mabi=lp64d','-O2',
           '-ffreestanding','-mcmodel=medany','-ffp-contract=off','-fno-vectorize','-fno-slp-vectorize',
           '-ffunction-sections','-fdata-sections','-I'+str(common/'include')]
    def object_from_ir(src,obj,options=()):
        run(llvm/'llc','-O2','-mtriple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh','-target-abi=lp64d',
            '-code-model=medium',*options,'-filetype=obj',src,'-o',obj)
    def c_object(src,obj,*more,backend=()):
        ir=obj.with_suffix('.ll')
        run('clang',*flags,*more,'-S','-emit-llvm',src,'-o',ir)
        object_from_ir(ir,obj,backend)
    def assemble(src,obj):
        asm=obj.with_suffix('.pre.s')
        run('clang','-E','-P','-x','assembler-with-cpp',src,'-o',asm)
        run(llvm/'llvm-mc','-triple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh',
            '-target-abi=lp64d','-filetype=obj',asm,'-o',obj)
    return run,object_from_ir,c_object,assemble

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for n in ('survey','fixtures','mlir','llvm','lld','plugin','gem5-src','out'):
        p.add_argument('--'+n,type=Path,required=True)
    p.add_argument('--dylib-dirs')
    p.add_argument('--semihost-object',type=Path,help='prebuilt runtime.o from the AME_gem5 reference build')
    args=p.parse_args()
    out=args.out.resolve()
    out.mkdir(exist_ok=False,parents=True)
    common=args.gem5_src.resolve()/'example/common'
    llvm=args.llvm.resolve()/'bin'
    mlir=args.mlir.resolve()/'bin'
    env=dict(os.environ)
    if args.dylib_dirs: env["DYLD_LIBRARY_PATH"]=args.dylib_dirs
    run,object_from_ir,c_object,assemble=compiler_tools(llvm,common,env)
    assemble(common/'crt0.S',out/'crt.o')
    assemble(HERE/'tiles.S',out/'tiles.o')
    if args.semihost_object:
        shutil.copyfile(args.semihost_object,out/'semihost.o')
    else:
        c_object(common/'runtime.c',out/'semihost.o','-march=rv64gc','-mno-relax','-O0','-fno-builtin',
                 backend=('-function-sections','-data-sections'))
    (out/'rsqrt.c').write_text('float rsqrtf(float x){ return 1.0f/__builtin_sqrtf(x); }\n')
    c_object(out/'rsqrt.c',out/'rsqrt.o','-fno-math-errno')
    for reuse in (0,1):
        c_object(HERE/'runtime.c',out/f'ame{reuse}.o',f'-DREUSE_FORMAT={reuse}')
    (out/'scalar_counter.c').write_text('#include <stdint.h>\nvolatile uint64_t tl_ame_tiles;\n')
    c_object(out/'scalar_counter.c',out/'scalar_counter.o')
    report={}
    summary=json.loads((args.survey/'summary.json').read_text())
    for test,key in summary['cases'].items():
        src=args.survey/key/'structured.mlir'
        if not (args.fixtures/key).is_dir(): continue
        dest=out/key
        dest.mkdir(exist_ok=True)
        base="func.func(llvm-request-c-wrappers),canonicalize,cse,select-tilelang-ame,func.func(convert-linalg-to-loops),canonicalize,cse,select-tilelang-ame"
        run(mlir/'mlir-opt','--load-pass-plugin='+str(args.plugin.resolve()),'--pass-pipeline=builtin.module('+base+')',
            src,'-o',dest/'selected.mlir')
        calls=sorted(set(re.findall(r'\bcall @(tl_ame_\w+)',(dest/'selected.mlir').read_text())))
        if not calls: continue
        post='convert-scf-to-cf,expand-strided-metadata,lower-affine,finalize-memref-to-llvm,arith-expand,convert-math-to-libm,convert-math-to-llvm,convert-arith-to-llvm,convert-func-to-llvm,convert-cf-to-llvm,reconcile-unrealized-casts'
        run(mlir/'mlir-opt','--pass-pipeline=builtin.module('+post+')',dest/'selected.mlir','-o',dest/'ame.llvm.mlir')
        run(mlir/'mlir-translate','--mlir-to-llvmir',dest/'ame.llvm.mlir','-o',dest/'ame.ll')
        report[key]={'test':test,'helpers':calls,'variants':{}}
        symbol=summary['results'][key]['symbol']
        for mode in ('scalar','ame','reuse'):
            d=dest/mode; d.mkdir()
            ir=(args.survey/key/'kernel.ll' if mode=='scalar' else dest/'ame.ll').read_text()
            if symbol=='main': ir=ir.replace('@main(', '@tilelang_kernel(')
            (d/'kernel.ll').write_text(ir)
            object_from_ir(d/'kernel.ll',d/'kernel.o')
            seeds=make_driver(d,args.fixtures/key,'_mlir_ciface_'+symbol,mode!='scalar')
            c_object(d/'driver.c',d/'driver.o')
            assemble(d/'inputs.s',d/'inputs.o')
            runtime=[out/'scalar_counter.o'] if mode=='scalar' else [out/'tiles.o',out/f'ame{int(mode=="reuse")}.o']
            run(args.lld,'--gc-sections','-T',common/'link.ld',out/'crt.o',out/'semihost.o',out/'rsqrt.o',
                d/'driver.o',d/'inputs.o',d/'kernel.o',*runtime,'-o',d/'kernel.elf')
            report[key]['variants'][mode]=hashlib.sha256((d/'kernel.elf').read_bytes()).hexdigest()
        report[key]['seeds']=seeds
    if not report: raise ValueError("no selected kernels built")
    (out/'build.json').write_text(json.dumps(report,indent=2)+'\n')
    print('Linked',len(report),'original kernels in three variants.')

if __name__=='__main__':
    main()
