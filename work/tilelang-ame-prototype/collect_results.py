"""Collect already executed results; preserve evidence and all version IDs."""
import hashlib
import json
from pathlib import Path
import platform
import subprocess

root=Path(__file__).resolve().parent
results=[]
for name in ["baseline","tails"]:
    out=root/"artifacts"/name
    checks=json.loads((out/"checks.json").read_text())
    assert checks["passed"] and len(checks["results"])==3
    compilation=json.loads((out/"compilation.json").read_text())
    assert compilation["scf_for_count_before"]==compilation["scf_for_count_after"]
    results.append({"case":name,"compilation":compilation,"checks":checks,
                    "time_report":(out/"time.txt").read_text().strip(),
                    "elf_sha256":hashlib.sha256((out/"gemm.elf").read_bytes()).hexdigest()})
pass_checks=json.loads((root/"artifacts/pass-checks/checks.json").read_text())
assert len(pass_checks)==5
repos={}
for path in [Path('/home/chensiyuan/tilelang-riscv-latest'),root.parent/'ame-gem5',root.parent/'ame-llvm-source']:
    repos[path.name]={
        "commit":subprocess.check_output(['git','-C',str(path),'rev-parse','HEAD'],text=True).strip(),
        "tracked_diff":subprocess.check_output(['git','-C',str(path),'diff','--stat'],text=True).strip(),
    }
    assert not repos[path.name]['tracked_diff']
summary={"host":platform.node(),"arch":platform.machine(),"repositories":repos,
    "mode":"real MLIR pass -> external 4x4 FP32 AME microkernel bridge",
    "native_ame_intrinsic_lowering":False,"performance_optimized":False,
    "pass_checks":pass_checks,"results":results,
    "numerical_cases":sum(len(x['checks']['results']) for x in results),
    "checked_output_elements":sum(y['element_count'] for x in results for y in x['checks']['results']),
    "source_hashes":{name:hashlib.sha256((root/name).read_bytes()).hexdigest() for name in
                     ['LowerMatmulToAME.cpp','compile_to_ame.py','ame_microkernel.c','gemm.py','build/LowerMatmulToAME.so']}}
(root/'artifacts/summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n')
print(json.dumps({k:summary[k] for k in ['mode','numerical_cases','checked_output_elements','pass_checks']},indent=2))
for x in results:
    print(x['case'],x['time_report'],x['checks']['stats_whole_program'])
