"""Audit the pinned SG2044 executions and compare the generated gate implementations."""
import argparse
import configparser
import difflib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

from select_fastest import digest, reference_checker, select

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
ARCHIVE = ROOT / "outputs/Engram-Ztt"
EVIDENCE = ARCHIVE / "evidence"
COMPILERS = ROOT / "outputs/Engram-1900"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def run(*args):
    return subprocess.run(args, check=True, text=True, capture_output=True).stdout


def source_to_kernel(kind, work):
    case = EVIDENCE / (kind+"-auto")
    trace = ARCHIVE/"trace"/kind
    ir = ARCHIVE/"ir"
    actual = work/(kind+".ll")
    paths = {name:trace/name for name in ("input_tir.py","tilelang.mlir","canonical.mlir")}
    paths.update({f"auto.{ext}":ir/f"{kind}-auto.{ext}" for ext in ("ll","mlir")})
    manifest = json.loads((trace/"regenerated-hashes.json").read_text())
    for name,file in paths.items():
        require(manifest[name]["matches_archive"] and digest(file)==manifest[name]["sha256"],
                f"changed frontend checkpoint {kind}/{name}")
    require("bosc_ame.mfmul.f.mm" in paths["auto.mlir"].read_text(),"missing matrix selection")
    run(sys.executable,ARCHIVE/"src/lower_ztt.py",paths["auto.ll"],actual)
    build_hashes = (case/"hashes.txt").read_text().splitlines()
    for line,file in zip(build_hashes,[paths["auto.ll"],actual,case/"kernel.elf"]):
        require(line.split()[0]==digest(file), f"build hash mismatch {file}")
    require(len(build_hashes)==3 and actual.read_bytes()==(case/"kernel.ll").read_bytes(),"kernel IR mismatch")
    elf = (case/"kernel.elf").read_bytes()
    require(elf[:6]==b"\x7fELF\x02\x01" and int.from_bytes(elf[18:20],"little")==243,"not RISC-V ELF64")
    require("mmul.ew" in (case/"ztt_mul.linked.s").read_text(),"missing linked Ztt instruction")
    guest = dict(s.split() for s in (case/"run/guest.txt").read_text().splitlines())
    cfg=configparser.ConfigParser(interpolation=None)
    cfg.read(case/"run/m5/config.ini")
    counts = [int(x) for x in re.findall(r"^system\.cpu\.commitStats0\.committedInstType::Matrix\s+(\d+)",
                                         (case/"run/m5/stats.txt").read_text(),re.M)]
    matrix_ops = {"weight":128,"forward":2048,"backward":1024}
    require(guest["status"]=="0" and guest["guards"]=="1" and int(guest["products"])==matrix_ops[kind]
            and any(counts),f"guest execution failed for {kind}")
    return {"tilelang_mlir_sha256":manifest["tilelang.mlir"]["sha256"],"elf_sha256":digest(case/"kernel.elf"),
            "isa_instruction":"mmul.ew","logical_tile_products":int(guest["products"]),
            "cpu_model":cfg["system.cpu"]["type"],"output_bytes":(case/"run/actual.bin").stat().st_size}


def check_variants(work):
    base = work / "forward.ll"
    fused = work / "fused.ll"
    fused.write_bytes(base.read_bytes())
    run(sys.executable, ARCHIVE/"src/forward_chain.py", fused)
    require(fused.read_bytes()==(EVIDENCE/"forward-fused/kernel.ll").read_bytes(),"different fused code")

    source = ARCHIVE/"ir/forward-auto.mlir"
    once = work / "copy-once.mlir"
    run(sys.executable,ARCHIVE/"src/copy_once.py",source,once)
    # Reconstruct Buddy's recorded pre-retargeting output from the exact two
    # changed predicates and check its independent SG build hash. This is a
    # provenance check. The live entry uses Buddy for this compilation.
    target = (EVIDENCE/"forward-copy-once/kernel.ll").read_text()
    delta = list(difflib.ndiff(base.read_text().splitlines(),target.splitlines()))
    old, new = [[v[2:] for v in delta if v.startswith(s)] for s in ("- ", "+ ")]
    require(len(old)==len(new)==2 and all(re.fullmatch(r"  %\d+ = icmp slt i64 %\d+, 32",v)
            and v[:-2]+"1"==n for v,n in zip(old,new)),"unexpected optimized LLVM IR changes")
    intermediate = (ARCHIVE/"ir/forward-auto.ll").read_text()
    for lhs,rhs in zip(old,new):
        require(intermediate.count(lhs+"\n")==1,"ambiguous loop in input LLVM module")
        intermediate = intermediate.replace(lhs+"\n",rhs+"\n")
    file = work/"once.ll"
    file.write_text(intermediate)
    manifest = (EVIDENCE/"forward-copy-once/hashes.txt").read_text().splitlines()
    require(digest(file)==manifest[0].split()[0],"different optimized Buddy output")
    lowered = work/"once-target.ll"
    run(sys.executable,ARCHIVE/"src/lower_ztt.py",file,lowered)
    require(lowered.read_text()==target,"retargeted optimized kernel differs")
    return {"copy_once_mlir_sha256":digest(once), "fused_target_ir_sha256":digest(fused),
            "copy_once_target_ir_sha256":digest(lowered),"changed_loop_bounds":len(old)}


