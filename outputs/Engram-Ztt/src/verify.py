import json
from pathlib import Path
import sys
import torch

def main(case,run):
    cfg=json.loads((case/"fixture.json").read_text())
    guest={k:int(v) for k,v in (line.split() for line in (run/"guest.txt").read_text().splitlines())}
    stats={k:float(v) for line in (run/"m5/stats.txt").read_text().splitlines()
           if len(words:=line.split())>=2 for k,v in [words[:2]] if "committedInstType" in k and "Matrix" in k}
    raw=(run/"actual.bin").read_bytes()
    offset=0
    records={}
    def check(name,a,b,atol,rtol):
        diff=(a.float()-b.float()).abs()
        outside=int((~torch.isclose(a.float(),b.float(),atol=atol,rtol=rtol)).sum())
        return dict(elements=a.numel(),outside_tolerance=outside,max_abs=float(diff.max()),atol=atol,rtol=rtol)
    for item in cfg["outputs"]:
        name=item["name"]
        dtype=getattr(torch,item["dtype"])
        ref=torch.frombuffer(bytearray((case/(name+".torch")).read_bytes()),dtype=dtype)
        base=torch.frombuffer(bytearray((case/(name+".cpu")).read_bytes()),dtype=dtype)
        length=ref.numel()*ref.element_size()
        arr=torch.frombuffer(bytearray(raw[offset:offset+length]),dtype=dtype)
        offset+=length
        rec=check(name,arr,ref,item["atol"],item["rtol"])
        integer=torch.int16 if ref.element_size()==2 else torch.int32
        rec["different_bits_from_baseline"]=int((arr.view(integer)!=base.view(integer)).sum())
        records[name]=rec
        if name=="dw_by_block":
            total=arr.reshape(item["shape"]).sum(0).reshape(-1)
            grad=torch.frombuffer(bytearray((case/"dw_sum.torch").read_bytes()),dtype=torch.float32)
            records["dw_sum"]=check("dw_sum",total,grad,item["atol"],item["rtol"])
    lanes=16 if cfg["variant"]=="hand" else 8
    count=({"weight":1024,"forward":cfg["n"]*4*512*4,"backward":cfg["n"]*4*1024}[cfg["kind"]])//lanes
    if offset!=len(raw) or any(guest.get(k)!=v for k,v in {"status":0,"products":count,"guards":1}.items()) or not any(stats.values()):
        raise ValueError((offset,len(raw),guest,count,stats))
    passed=all(x["outside_tolerance"]==0 for x in records.values())
    negative=cfg["variant"]=="wrong-add"
    result=dict(case=cfg["kind"],n=cfg["n"],variant=cfg["variant"],reference_passed=passed,
                expected_negative_control=negative,guest=guest,expected_products=count,stats=stats,outputs=records)
    (run/"checks.json").write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result),flush=True)
    if passed == negative:
        raise ValueError("Unexpected numerical result")
if __name__=="__main__":
    main(Path(sys.argv[1]),Path(sys.argv[2]))
