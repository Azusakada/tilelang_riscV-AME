"""TileLang -> real MLIR pass -> AME helper -> bare-metal ELF -> gem5.

This is a restricted external-microkernel bridge, not native Ztt intrinsic
lowering or an optimized AME backend. All builds/runs happen on SG2044.
"""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import random
import re
import shlex
import shutil
import signal
import struct
import subprocess
import time

import tilelang
from tilelang.engine import lower
from tilelang.jit.adapter.riscv import libgen
import torch

from gemm import make_gemm

ROOT = Path(__file__).resolve().parent
STUDY = ROOT.parent
LLVM = Path(os.environ["TILELANG_RISCV_LLVM_ROOT"])
AME = STUDY / "ame-gem5"
SUPPORT = STUDY / "ame-work"
MC = SUPPORT / "llvm-mc-build/bin/llvm-mc"
PLUGIN = ROOT / "build/LowerMatmulToAME.so"
FEATURES = "+m,+a,+f,+d,+c,+v,+boscztt,+boscztt-ame-gem5"
CASES = {"baseline": (8, 8, 8), "tails": (7, 9, 6)}


def save(path, obj):
    path.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n")


def f32(x):
    return struct.unpack("<f", struct.pack("<f", x))[0]


class Commands:
    def __init__(self, root):
        self.root = root
        self.commands = []

    def run(self, args, label, *, timeout=180):
        args = list(map(str, args))
        log = self.root / (label + ".log")
        record = {"label": label, "argv": args, "log": str(log)}
        self.commands.append(record)
        print("STAGE", label, flush=True)
        start = time.monotonic()
        with log.open("w") as stream:
            proc = subprocess.Popen(args, stdout=stream, stderr=subprocess.STDOUT,
                                    start_new_session=True, cwd=ROOT)
            try:
                record["returncode"] = proc.wait(timeout=timeout)
            except subprocess.TimeoutExpired:
                os.killpg(proc.pid, signal.SIGTERM)
                try:
                    proc.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    os.killpg(proc.pid, signal.SIGKILL)
                    proc.wait()
                record["timeout"] = True
                record["returncode"] = proc.returncode
            record["wall_seconds"] = time.monotonic() - start
        save(self.root / "commands.json", self.commands)
        if record["returncode"] or record.get("timeout"):
            raise RuntimeError(f"{label} failed: {record}\n{log.read_text()[-6000:]}")
        return record


def make_inputs(m, n, k):
    rng = random.Random(20261021)
    result = []
    for kind in ["dyadic", "random_fp32", "basis"]:
        if kind == "dyadic":
            a = [((i * 7 + 3) % 19 - 9) / 8 for i in range(m * k)]
            b = [((i * 11 + 5) % 23 - 11) / 8 for i in range(k * n)]
        elif kind == "random_fp32":
            a = [f32(rng.uniform(-0.3, 0.3)) for _ in range(m * k)]
            b = [f32(rng.uniform(-0.3, 0.3)) for _ in range(k * n)]
        else:
            a = [float(i == j) for i in range(m) for j in range(k)]
            b = [((i * 5 + 1) % 17 - 8) / 16 for i in range(k * n)]
        reference = [f32(math.fsum(a[i*k+s] * b[s*n+j] for s in range(k)))
                     for i in range(m) for j in range(n)]
        torch_ref = (torch.tensor(a).reshape(m, k) @ torch.tensor(b).reshape(k, n)).flatten().tolist()
        assert all(math.isclose(x, y, rel_tol=1e-5, abs_tol=1e-6)
                   for x, y in zip(reference, torch_ref))
        result.append({"kind": kind, "A": a, "B": b,
                       "reference_fp64_rounded_fp32": reference,
                       "reference_torch_fp32": torch_ref})
    return result