def regression(witness):
    boundary = ROOT/"outputs/engram-ir-trace-2026-11-06/counterexample"
    old = COMPILERS/"results/original"
    new = COMPILERS/"results/patched"
    require((old/"h4-d512-sm1.mlir").read_bytes()==(boundary/"02_structured.mlir").read_bytes(),
            "old MLIR does not match the failure trace")
    require((new/"h4-d512-sm1.mlir").read_bytes()==(ARCHIVE/"trace/forward/tilelang.mlir").read_bytes(),
            "fixed MLIR does not match the compiled AME input")
    captured = json.loads((boundary/"counterexample_results.json").read_text())
    results = [json.loads((directory/"checks.json").read_text()) for directory in (old,new)]
    require(results[0]["library_sha256"]!=results[1]["library_sha256"],"identical compiler binaries")
    metrics = [r["shapes"]["h4-d512-sm1"]["2-identity"]["output"] for r in results]
    require(metrics[0]["outside_tolerance"]==captured[1]["outputs"]["output"]["unequal_elements_exact"]==992
            and metrics[1]["outside_tolerance"]==0,"SG JIT regression evidence inconsistent")
    suites = [ET.parse(path).find(".//testsuite") for path in
              (old/"regression.xml",new/"regression.xml",new/"upstream.xml")]
    require([(s.get("tests"),s.get("errors"),s.get("failures")) for s in suites]==[
            ("1","0","1"),("1","0","0"),("22","0","0")],"unexpected pytest results")
    agent = boundary.parent / "agent_gate_forward.txt"
    diagnostic = captured[1]["outputs"]
    dot = diagnostic["dot"]["first_unequal"]
    require("4*248=992" in agent.read_text() and "32+31*16=528" in agent.read_text()
            and (dot["actual"],dot["expected"])==(528,1024),"agent prediction and SG recording disagree")
    matrix = {}
    for model in results:
        shapes = model["shapes"]
        matrix[model["variant"]] = {
            "total_cases":sum(len(c) for c in shapes.values()),
            "failed_cases":sum(any(m["outside_tolerance"] for m in checks.values())
                               for cases in shapes.values() for checks in cases.values())}
    require(matrix["patched"]=={"total_cases":32,"failed_cases":0},"patched shape regression")
    cases = {}
    for key, artifact in zip(("original","patched"),(old,new)):
        sample = witness["variants"][key]
        require(digest(artifact/"h4-d512.canonical.mlir")==sample["source_sha256"],"wrong host replay input")
        sizes = sample["sizes"]
        require(all(s["unchanged_by_probe"] for s in sizes.values()),"probe altered output")
        require([sizes[str(n)]["outputs"]["y"]["mismatches"] for n in (1,2,3)] ==
                ([0,992,1984] if key=="original" else [0,0,0]),"host/SG mismatch")
        cases[key] = {"gate_regression_failures":int(suites[0 if key=="original" else 1].get("failures")),
                      "events_at_first_failure":sizes["2"]["events"][:5],
                      "mismatches_y_by_length":{n:r["outputs"]["y"]["mismatches"] for n,r in sizes.items()}}
    return {"input":"K=W=1, V=0, X[p]=p+1", "coordinate":witness["coordinate"],
            "host_replay":witness["host"], "sg_existing_tests_passed":22,"compiler_cases":cases,
            "sg_shape_and_input_regression":matrix,
            "agent_evidence":{"trace_review":str(agent.relative_to(ROOT)),
                              "backend_patch":str((COMPILERS/"backend.patch").relative_to(ROOT)),
                              "dot_at_second_position_before_fix":dot["actual"],"expected_dot":dot["expected"]}}


