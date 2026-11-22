"""Select from real gem5 timing runs after independently replaying their output checks."""
import argparse
import configparser
import hashlib
import importlib.util
import json
import math
from pathlib import Path
import re
import shlex


def digest(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()


def reference_checker(source):
    spec = importlib.util.spec_from_file_location("engram_reference", source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def timing_config(file):
    cfg = configparser.ConfigParser(interpolation=None)
    cfg.optionxform = str
    cfg.read_string(file.read_text())
    model = cfg["system.cpu"]["type"]
    if model != "BaseMinorCPU":
        raise ValueError(f"{model} is not the MinorCPU timing model")
    workload, semi = cfg["system.workload"], cfg["system.workload.semihosting"]
    args = shlex.split(semi["cmd_line"])
    if (len(args) != 3 or args[0] != workload["bootloader"] or
            [Path(s).name for s in args] != ["kernel.elf", "guest.txt", "actual.bin"]):
        raise ValueError("unexpected simulation command")
    # Only the executable and two per-run output paths differ between trials.
    del workload["bootloader"]
    del semi["cmd_line"]
    normalized = {section: dict(cfg[section]) for section in cfg.sections()}
    return hashlib.sha256(json.dumps(normalized, sort_keys=True).encode()).hexdigest()


def evaluate(run, oracle, exact):
    case = run.parent
    fixture = json.loads((case / "fixture.json").read_text())
    config = timing_config(run / "m5/config.ini")
    timer = (run / "time.txt").read_text().strip().split()
    if timer[-2:] != ["exit", "0"]:
        raise ValueError("simulation did not finish successfully")
    guest = dict(line.split() for line in (run / "guest.txt").read_text().splitlines())
    cycles = int(guest["cycles"])
    elements = {"weight":1024, "forward":fixture["n"]*4*512*4,
                "backward":fixture["n"]*4*1024}[fixture["kind"]]
    lanes = 16 if fixture["variant"] == "hand" else 8
    if guest["status"] != "0" or guest["guards"] != "1" or cycles <= 0 or int(guest["products"]) != elements//lanes:
        raise ValueError("invalid guest status, memory guard, product count or timer")
    stats = (run / "m5/stats.txt").read_text()
    if not any(int(n) > 0 for n in re.findall(r"^system\.cpu\.commitStats0\.committedInstType::Matrix\s+(\d+)",stats,re.M)):
        raise ValueError("no committed matrix instructions")
    hashes = {name:sha for sha,name in (line.split(maxsplit=1) for line in
              (case / "hashes.txt").read_text().splitlines())}
    if any(hashes.get(name) != digest(case / name) for name in ("kernel.elf", "kernel.ll")):
        raise ValueError("ELF or kernel IR differs from the build manifest")
    raw = (run / "actual.bin").read_bytes()
    pos, outside, different = 0, 0, 0
    for field in fixture["outputs"]:
        name, dtype = field["name"], field["dtype"]
        size = {"float32":4, "bfloat16":2}[dtype]
        end = pos + math.prod(field["shape"])*size
        result, pos = raw[pos:end], end
        ref = (case / (name+".torch")).read_bytes()
        cpu = (case / (name+".cpu")).read_bytes()
        if len(result) != math.prod(field["shape"])*size or len(result)!=len(ref) or len(result)!=len(cpu):
            raise ValueError(f"truncated output or oracle for {name}")
        values = oracle.values(result, dtype)
        outside += oracle.errors(values, oracle.values(ref,dtype),field["atol"],field["rtol"])
        different += sum(result[i:i+size] != cpu[i:i+size] for i in range(0,len(result),size))
        if name == "dw_by_block":
            count = math.prod(field["shape"][1:])
            if field["shape"][0] != 2:
                raise ValueError("unexpected partial-gradient layout")
            summed = [oracle.rounded(a+b) for a,b in zip(values[:count], values[count:])]
            target = oracle.values((case/"dw_sum.torch").read_bytes(),"float32")
            if len(target)!=count:
                raise ValueError("wrong total-gradient reference size")
            outside += oracle.errors(summed,target,field["atol"],field["rtol"])
    if pos!=len(raw):
        raise ValueError("trailing output bytes")
    timed_driver = (case/"driver.c").read_text()
    # The call ABI is the same. Normalize only the separately named kernel entry.
    symbols = {"weight":("engram_fused_weight_kernel","fused_weight"),
               "forward":("engram_gate_fwd_kernel","gate_forward"),
               "backward":("engram_gate_bwd_kernel","gate_backward")}
    for name in symbols[fixture["kind"]]:
        timed_driver = re.sub(r"\b"+name+r"(?=\()", "measured_kernel", timed_driver)
    files = [f for pattern in ("buf*.bin","*.torch","*.cpu") for f in case.glob(pattern)]
    input_count = {"weight":2, "forward":4, "backward":9}[fixture["kind"]]
    if {f.name for f in case.glob("buf*.bin")} != {f"buf{i}.bin" for i in range(input_count)}:
        raise ValueError("missing or unexpected workload inputs")
    recorded = run / "build-inputs.sha256"
    if recorded.exists():
        entries = {name:sha for sha,name in (line.split(maxsplit=1) for line in recorded.read_text().splitlines())}
        bound = files + [case/name for name in ("kernel.elf", "kernel.ll", "fixture.json")]
        if any(entries.get(f.name) != digest(f) for f in bound):
            raise ValueError("simulation inputs differ from the launch manifest")
    signature = {"operator": fixture["kind"], "n":fixture["n"], "outputs":fixture["outputs"],
                 "files":{f.name:digest(f) for f in files}, "config":config,
                 "simulator":(case/"gem5-commit.txt").read_text().strip(),
                 "driver":hashlib.sha256(timed_driver.encode()).hexdigest()}
    return {"cycles": cycles, "outside_tolerance": outside, "different_from_cpu":different,
            "correct":outside==0 and (not exact or different==0),
            "elf_sha256":hashes["kernel.elf"], "comparison":signature}


def select(baseline, candidates, oracle, exact=False):
    base = evaluate(baseline, oracle, exact)
    if not base["correct"]:
        raise ValueError("baseline failed the requested numerical checks")
    signature = base.pop("comparison")
    results = {str(baseline):base}
    best = str(baseline)
    for path in candidates:
        try:
            trial = evaluate(path,oracle,exact)
            other = trial.pop("comparison")
            mismatched = [k for k in signature if signature[k]!=other[k]]
            if mismatched:
                trial["excluded"] = "different "+", ".join(mismatched)
            elif not trial["correct"]:
                trial["excluded"] = "numerical check failed"
            elif trial["cycles"] < results[best]["cycles"]:
                best = str(path)
            results[str(path)] = trial
        except (OSError,ValueError,KeyError,configparser.Error) as e:
            results[str(path)] = {"excluded": str(e)}
    return {"baseline":str(baseline), "winner":best, "cycles_saved":base["cycles"]-results[best]["cycles"],
            "exact_cpu_bits_required":exact,"comparison":signature,"trials":results}


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("baseline",type=Path,help="directory containing guest.txt and actual.bin")
    p.add_argument("candidates",nargs="+",type=Path)
    p.add_argument("--oracle",type=Path,default=Path(__file__).resolve().parents[2]/"outputs/Engram-Ztt/src/offline_check.py")
    p.add_argument("--exact",action="store_true",help="require bitwise agreement with the CPU baseline as well")
    args=p.parse_args()
    print(json.dumps(select(args.baseline,args.candidates,reference_checker(args.oracle),args.exact),indent=2))
