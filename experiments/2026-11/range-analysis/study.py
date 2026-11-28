"""Compare the same MLIR pipelines with/without integer range analysis."""
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import re
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
COVERAGE = ROOT / "tilelang-ame/coverage"
WORK = ROOT / "work/ame-coverage"
RESULTS = WORK / "results"
SDK = Path("/tmp/engram-mlir-20-bin/bin")
LLVM = ROOT / "work/ir-study/tools/llvm-env"
ENV = dict(os.environ, DYLD_LIBRARY_PATH=f"{LLVM}/lib:/tmp/engram-mlir-20-lib/lib")
OPT = SDK / "mlir-opt"
CORPUS = RESULTS / "backend-with-gates"
MODES = {"baseline": "canonicalize,cse,canonicalize,cse",
         "range": "canonicalize,cse,int-range-optimizations,canonicalize,cse"}
def read(path):
    return json.loads(path.read_text())
def save(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
def apply(source, pipeline, *args):
    return subprocess.check_output([OPT, source, "--pass-pipeline=builtin.module(" + pipeline + ")", *args], env=ENV, text=True)
def branches(text):
    return len(re.findall(r"\bscf\.if\b", text))
def source_cases():
    by_key = defaultdict(set)
    def add(key, case):
        if key and '/' in case:
            by_key[key].add(case)
    for name, key in read(RESULTS/"backend-all/summary.json")["cases"].items():
        add(key, name)
    root = RESULTS/"upstream-host-final"
    for path in [*root.glob("*/survey.json"), RESULTS/"upstream-host-final-delta/survey.json",
                 RESULTS/"upstream-host-async/survey.json", RESULTS/"async-gate-fixed-backend/summary.json"]:
        if not path.exists(): continue
        for name, record in read(path)["cases"].items():
            if isinstance(record, str):
                add(record, name)
            else:
                for key in [record.get("tir_sha256"), *record.get("invocations", [])]:
                    add(key, name)
    return by_key
def inventory(rows):
    # Test-files shared by multiple entries cannot alone identify an operator.
    catalog = {}
    for library, bundle in read(COVERAGE/"upstream.json")["libraries"].items():
        for entry in bundle["entries"]:
            catalog[library+"/"+entry["name"]] = entry
    links = defaultdict(set)
    ambiguous = defaultdict(set)
    for key, row in rows.items():
        for case in row["tests"]:
            lib, node = case.split("/", 1)
            path, func = node.split("::",1)
            root = node.split("[",1)[0]
            candidates = [n for n,e in catalog.items() if n.startswith(lib+"/") and
                          any(t in (node,root,path) for t in e["tests"])]
            named = [n for n in candidates if any(re.search(r'(?<!\w)'+re.escape(k)+r'(?!\w)',func)
                     for k in catalog[n].get("kernel_classes",[]))]
            refs = named or candidates
            if len(refs)==1: links[refs[0]].add(key)
            else:
                for n in refs: ambiguous[n].add(key)
    return {n:{"associated_programs":sorted(links[n]), "ambiguous_programs":sorted(ambiguous[n]-links[n]),
               "fewer_branches":sum(rows[k]["removed"]>0 for k in links[n])} for n in catalog}
def scan():
    tests = source_cases()
    def one(src):
        outputs = {m:apply(src,pipeline) for m,pipeline in MODES.items()}
        old, new = (branches(outputs[m]) for m in MODES)
        text = src.read_text()
        return src.parent.name, {"tests":sorted(tests[src.parent.name]), "baseline_if":old, "range_if":new,
                "removed":old-new, "fill":bool(re.search(r"\blinalg\.fill\b",text)),
                "copy":bool(re.search(r"\bmemref\.copy\b",text)),
                "matmul":bool(re.search(r"\blinalg\.matmul(?:_transpose_[ab])?\b",text))}
    with ThreadPoolExecutor(4) as pool:
        rows = dict(pool.map(one, sorted(CORPUS.glob("*/structured.mlir"))))
    catalog = inventory(rows)
    stats = {"programs":len(rows),"fewer":sum(r["removed"]>0 for r in rows.values()),
             "same":sum(r["removed"]==0 for r in rows.values()),"more":sum(r["removed"]<0 for r in rows.values()),
             "if_before":sum(r["baseline_if"] for r in rows.values()),"if_after":sum(r["range_if"] for r in rows.values()),
             "patterns":{k:sum(r[k] for r in rows.values()) for k in ("fill","copy","matmul")},
             "catalog_entries":len(catalog),"unambiguous_test_link":sum(bool(r["associated_programs"]) for r in catalog.values()),
             "linked_entries_with_fewer":sum(r["fewer_branches"]>0 for r in catalog.values()),
             "linked_test_files_with_fewer":len({t.split("::")[0] for r in rows.values() if r["removed"]>0 for t in r["tests"]})}
    save(HERE/"scan.json", {"pipelines":MODES,"summary":stats,"catalog":catalog,"programs":rows})
    print(stats, flush=True)

if __name__=="__main__":
    scan()
