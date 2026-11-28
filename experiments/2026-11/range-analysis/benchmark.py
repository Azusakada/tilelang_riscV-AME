"""Build and run six original non-Engram test programs with paired pipelines."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import re
import sys
from study import COVERAGE, WORK, RESULTS, CORPUS, SDK, LLVM, ENV, MODES, HERE, apply, read, save
sys.path.insert(0, str(COVERAGE/"ame"))
from build_guests import compiler_tools
from run_guests import digest, simulate, verify

def main(out):
    out = out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    archive = RESULTS/"guests-source"
    fixture = RESULTS/"audit-fixed-argv/fixtures"
    cases = read(RESULTS/"audit-fixed-argv/guests/build.json")
    gem5 = next(WORK.glob("AME_gem5-*/example/ame_config.py")).parents[1]
    config = gem5/"example/ame_config.py"
    exe = gem5/"build/RISCV/gem5.fast"
    opts = ["--cpu=minor","--matrix-op-lat=16","--vector-op-lat=6"]
    plugin = WORK/"host-codegen/select-ame-2.dylib"
    run, make_obj, _, _ = compiler_tools(LLVM/"bin",gem5/"example/common",ENV)
    selection = ",select-tilelang-ame,func.func(convert-linalg-to-loops),canonicalize,cse,select-tilelang-ame"
    lower = "convert-scf-to-cf,expand-strided-metadata,lower-affine,finalize-memref-to-llvm,arith-expand,convert-math-to-libm,convert-math-to-llvm,convert-arith-to-llvm,convert-func-to-llvm,convert-cf-to-llvm,reconcile-unrealized-casts"
    def build(task):
        key, mode = task
        d = out/key/mode
        d.mkdir(parents=True)
        ir = CORPUS/key/"structured.mlir"
        stage = apply(ir, "func.func(llvm-request-c-wrappers),"+MODES[mode]+selection, "--load-pass-plugin="+str(plugin))
        (d/"selected.mlir").write_text(stage)
        refs = sorted(set(re.findall(r"\bcall @(tl_ame_\w+)",stage)))
        if refs != sorted(cases[key]["helpers"]): raise ValueError((key,mode,refs))
        (d/"llvm.mlir").write_text(apply(d/"selected.mlir",lower))
        run(SDK/"mlir-translate","--mlir-to-llvmir",d/"llvm.mlir","-o",d/"kernel.ll")
        irfile = d/"kernel.ll"
        irfile.write_text(irfile.read_text().replace("@main(", "@tilelang_kernel("))
        make_obj(irfile, d/"kernel.o")
        caller = archive/key/"reuse"
        run(WORK/"lld-host/bin/ld.lld","--gc-sections","-T",gem5/"example/common/link.ld",archive/"crt.o",
            archive/"semihost.o",archive/"rsqrt.o",caller/"driver.o",caller/"inputs.o",d/"kernel.o",archive/"tiles.o",archive/"ame1.o","-o",d/"kernel.elf")
        return key, mode, d
    def measure(task):
        key,mode,d,i = task
        dest = d/str(i)
        dest.mkdir()
        simulate(exe,config,opts,d/"kernel.elf",dest,timeout=180)
        return key,mode,verify(dest,fixture,cases[key],key,"reuse")
    with ThreadPoolExecutor(4) as pool:
        builds=list(pool.map(build, [(k,m) for k in cases for m in MODES]))
        records = {k:{m:[] for m in MODES} for k in cases}
        for key,mode,record in pool.map(measure,[(*b,i) for i in range(2) for b in builds]):
            records[key][mode].append(record)
    stats={}
    for key,pair in records.items():
        for runs in pair.values():
            if runs[0]!=runs[1]: raise ValueError("unstable repeated run: "+key)
        cycles = {m:[s["cycles"] for s in runs[0]["seeds"]] for m,runs in pair.items()}
        tiles = {m:[s["tiles"] for s in runs[0]["seeds"]] for m,runs in pair.items()}
        if tiles["baseline"] != tiles["range"]: raise ValueError("different AME tile counts")
        stats[key] = {"test":cases[key]["test"],"cycles":cycles,
                      "cycles_saved_percent":round(100*(1-sum(cycles["range"])/sum(cycles["baseline"])),2),
                      "elf_sha256":{m:digest(out/key/m/"kernel.elf") for m in pair}}
    save(HERE/"bench.json", {"summary":stats,"runs":records,"simulator_sha256":digest(exe),
                             "config_sha256":digest(config),"options":opts,"selector_sha256":digest(plugin)})
    for row in stats.values(): print(row["test"],row["cycles_saved_percent"])
if __name__ == "__main__":
    main(Path(sys.argv[1]))
