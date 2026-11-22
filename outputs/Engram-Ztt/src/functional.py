"""Run the *same* ELF in gem5's functional AtomicSimpleCPU for a second oracle.

Keep this output separate from the official MinorCPU timing runs. Never compare
cycle counts across the two configurations.
"""
import hashlib
import json
from pathlib import Path
import subprocess as sp
import sys
import tempfile
import torch

case=Path(sys.argv[1]).resolve()
g5=Path.home()/"tilelang-riscv-study/ame-gem5"
src=(g5/"example/ame_config.py").read_text()
src=src.replace("from m5.objects.RiscvCPU import RiscvMinorCPU","from m5.objects.RiscvCPU import RiscvAtomicSimpleCPU").replace('system.mem_mode = "timing"','system.mem_mode = "atomic"')
lo=src.index("system.cpu = RiscvMinorCPU(")
hi=src.index("system.cpu.icache_port",lo)
src=src[:lo]+"system.cpu = RiscvAtomicSimpleCPU(clk_domain=system.cpu_clk_domain, cpu_id=0)\n"+src[hi:]
run=Path(tempfile.mkdtemp(prefix="functional-",dir=case))
config=run/"atomic_config.py";config.write_text(src)
elf=case/"kernel.elf"
with (run/"gem5.log").open("w") as out:
    sp.run([g5/"build/RISCV/gem5.opt","-d",run/"m5",config,
            "--cmd",f"{elf} {run}/guest.txt {run}/actual.bin"],stdout=out,stderr=sp.STDOUT,check=True,timeout=5400)
cfg=json.loads((case/"fixture.json").read_text())
guest=dict((k,int(v)) for k,v in [s.split() for s in (run/"guest.txt").read_text().splitlines()])
assert guest["status"]==0 and guest["guards"]==1 and guest["products"]>0
offset=0; raw=(run/"actual.bin").read_bytes()
for t in cfg["outputs"]:
    dtype=getattr(torch,t["dtype"])
    ref=torch.frombuffer(bytearray((case/(t["name"]+".torch")).read_bytes()),dtype=dtype)
    size=ref.numel()*ref.element_size()
    arr=torch.frombuffer(bytearray(raw[offset:offset+size]),dtype=dtype)
    offset+=size
    assert torch.allclose(arr.float(),ref.float(),atol=t["atol"],rtol=t["rtol"])
assert offset==len(raw)
result={"model":"RiscvAtomicSimpleCPU","elf_sha256":hashlib.sha256(elf.read_bytes()).hexdigest(),
        "actual_sha256":hashlib.sha256(raw).hexdigest(),"passed":True,"guest":guest}
(run/"functional.json").write_text(json.dumps(result,indent=2)+"\n")
# Reuse the complete verifier, including partial-weight-gradient reduction and bit checks.
from verify import main as verify_outputs
verify_outputs(case,run)
print(json.dumps(result))
