"""Reload exported input TIR and compare it to the human-readable checkpoint."""
import argparse
import ctypes
import gzip
import hashlib
import json
import os
from pathlib import Path


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("survey",type=Path,help="a survey_all directory containing summary.json")
    parser.add_argument("--frontend-ops",type=Path)
    args=parser.parse_args()
    survey=args.survey.resolve()
    os.environ.setdefault("TVM_FFI_DISABLE_TORCH_C_DLPACK","1")
    os.environ.setdefault("TILELANG_CACHE_DIR",str(survey.parent/"frontend-cache"))
    from tilelang import tvm
    if args.frontend_ops:
        library=ctypes.CDLL(str(args.frontend_ops.resolve()))
    summary=json.loads((survey/"summary.json").read_text())
    verified=set()
    for key,relative in summary["artifacts"].items():
        checkpoint=survey/relative
        func=tvm.ir.load_json(gzip.decompress(checkpoint.read_bytes()).decode())
        expected=gzip.decompress((checkpoint.parent/(key+".tir.py.gz")).read_bytes())
        if hashlib.sha256(expected).hexdigest()!=key or func.script().encode()!=expected:
            raise ValueError("IR changed during serialization: "+relative)
        verified.add(key)
    for node,record in summary["cases"].items():
        if record["status"]=="input_tir" and record["tir"] not in verified:
            raise ValueError("unverified IR: "+node)
    if not verified:
        raise ValueError("no IR artifacts")
    result={"verified_unique_tir":len(verified),"checks":["load_json","printed_IR_matches","sha256_matches"]}
    (survey/"roundtrip.json").write_text(json.dumps(result,indent=2)+"\n")
    print(f"Reloaded {len(verified)} unique TIR programs; all hashes matched.")


if __name__=="__main__":
    main()