def driver_source(m, n, k, inputs):
    symbol = f"_mlir_ciface_gemm_m{m}_n{n}_k{k}_t4"
    literals = lambda xs: ", ".join(float(x).hex() + "f" for x in xs)
    arrays = []
    for field in ["A", "B"]:
        length = m*k if field == "A" else k*n
        rows = ",\n".join("{" + literals(v[field]) + "}" for v in inputs)
        arrays.append(f"static const float input_{field}[3][{length}] = {{\n{rows}\n}};")
    return f'''#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "ztt_llm_case.h"
#define M {m}
#define N {n}
#define K {k}
#define GUARD 16
typedef struct {{
    float *allocated, *aligned;
    int64_t offset, sizes[2], strides[2];
}} MemRef2F32;
extern void {symbol}(MemRef2F32 *, MemRef2F32 *, MemRef2F32 *);
extern volatile uint64_t tilelang_ame_calls;
{os.linesep.join(arrays)}
static float a_storage[M*K+2*GUARD] __attribute__((aligned(64)));
static float b_storage[K*N+2*GUARD] __attribute__((aligned(64)));
static float c_storage[M*N+2*GUARD] __attribute__((aligned(64)));

static int guards_ok(const float *p, unsigned count) {{
    for (unsigned i=0;i<GUARD;++i)
        if (p[i] != 999.0f || p[GUARD+count+i] != 999.0f) return 0;
    return 1;
}}
int main(int argc, char **argv) {{
    if (argc != 2) return 90;
    FILE *report = fopen(argv[1], "w");
    if (!report) return 91;
    uint64_t acquired, side, unit;
    __asm__ volatile("li t0, 0x3c\\n\\tame.acquire %0, t0"
                     : "=r"(acquired) :: "t0", "memory");
    if (!(acquired & 1)) return 92;
    __asm__ volatile("csrr %0, amenlen\\n\\tcsrr %1, ameudsz\\n\\tcsrw amestatus, zero"
                     : "=r"(side), "=r"(unit) :: "memory");
    if (side != 4 || unit != 32) return 93;
    fprintf(report, "PROFILE %llu %llu\\n", (unsigned long long)side, (unsigned long long)unit);
    int failed = 0;
    for (unsigned t=0;t<3;++t) {{
        for (unsigned i=0;i<M*K+2*GUARD;++i) a_storage[i]=999.0f;
        for (unsigned i=0;i<K*N+2*GUARD;++i) b_storage[i]=999.0f;
        for (unsigned i=0;i<M*N+2*GUARD;++i) c_storage[i]=999.0f;
        float *a=a_storage+GUARD, *b=b_storage+GUARD, *c=c_storage+GUARD;
        memcpy(a,input_A[t],M*K*sizeof(float));
        memcpy(b,input_B[t],K*N*sizeof(float));
        for (unsigned i=0;i<M*N;++i) c[i]=123.0f;
        MemRef2F32 da={{a_storage,a,0,{{M,K}},{{K,1}}}};
        MemRef2F32 db={{b_storage,b,0,{{K,N}},{{N,1}}}};
        MemRef2F32 dc={{c_storage,c,0,{{M,N}},{{N,1}}}};
        uint64_t before=tilelang_ame_calls;
        {symbol}(&da,&db,&dc);
        uint64_t status;
        __asm__ volatile("csrr %0, amestatus" : "=r"(status) :: "memory");
        unsigned intact=guards_ok(a_storage,M*K) && guards_ok(b_storage,K*N)
                        && guards_ok(c_storage,M*N)
                        && !memcmp(a,input_A[t],M*K*sizeof(float))
                        && !memcmp(b,input_B[t],K*N*sizeof(float));
        uint64_t calls=tilelang_ame_calls-before;
        fprintf(report,"BEGIN %u %llu %llu %u\\n",t,(unsigned long long)calls,
                (unsigned long long)status,intact);
        for (unsigned i=0;i<M*N;++i) {{
            uint32_t bits; memcpy(&bits,c+i,4);
            fprintf(report,"VALUE %u %08x\\n",i,bits);
        }}
        if (status || !intact || calls != {(m+3)//4*((n+3)//4)*((k+3)//4)}) failed=1;
        fprintf(report,"END %u\\n",t);
    }}
    uint64_t final_status=ztt_llm_release();
    fprintf(report,"FINAL %llu\\n",(unsigned long long)final_status);
    if (fclose(report)) return 94;
    return failed || final_status ? 95 : 0;
}}
'''