def verify_sources(work):
    sources = ROOT/"outputs/engram-ir-trace-2026-11-06/results"
    snapshot = json.loads((sources/"environment.json").read_text())
    kernel_sources = {}
    for name,sha in snapshot["source_sha256"].items():
        if name.startswith("3rdparty/TileKernels/"):
            file = sources/"sources"/Path(name).name
            require(digest(file)==sha,"changed operator source "+name)
            kernel_sources[file.name]=sha
    require(len(kernel_sources)==2,"missing operator sources")
    src = Path("src/target/codegen_riscv.cc")
    original = ROOT/"work/tlr-1121"/src
    copy = work/src
    copy.parent.mkdir(parents=True)
    shutil.copyfile(original,copy)
    patch = COMPILERS/"backend.patch"
    require(patch.read_bytes()==(ARCHIVE/"trace/backend.patch").read_bytes(),"different backend patch")
    subprocess.run(["patch","-p1","-i",str(patch)],cwd=work,check=True,capture_output=True)
    require(digest(original)!=digest(copy),"backend patch did not alter the compiler")
    return {"tilekernels_commit":snapshot["tilekernels_commit"],"operators":kernel_sources,
            "backend_cpp_before":digest(original),"backend_cpp_after":digest(copy),"patch":digest(patch)}


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--watch",action="store_true",help="compile and execute the host MLIR watchpoints afresh")
    parser.add_argument("--mlir-opt",default="mlir-opt")
    parser.add_argument("--mlir-translate",default="mlir-translate")
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    oracle=reference_checker(ARCHIVE/"src/offline_check.py")
    with tempfile.TemporaryDirectory() as temp:
        work=Path(temp)
        run(sys.executable,ARCHIVE/"src/offline_check.py")
        sources=verify_sources(work)
        proof={k:source_to_kernel(k,work) for k in ("weight","forward","backward")}
        variants=check_variants(work)
        watcher=HERE/"results/watch-gate.json"
        if args.watch:
            watcher=work/"watch.json"
            run(sys.executable,HERE/"watch_gate_ir.py","--mlir-opt",args.mlir_opt,"--mlir-translate",args.mlir_translate,
                "--output",watcher)
        fix=regression(json.loads(watcher.read_text()))
    baseline=EVIDENCE/"forward-auto/run"
    ranking=select(baseline,[EVIDENCE/"forward-fused/run",EVIDENCE/"forward-copy-once/run"],oracle,exact=True)
    require(not any("excluded" in x for x in ranking["trials"].values()),"invalid generated candidate")
    # Keep paths in the result portable between checkouts.
    fmt=lambda p:Path(p).parent.name
    scores={fmt(k):v["cycles"] for k,v in ranking["trials"].items()}
    negative=EVIDENCE/"weight-wrong-add/run"
    rejected=select(EVIDENCE/"weight-auto/run",[negative],oracle,exact=True)["trials"][str(negative)]
    require(rejected.get("excluded")=="numerical check failed" and rejected["outside_tolerance"]==1024,
            "negative control did not fail numerically")
    report={"target_execution":"archived SG2044 gem5","sources":sources,"rechecked_paths":proof,"gate_regression":fix,
            "generated_candidates":variants, "selection":{"correctness":"PyTorch tolerances and bitwise CPU equality",
            "cpu_model":"MinorCPU","n":2,"cycles":scores,"winner":fmt(ranking["winner"]),
            "cycles_saved":ranking["cycles_saved"],"input_and_config":ranking["comparison"]},
            "weight_wrong_add_excluded_elements":rejected["outside_tolerance"]}
    if args.output:
        args.output.write_text(json.dumps(report,indent=2)+"\n")
    print("融合权重、门控前向、门控反向的 SG2044 gem5 原始输出均通过复核。")
    print("门控序列长度为 2 时，修复前有 992 / 4096 个输出元素错误，修复后为 0。")
    for label,cycles in scores.items():
        print(f"  {label:22} {cycles:>12,} cycles")
    winner=fmt(ranking["winner"])
    print(f"相同输入和 MinorCPU 配置下选中 {winner}，比基线少 {ranking['cycles_saved']:,} 个周期。")
