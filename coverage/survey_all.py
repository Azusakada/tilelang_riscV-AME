"""Survey both pinned operator suites in isolated workers, retaining partial runs."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo",required=True,type=Path)
    parser.add_argument("--out",required=True,type=Path)
    parser.add_argument("--frontend-ops",type=Path)
    parser.add_argument("--backend-survey",type=Path)
    parser.add_argument("--host-plugin",type=Path)
    parser.add_argument("--llc",type=Path)
    parser.add_argument("--jobs",default=2,type=int,choices=range(1,5))
    parser.add_argument("--quant-source-arch", choices=("sm_90","sm_100"))
    parser.add_argument("--pinned-pointer-proxy", action="store_true")
    args=parser.parse_args()
    if args.backend_survey and (not args.host_plugin or not args.llc):
        parser.error("the host execution survey needs --host-plugin and --llc")
    repo=args.repo.resolve()
    out=args.out.resolve()
    out.mkdir(parents=True,exist_ok=False)
    test_root=repo/"testing/python/riscv"
    trace=Path(__file__).with_name("trace_frontend.py")
    batches=[]
    for library in ("TileOps","TileKernels"):
        files=sorted(str(p.relative_to(test_root)) for p in (test_root/library).glob("test_*.py"))
        if not files:
            raise ValueError("no tests in "+library)
        batches.extend((f"{library}-{i//7:02}",files[i:i+7]) for i in range(0,len(files),7))

    def run(batch):
        name,files=batch
        directory=out/name
        with (out/(name+".log")).open("w") as log:
            opts=["--frontend-ops",args.frontend_ops.resolve()] if args.frontend_ops else []
            if args.quant_source_arch:
                opts.extend(["--quant-source-arch",args.quant_source_arch])
            if args.pinned_pointer_proxy:
                opts.append("--pinned-pointer-proxy")
            if args.backend_survey:
                opts.extend(["--backend-survey",args.backend_survey.resolve(),"--host-plugin",args.host_plugin.resolve(),"--llc",args.llc.resolve()])
            p=subprocess.run([sys.executable,trace,"--repo",repo,"--out",directory,*opts,*files],
                             stdout=log,stderr=subprocess.STDOUT)
        collected=directory/"collection.json"
        collected=json.loads(collected.read_text()) if collected.exists() else []
        events=directory/"case-events.jsonl"
        rows={r["nodeid"]:r for s in (events.read_text().splitlines() if events.exists() else [])
              for r in [json.loads(s)]}
        missing=[node for node in collected if node not in rows]
        print(name,"captured",sum("tir_sha256" in r for r in rows.values()),"/",len(collected),
              "unobserved",len(missing),"exit",p.returncode,flush=True)
        return dict(name=name,files=files,exit=p.returncode,missing=missing,collected=collected,rows=rows)

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        batches=list(pool.map(run,batches))
    # Retry any cases interrupted by native crashes independently so adjacent
    # tests retain their own evidence and each crash is attributed to one case.
    retries=[(f"retry-{i:02}-{j:03}",[node]) for i,b in enumerate(batches)
             if b["exit"]!=0 for j,node in enumerate(b["missing"])]
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        batches.extend(pool.map(run,retries))
    cases={}
    artifacts={}
    for batch in batches:
        for n in batch["collected"]:
            cases.setdefault(n,{"status":"unobserved"})
        for n,r in batch["rows"].items():
            if "tir_sha256" in r:
                k=r["tir_sha256"]
                file=out/batch["name"]/"tir"/(k+".json.gz")
                if not file.is_file():raise ValueError(file)
                artifacts.setdefault(k,str(file.relative_to(out)))
                cases[n]={"status":"input_tir","tir":k,"symbol":r["symbol"],"target_requested":r["target_requested"]}
                if args.backend_survey:
                    invocations=r.get("invocations",[])
                    outcome=r.get("pytest_outcome")
                    cases[n].update(status="native_calls_passed" if outcome=="passed" and invocations else
                                    "passed_without_kernel_execution" if outcome=="passed" else "upstream_"+str(outcome),
                                    calls=invocations,detail=r.get("detail","").splitlines()[-3:])
            elif cases[n]["status"]!="input_tir":
                cases[n]={"status":"upstream_skip" if r["pytest_outcome"]=="skipped" else
                           "preparation_error" if r["pytest_outcome"]=="failed" else "no_compile_observed",
                          "detail":r.get("detail","").splitlines()[-1:] }
    counts={lib:dict(Counter(row["status"] for n,row in cases.items() if n.startswith(lib+"/")))
            for lib in ("TileOps","TileKernels")}
    process_errors=[{"batch":b["name"],"files":b["files"],"exit":b["exit"]}
                    for b in batches if not b["collected"] or b["exit"] not in (0,1)]
    summary={"stage":("upstream assertions on native scalar code" if args.backend_survey else "input TIR only"),"counts":counts,"unique_tir":len(artifacts),
             "collection_or_process_errors":process_errors,"artifacts":artifacts,"cases":cases}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(counts,flush=True)
    if not artifacts:raise SystemExit("No original frontend TIR was captured")


if __name__=="__main__":
    main()
