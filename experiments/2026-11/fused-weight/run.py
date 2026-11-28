"""Build and time complete paired operators in the local RISC-V AME_gem5."""
import argparse
import concurrent.futures
import hashlib
import importlib.util
import json
import math
import os
from pathlib import Path
import re
import struct
import sys

from prepare import HERE, OUTPUTS, TILE, VIEW, CHAIN, host_lower, single, source
ROOT=OUTPUTS.parent
sys.path.insert(0,str(ROOT/"tilelang-ame/coverage/ame"))
from build_guests import compiler_tools
from run_guests import simulate

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    mod=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod
micro=load("gate_micro",CHAIN/"run.py")
ref=load("engram_ref",OUTPUTS/"Engram-Ztt/src/offline_check.py")
PAIRS={"weight":("copy","direct"),"gate":("spill","keep")}
def fixtures(case):
    return OUTPUTS/"Engram-Ztt/evidence"/("forward-hand" if case=="gate" else "weight-hand")

def driver(case):
    original=(fixtures(case)/"driver.c").read_text()
    src=original.replace('#include "ztt_llm_case.h"','#include <stdint.h>\n#include <stdio.h>\n#include <string.h>\nextern uint64_t tl_claim(void),tl_release(void);\nextern void tl_set_fp32(void);')
    src=src.replace('argc != 3','argc != 2').replace('ztt_init_tls();','').replace('ztt_llm_acquire();','if (!(tl_claim() & 1)) return 3;\ntl_set_fp32();').replace('ztt_llm_release();','tl_release();')
    lo=src.index('FILE *r=fopen')
    hi=src.index('if (!data)',lo)
    src=src[:lo]+'FILE *data=fopen(argv[1],"wb");\n'+src[hi:]
    src=src.replace('if (!data) return 83;', '''if (!data) return 83;
uint64_t meta[3]={end-begin,status,guards};
for(unsigned j=0;j<sizeof meta;++j) fputc(((unsigned char*)meta)[j],data);''')
    return src.replace(' || !ztt_products','')

