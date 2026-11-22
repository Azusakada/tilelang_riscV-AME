"""Recheck saved guest bytes, fixture signatures, target instructions and repeatability."""
import argparse
from pathlib import Path
import hashlib
import json
from run_guests import MODES, verify

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("root",type=Path)
    args=p.parse_args()
    root=args.root
    cases=json.loads((root/"guests/build.json").read_text())
    summary=json.loads((root/"runs/summary.json").read_text())
    rows=summary["measurements"]
    ids={(k,m,r) for k in cases for m in MODES for r in (0,1)}
    if len(rows)!=len(ids) or {(v['key'],v['mode'],v['repeat']) for v in rows}!=ids:
        raise ValueError("missing or duplicate runs")
    fresh=json.loads((root/"fresh-inputs.json").read_text())
    for k,c in cases.items():
        if fresh['cases'][c['test']]!=k: raise ValueError("source/compiled TIR mismatch")
        for mode,expected in c["variants"].items():
            elf=root/"guests"/k/mode/"kernel.elf"
            if hashlib.sha256(elf.read_bytes()).hexdigest()!=expected: raise ValueError("ELF hash mismatch")
    for row in rows:
        k,m,r=row['key'],row['mode'],row['repeat']
        v=verify(root/'runs'/k/m/str(r),root/'fixtures',cases[k],k,m)
        if row['status']!='ok' or any(row[field]!=value for field,value in v.items()):
            raise ValueError('evidence mismatch')
    wins=0
    for key in cases:
        time={}
        for mode in MODES:
            samples={tuple(z['cycles'] for z in row['seeds']) for row in rows if row['key']==key and row['mode']==mode}
            if len(samples)!=1: raise ValueError('nonreproducible cycle measurements')
            time[mode]=samples.pop()
        if all(opt<base for opt,base in zip(time['reuse'],time['ame'],strict=True)): wins+=1
    print(f"{len(cases)} source-derived operators, {len(rows)} runs, {sum(len(r['seeds']) for r in rows)} numerical checks, {wins} reproducible AME improvements")

if __name__=='__main__':
    main()
