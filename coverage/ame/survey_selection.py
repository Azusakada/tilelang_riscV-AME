"""Run the actual selector on every structured module and map hits back to upstream cases."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess

PIPELINE = "builtin.module(canonicalize,cse,select-tilelang-ame,func.func(convert-linalg-to-loops),canonicalize,cse,select-tilelang-ame)"

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for n in ("survey","mlir-opt","plugin","out"):
        p.add_argument("--"+n,required=True,type=Path)
    p.add_argument("--dylib-dirs")
    p.add_argument("--jobs",default=2,type=int)
    args=p.parse_args()
    summary=json.loads((args.survey/"summary.json").read_text())
    env=dict(os.environ)
    if args.dylib_dirs: env["DYLD_LIBRARY_PATH"]=args.dylib_dirs
    def process(key):
        src=args.survey/key/"structured.mlir"
        if not src.exists(): return key,{"status":"no_structured_mlir"}
        result=subprocess.run([args.mlir_opt,"--load-pass-plugin="+str(args.plugin.resolve()),
                               "--pass-pipeline="+PIPELINE,src],capture_output=True,text=True,env=env,timeout=120)
        if result.returncode: return key,{"status":"failed","error":result.stderr[-1000:]}
        hits=dict(Counter(re.findall(r"\bcall @(tl_ame_\w+)",result.stdout)))
        return key,{"status":"selected" if hits else "no_supported_pattern","static_calls":hits}
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows=dict(pool.map(process,summary["results"]))
    counts=dict(Counter(r["status"] for r in rows.values()))
    matching={node:key for node,key in summary["cases"].items() if rows[key]["status"]=="selected"}
    record={"counts_by_unique_tir":counts,"matched_cases":matching,"results":rows,
            "selector_source_sha256":hashlib.sha256(Path(__file__).with_name("SelectAME.cpp").read_bytes()).hexdigest()}
    with args.out.open("x") as stream: json.dump(record,stream,indent=2);stream.write("\n")
    print(counts,len(matching),"upstream cases with one or more selected regions")
if __name__=="__main__":
    main()