def main(out):
    out=out.resolve()
    out.mkdir(parents=True,exist_ok=False)
    llvm=ROOT/"work/ir-study/tools/llvm-env"
    mlir=Path("/private/tmp/engram-mlir-20-bin/bin")
    coverage=ROOT/"work/ame-coverage"
    g5=next(coverage.glob("AME_gem5-*/example/ame_config.py")).parent.parent
    common=g5/"example/common"
    saved=coverage/"results/guests-source"
    env=dict(os.environ,DYLD_LIBRARY_PATH=str(llvm/"lib")+":/private/tmp/engram-mlir-20-lib/lib")
    run,make_obj,compile_c,assemble=compiler_tools(llvm/"bin",common,env)
    libdir=coverage/"picolibc/usr/riscv64-unknown-elf/lib"
    cfg=["--cpu=minor","--matrix-op-lat=16","--vector-op-lat=6"]
    pipeline="canonicalize,cse,convert-scf-to-cf,expand-strided-metadata,lower-affine,finalize-memref-to-llvm,arith-expand,convert-math-to-llvm,convert-func-to-llvm,convert-arith-to-llvm,convert-cf-to-llvm,reconcile-unrealized-casts"
    cases=[]
    compile_c(ROOT/"work/compiler-rt-bf16/truncsfbf2.c",out/"bf.o")
    assemble(HERE/"picolibc_frame.S",out/"frame.o")
    tile_src=(ROOT/"tilelang-ame/coverage/ame/tiles.S").read_text()
    boundary="  ret\n.macro binary"
    assert tile_src.count(boundary)==1
    # Keep the shared setup return away from the following tile load.
    # The adjacent layout produced low-address warnings on this MinorCPU.
    (out/"tiles.S").write_text(tile_src.replace(boundary, "  ret\n  .rept 64\n  nop\n  .endr\n.macro binary"))
    assemble(out/"tiles.S",out/"tiles.o")
    for case,modes in PAIRS.items():
        c=out/case
        c.mkdir()
        data=fixtures(case)
        (c/"driver.c").write_text(driver(case))
        compile_c(c/"driver.c",c/"driver.o")
        inputs=['.section .rodata']
        for f in sorted(data.glob("buf*.bin")):
            inputs.extend([".balign 64",".globl "+f.stem,f.stem+":",f'.incbin "{f}"'])
        (c/"inputs.s").write_text("\n".join(inputs)+"\n")
        assemble(c/"inputs.s",c/"inputs.o")
        for mode in modes:
            d=c/mode
            d.mkdir()
            text=source(case,mode)
            (d/"full.mlir").write_text(text)
            run(mlir/"mlir-opt","--allow-unregistered-dialect",d/"full.mlir","-o",d/"parsed.mlir")
            # Only the fixed operation sequences from the archived helpers are mapped.
            assert single(VIEW if case=="weight" else TILE) in text
            host=host_lower(text)
            assert 'bosc_ame.' not in host
            (d/"lowered.mlir").write_text(host)
            run(mlir/"mlir-opt",d/"lowered.mlir","--pass-pipeline=builtin.module("+pipeline+")","-o",d/"llvm.mlir")
            run(mlir/"mlir-translate","--mlir-to-llvmir",d/"llvm.mlir","-o",d/"kernel.ll")
            make_obj(d/"kernel.ll",d/"kernel.o")
            extra=[]
            if case=="gate":
                snippet=CHAIN/(mode+".mlir")
                assert snippet.read_text().split("module {\n")[1].rsplit("\n}",1)[0] in text
                (d/"chain.s").write_text(micro.assemble_snippet(snippet).replace("product","chain_product"))
                assemble(d/"chain.s",d/"chain.o")
                extra.append(d/"chain.o")
            run(coverage/"lld-host/bin/ld.lld","--gc-sections","-T",common/"link.ld",saved/"crt.o",saved/"semihost.o",
                c/"driver.o",c/"inputs.o",out/"tiles.o",saved/"rsqrt.o",d/"kernel.o",*extra,
                out/"bf.o",out/"frame.o",libdir/"libm.a",libdir/"libc.a","-o",d/"kernel.elf")
            cases.append((case,mode,d))
    def measure(task):
        case,mode,d,i=task
        dst=d/str(i); dst.mkdir()
        simulate(g5/"build/RISCV/gem5.fast",g5/"example/ame_config.py",cfg,d/"kernel.elf",dst)
        payload=(dst/"guest.bin").read_bytes()
        cycles,status,guards=struct.unpack_from("<3Q",payload)
        assert cycles>0 and status==0 and guards==1,(case,mode,cycles,status,guards)
        data=fixtures(case)
        pos=24; errors={}
        for o in json.loads((data/"fixture.json").read_text())["outputs"]:
            n=math.prod(o["shape"])*(2 if o["dtype"]=="bfloat16" else 4)
            expect=(data/(o["name"]+".torch")).read_bytes()
            actual=payload[pos:pos+n]
            assert len(actual)==len(expect)==n
            errors[o["name"]]=ref.errors(ref.values(actual,o["dtype"]),ref.values(expect,o["dtype"]),o["atol"],o["rtol"])
            pos+=n
        assert pos==len(payload) and not any(errors.values()),(case,mode,errors)
        stats=(dst/"m5/stats.txt").read_text()
        counter={k:int(v) for k,v in re.findall(r'^system\.cpu\.commitStats0\.committedInstType::(MemRead|MemWrite|Matrix|MatrixOP|MatrixMov)\s+(\d+)',stats,re.M)}
        assert len(counter)==5 and counter["Matrix"]>0
        row=dict(cycles=cycles,status=status,guards=guards,errors=errors,counts=counter,output_sha256=hashlib.sha256(payload[24:]).hexdigest())
        (dst/"check.json").write_text(json.dumps(row,indent=2))
        return case,mode,row
    tasks=[(*c,i) for i in range(2) for c in cases]
    results={case:{m:[] for m in modes} for case,modes in PAIRS.items()}
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        for case,mode,row in pool.map(measure,tasks):
            results[case][mode].append(row)
    summary={}
    for case,(a,b) in PAIRS.items():
        left,right=results[case][a],results[case][b]
        assert left[0]==left[1] and right[0]==right[1]
        assert left[0]["output_sha256"]==right[0]["output_sha256"]
        summary[case]={"baseline":a,"candidate":b,"cycles":[left[0]["cycles"],right[0]["cycles"]],
                       "percent_saved":round(100*(1-right[0]["cycles"]/left[0]["cycles"]),2)}
    def digest(path):
        return hashlib.sha256(path.read_bytes()).hexdigest()
    provenance={
        "simulator_source": g5.name,
        "gem5_sha256": digest(g5/"build/RISCV/gem5.fast"),
        "timed_region": "One complete kernel call between two rdcycle instructions",
        "lowering": "Standard MLIR for loops and scalar operations; fixed local mapping for the handwritten 4x4 FP32 AME operations",
        "inputs": {case:{p.name:digest(p) for p in sorted(fixtures(case).glob("buf*.bin"))} for case in PAIRS},
        "artifacts": {case:{mode:{name:digest(out/case/mode/name) for name in ("full.mlir","kernel.elf")} for mode in modes} for case,modes in PAIRS.items()},
    }
    report=dict(summary=summary,runs=results,options=cfg,provenance=provenance)
    (out/"results.json").write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(summary),flush=True)
if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("out",type=Path)
    main(parser.parse_args().out)
