"""Package one completed run per reported binary, including both independent references."""
from pathlib import Path
import hashlib
import json
import shutil
import sys
from linked_disasm import disassemble

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

# 'measured' has the same lowering as 'auto' and samples rdcycle around the kernel.
CASES={"weight-auto":"weight-1-measured","weight-hand":"weight-1-hand",
       "weight-wrong-add":"weight-1-wrong-add","forward-auto":"forward-2-auto",
       "forward-hand":"forward-2-hand","forward-fused":"forward-2-fused","forward-copy-once":"forward-2-copy-once",
       "backward-serial-copies":"backward-2-serial-copies","backward-copy-once":"backward-2-copy-once","backward-auto":"backward-2-measured","backward-hand":"backward-2-hand"}

def collect(root):
    root=root.resolve()
    data={}
    for label,tag in CASES.items():
        case=root/"results"/tag
        def same_build(check):
            manifest=check.parent/"build-inputs.sha256"
            if manifest.is_file():
                return all(digest(case/file)==sha for sha,file in
                           [l.split(maxsplit=1) for l in manifest.read_text().splitlines()])
            return (check.parent/"gem5.log").stat().st_mtime >= (case/"kernel.elf").stat().st_mtime
        successful=sorted((p for p in case.glob("run-*/checks.json") if same_build(p)),key=lambda p:p.stat().st_mtime)
        model="RiscvMinorCPU"
        if not successful and label=="backward-auto":
            for f in sorted(case.glob("functional-*/functional.json"),key=lambda p:p.stat().st_mtime,reverse=True):
                if json.loads(f.read_text())["elf_sha256"]!=digest(case/"kernel.elf"):continue
                from verify import main as verify_outputs
                verify_outputs(case,f.parent)
                successful=[f.parent/"checks.json"]
                model="RiscvAtomicSimpleCPU"
                break
        if not successful and label=="backward-copy-once":
            # A separate timing diagnostic. Its full numeric output is optional.
            continue
        if not successful:
            raise ValueError("No complete simulation: "+tag)
        run=successful[-1].parent
        d=json.loads((run/"checks.json").read_text())
        d["simulation_cpu"]=model
        assert d["expected_negative_control"] == (label=="weight-wrong-add")
        assert d["reference_passed"] != d["expected_negative_control"]
        target=root/"evidence"/label
        (target/"run/m5").mkdir(parents=True,exist_ok=True)
        for name in ["kernel.elf","kernel.ll","fixture.json","driver.c","tile-disassembly.txt","hashes.txt","gem5-commit.txt"]:
            shutil.copy2(case/name,target/name)
        if label=="forward-fused":
            shutil.copy2(case/"chain-disassembly.txt",target/"chain-disassembly.txt")
        for name in ["checks.json","actual.bin","guest.txt","gem5.log","time.txt","m5/stats.txt","m5/config.ini"]:
            if name=="time.txt" and not (run/name).is_file():continue
            shutil.copy2(run/name,target/"run"/name)
        if (run/"build-inputs.sha256").is_file():
            shutil.copy2(run/"build-inputs.sha256",target/"run/build-inputs.sha256")
        if model=="RiscvAtomicSimpleCPU":
            for name in ("functional.json","atomic_config.py"):
                shutil.copy2(run/name,target/"run"/name)
        for pattern in ("*.cpu","*.torch","buf*.bin"):
            for p in case.glob(pattern): shutil.copy2(p,target/p.name)
        if label.endswith(("-copy-once","-serial-copies")):
            for name in ("once.mlir","once.diff","once.ll"):
                shutil.copy2(case/name,target/name)
        mc=Path.home()/"tilelang-riscv-study/ame-work/llvm-mc-build/bin/llvm-mc"
        for symbol in (["ztt_mul","ztt_mul3"] if label=="forward-fused" else ["ztt_mul"]):
            asm=disassemble(case/"kernel.elf",symbol,mc)
            op="madd.ew" if label=="weight-wrong-add" else "mmul.ew"
            assert asm.count(op)==(2 if symbol=="ztt_mul3" else 1) and "mss.rm" in asm and "mls.rm" in asm
            (target/(symbol+".linked.s")).write_text(asm)
        sums=[line.split(maxsplit=1)[0] for line in (case/"hashes.txt").read_text().splitlines()]
        kind,variant=label.split("-",1)
        first=target/"once.ll" if label.endswith(("-copy-once","-serial-copies")) else root/"ir"/(kind+("-hand.ll" if variant=="hand" else "-auto.ll"))
        assert sums==[digest(first),
                      digest(target/"kernel.ll"),digest(target/"kernel.elf")]
        data[label]=d
    a=root/"evidence/forward-auto"; b=root/"evidence/forward-fused"
    for p in [*a.glob("buf*.bin"),*a.glob("*.cpu"),*a.glob("*.torch"),a/"run/actual.bin"]:
        assert digest(p)==digest(b/p.relative_to(a)),p.name
    c=root/"evidence/forward-copy-once"
    for p in [*a.glob("buf*.bin"),*a.glob("*.torch"),a/"run/actual.bin"]:
        assert digest(p)==digest(c/p.relative_to(a))
    for f in ("run/actual.bin",):
        assert len({digest(root/("evidence/backward-"+v)/f) for v in [v for v in ("auto","copy-once","serial-copies") if "backward-"+v in data]})==1
    original=data["forward-auto"]; opt=data["forward-fused"]
    key="system.cpu.commitStats0.committedInstType::Matrix"
    assert original["guest"]["products"]==opt["guest"]["products"]
    assert original["stats"][key]-opt["stats"][key]==1024
    for kind in ("weight","forward","backward"):
        a=root/("evidence/"+kind+"-auto"); b=root/("evidence/"+kind+"-hand")
        for p in a.glob("buf*.bin"): assert digest(p)==digest(b/p.name)
        trace=root/"fresh-trace"/kind/"checks.json"
        assert all(r["matches_archive"] for r in json.loads(trace.read_text()).values())
        shutil.copy2(trace,root/"trace"/kind/"regenerated-hashes.json")
    # Retain timed-out MinorCPU logs separately. No partial counter is used as a final kernel time.
    for tag in ("backward-2-auto","backward-2-measured","backward-2-copy-once"):
        for timer in sorted((root/"results"/tag).glob("run-*/time.txt")):
            if "exit 124" not in timer.read_text():continue
            folder=root/"timing-limits"/(tag+"-"+timer.parent.name)
            folder.mkdir(parents=True,exist_ok=True)
            for name in ("time.txt","gem5.log","m5/stats.txt"):
                if (timer.parent/name).exists():shutil.copy2(timer.parent/name,folder/Path(name).name)
    (root/"summary.json").write_text(json.dumps(data,indent=2)+"\n")

if __name__=="__main__":
    collect(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parents[1])