def compile_case(name):
    m, n, k = CASES[name]
    out = ROOT / "artifacts" / name
    out.mkdir(parents=True, exist_ok=True)
    commands = Commands(out)
    func = make_gemm(m, n, k, 4)
    (out / "00_input_tir.py").write_text(func.script())
    artifact = lower(func, target="riscv")
    (out / "01_lowered_tir.py").write_text(artifact.device_mod.script())
    source = artifact.kernel_source
    assert source.count("linalg.matmul ") == 1
    (out / "02_structured.mlir").write_text(source)
    commands.run([LLVM/"bin/mlir-opt", f"--load-pass-plugin={PLUGIN}",
                  "--pass-pipeline=builtin.module(tilelang-matmul-to-ame)",
                  out/"02_structured.mlir", "-o", out/"03_ame_calls.mlir"], "rewrite")
    rewritten = (out/"03_ame_calls.mlir").read_text()
    assert "linalg.matmul" not in rewritten
    assert rewritten.count("call @tilelang_ame_macc_4x4_f32") == 1
    assert source.count("scf.for") == rewritten.count("scf.for")
    for filename, input_name, passes in [
        ("04_loops.mlir", "03_ame_calls.mlir", libgen._PRE_LOW_PRECISION_LEGALIZATION_PASSES),
        ("05_llvm_dialect.mlir", "04_loops.mlir", libgen._POST_LOW_PRECISION_LEGALIZATION_PASSES),
    ]:
        commands.run([LLVM/"bin/mlir-opt", "--pass-pipeline=builtin.module("+",".join(passes)+")",
                      out/input_name,"-o",out/filename], filename.split(".")[0])
    commands.run([LLVM/"bin/mlir-translate", "--mlir-to-llvmir",out/"05_llvm_dialect.mlir",
                  "-o",out/"06_kernel.ll"], "translate")
    assert f"define void @_mlir_ciface_gemm_m{m}_n{n}_k{k}_t4" in (out/"06_kernel.ll").read_text()
    inputs = make_inputs(m, n, k)
    save(out/"inputs-reference.json", inputs)
    (out/"driver.c").write_text(driver_source(m, n, k, inputs))
    common = AME/"example/common"
    flags = ["-target","riscv64-unknown-elf","-march=rv64gcv","-mabi=lp64d",
             "-O2","-mcmodel=medany","-ffreestanding","-fno-builtin",
             "-ffunction-sections","-fdata-sections","-fno-vectorize","-fno-slp-vectorize",
             "-ffp-contract=off","-fno-integrated-as"]
    for stem, src in [("kernel",out/"06_kernel.ll"),("driver",out/"driver.c"),
                      ("microkernel",ROOT/"ame_microkernel.c")]:
        commands.run([LLVM/"bin/clang",*flags,"-I"+str(common),"-I"+str(common/"include"),
                      "-S",src,"-o",out/(stem+".s")], "clang_"+stem)
        asm = (out/(stem+".s")).read_text()
        # The ordinary Clang ISA attribute resets MC features. Re-enable Ztt
        # immediately afterwards; +boscztt-ame-gem5 stays selected in MC.
        asm = re.sub(r"(^\s*\.attribute\s+5\s*,[^\n]*\n)",r"\1\t.option arch, +boscztt\n",asm,flags=re.M)
        (out/(stem+".ame.s")).write_text(asm)
        commands.run([MC,"--triple=riscv64-unknown-elf","--mattr="+FEATURES,
                      "-target-abi=lp64d","-filetype=obj",out/(stem+".ame.s"),
                      "-o",out/(stem+".o")], "assemble_"+stem)
    # These unchanged startup/runtime objects were compiled from the pinned
    # upstream sources and used successfully in the preceding AME smoke test.
    reused = {}
    for stem in ["crt0","runtime"]:
        src = SUPPORT/"smoke/objects"/(stem+".o")
        shutil.copy2(src,out/(stem+".o"))
        reused[stem] = {"source": str(src),"sha256":hashlib.sha256(src.read_bytes()).hexdigest()}
    save(out/"reused-runtime.json",reused)
    commands.run([os.environ["CC"],"-march=rv64gcv","-mabi=lp64d","-nostdlib","-nostartfiles",
                  "-static","-no-pie","-Wl,-T,"+str(common/"link.ld"),
                  "-Wl,--gc-sections","-Wl,--no-relax",
                  *[out/(stem+".o") for stem in ["crt0","runtime","driver","kernel","microkernel"]],
                  "-lgcc","-o",out/"gemm.elf"], "link")
    commands.run([LLVM/"bin/llvm-objdump","-d",out/"gemm.elf"],"disassembly-standard")
    commands.run([LLVM/"bin/llvm-objcopy","-O","binary","--only-section=.text",out/"gemm.elf",out/"text.bin"],"extract-text")
    (out/"text.hex").write_text(" ".join(f"0x{x:02x}" for x in (out/"text.bin").read_bytes()))
    commands.run([MC,"--triple=riscv64-unknown-elf","--mattr="+FEATURES,"--disassemble",out/"text.hex"],"disassembly-ame")
    disasm=(out/"disassembly-ame.log").read_text()
    for mnemonic in ["mls.rm","mss.rm","mmulacc.2d"]:
        assert mnemonic in disasm
    save(out/"compilation.json",{
        "case":name,"shape_MNK":[m,n,k],"tile":4,"dtype":"float32",
        "source_matmul_ops":1,"converted_matmul_ops":1,
        "scf_for_count_before":source.count("scf.for"),
        "scf_for_count_after":rewritten.count("scf.for"),
        "expected_runtime_microkernel_calls_per_input":((m+3)//4)*((n+3)//4)*((k+3)//4),
        "bridge":"MLIR pass converts matmul to external C+=A@B microkernel call",
        "entry_abi":"generated _mlir_ciface_ wrapper, three pointers to rank-2 memref descriptors",
        "complete":True})
    return out, commands, inputs


def run_case(out, commands, inputs):
    report=out/"actual.txt"
    report.unlink(missing_ok=True)
    run=commands.run(["/usr/bin/time","-f","wall_seconds=%e max_rss_kib=%M exit=%x",
        "-o",out/"time.txt",AME/"build/RISCV/gem5.opt","-d",out/"m5out",
        AME/"example/ame_config.py","--cpu=minor","--matrix-op-lat=16","--vector-op-lat=6",
        "--cmd",shlex.join([str(out/"gemm.elf"),str(report)])],"gem5",timeout=240)
    blocks=[]
    for line in report.read_text().splitlines():
        fields=line.split()
        if fields[0]=="PROFILE":
            assert fields[1:]==["4","32"],fields
        elif fields[0]=="BEGIN":
            index,calls,status,intact=map(int,fields[1:])
            assert index==len(blocks)
            blocks.append({"calls":calls,"status":status,"intact":intact,"actual":[]})
        elif fields[0]=="VALUE":
            assert int(fields[1])==len(blocks[-1]["actual"])
            blocks[-1]["actual"].append(struct.unpack("<f",struct.pack("<I",int(fields[2],16)))[0])
        elif fields[0]=="END":
            assert int(fields[1])==len(blocks)-1
        elif fields[0]=="FINAL":
            assert fields[1]=="0"
        else:
            raise AssertionError(line)
    expected_calls=json.loads((out/"compilation.json").read_text())["expected_runtime_microkernel_calls_per_input"]
    assert len(blocks)==len(inputs)==3
    results=[]
    for data, block in zip(inputs,blocks):
        actual=block["actual"]
        ref=data["reference_fp64_rounded_fp32"]
        assert len(actual)==len(ref)
        assert block["status"]==0 and block["intact"]==1 and block["calls"]==expected_calls
        assert all(math.isfinite(x) and math.isclose(x,y,rel_tol=1e-5,abs_tol=1e-6) for x,y in zip(actual,ref))
        assert all(math.isclose(x,y,rel_tol=1e-5,abs_tol=1e-6) for x,y in zip(actual,data["reference_torch_fp32"]))
        error=max(abs(x-y) for x,y in zip(actual,ref))
        if data["kind"]!="random_fp32":assert error==0
        results.append({"input":data["kind"],"element_count":len(actual),
                        "max_abs_error":error,"actual":actual,
                        "microkernel_calls":block["calls"],"ame_status":0,
                        "inputs_and_guards_preserved":True,"passed":True})
    stats={}
    for line in (out/"m5out/stats.txt").read_text().splitlines():
        fields=line.split()
        if len(fields)>=2 and (fields[0] in ["simInsts","simSeconds","hostSeconds","system.cpu.numCycles"]
                              or "Matrix" in fields[0] and "committedInstType" in fields[0]):
            stats[fields[0]]=fields[1]
    assert any(float(v)>0 for key,v in stats.items() if "Matrix" in key)
    result={"case":out.name,"passed":True,"wall_seconds":run["wall_seconds"],
            "results":results,"stats_whole_program":stats,
            "performance_scope":"whole program including startup and reports; no GEMM speedup claim"}
    save(out/"checks.json",result)
    print("PASSED",out.name,[(x["input"],x["max_abs_error"]) for x in results],flush=True)
    return result


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--case",choices=[*CASES,"all"],default="baseline")
    parser.add_argument("--run",action="store_true")
    args=parser.parse_args()
    torch.set_num_threads(1)
    assert platform.machine()=="riscv64"
    assert PLUGIN.is_file() and MC.is_file()
    results=[]
    for name in CASES if args.case=="all" else [args.case]:
        out,commands,inputs=compile_case(name)
        if args.run:results.append(run_case(out,commands,inputs))
    repos={p.name:subprocess.check_output(["git","-C",str(p),"rev-parse","HEAD"],text=True).strip()
           for p in [Path(tilelang.__file__).resolve().parent.parent,AME,STUDY/"ame-llvm-source"]}
    # Keep successful runs from separately selected cases in the summary.
    results=[json.loads(p.read_text()) for p in sorted((ROOT/"artifacts").glob("*/checks.json"))
             if p.parent.name in CASES]
    save(ROOT/"artifacts/summary.json",{"host":platform.node(),"arch":platform.machine(),
        "repositories":repos,"mode":"external-microkernel bridge","results":results})


if __name__=="__main__":
    main()
