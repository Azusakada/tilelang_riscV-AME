"""Recheck all archived guest outputs with only the Python standard library."""
import hashlib
import json
import math
from pathlib import Path
import struct

def values(raw,dtype):
    if dtype=="float32":return [v for v, in struct.iter_unpack("<f",raw)]
    if dtype!="bfloat16":raise ValueError(dtype)
    return [struct.unpack("<f",b"\x00\x00"+v)[0] for v, in struct.iter_unpack("<2s",raw)]

def rounded(f):return struct.unpack("<f",struct.pack("<f",f))[0]
def errors(lhs,rhs,atol,rtol):
    return sum(not math.isfinite(x) or not math.isfinite(y) or
               abs(rounded(x-y))>rounded(atol+rounded(rtol*abs(y))) for x,y in zip(lhs,rhs))

def check(root):
    summary=json.loads((root/"summary.json").read_text())
    for label,result in summary.items():
        case=root/"evidence"/label
        cfg=json.loads((case/"fixture.json").read_text())
        guest=(case/"run/actual.bin").read_bytes()
        offset=0; outside=0
        for info in cfg["outputs"]:
            key=info["name"]; dtype=info["dtype"]
            size=2 if dtype=="bfloat16" else 4
            length=math.prod(info["shape"])*size
            raw=guest[offset:offset+length];offset+=length
            ref=(case/(key+".torch")).read_bytes();cpu=(case/(key+".cpu")).read_bytes()
            assert len(raw)==len(ref)==len(cpu)==length
            actual=values(raw,dtype)
            miss=errors(actual,values(ref,dtype),info["atol"],info["rtol"])
            bits=sum(raw[i:i+size]!=cpu[i:i+size] for i in range(0,length,size))
            report=result["outputs"][key]
            assert (miss,bits)==(report["outside_tolerance"],report["different_bits_from_baseline"]),(label,key)
            outside+=miss
            if key=="dw_by_block":
                count=math.prod(info["shape"][1:])
                assert info["shape"][0]==2
                grad=[rounded(x+y) for x,y in zip(actual[:count],actual[count:])]
                n=errors(grad,values((case/"dw_sum.torch").read_bytes(),"float32"),info["atol"],info["rtol"])
                assert n==result["outputs"]["dw_sum"]["outside_tolerance"]
                outside+=n
        assert len(guest)==offset and result["reference_passed"]==(outside==0)
        assert (outside!=0)==(label=="weight-wrong-add")
        sums=[l.split()[0] for l in (case/"hashes.txt").read_text().splitlines()]
        assert hashlib.sha256((case/"kernel.elf").read_bytes()).hexdigest()==sums[-1]
        print(f"{label}: {offset} guest bytes checked, {outside} outside tolerance")
    for left,right in [("forward-auto","forward-fused"),("forward-auto","forward-copy-once"),
                       ("backward-auto","backward-serial-copies")]:
        assert (root/"evidence"/left/"run/actual.bin").read_bytes()==(root/"evidence"/right/"run/actual.bin").read_bytes()
    print("All recorded comparisons reproduced.")
if __name__=="__main__":
    check(Path(__file__).resolve().parents[1])
