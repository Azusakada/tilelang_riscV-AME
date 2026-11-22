from pathlib import Path
import importlib.util
import json
import re
import subprocess
import sys
import tempfile
import tilelang
import tvm

root=Path(__file__).resolve().parent
out=Path(tempfile.mkdtemp(prefix="gemm-contract-",dir=root))
source=(root/"gemm.py").read_text()
clear="            T.clear(C_tile)\n"
assert source.count(clear)==1
report={}
print(out,flush=True)
for name,body in [("original",source),("omit_clear_probe",source.replace(clear,""))]:
    directory=out/name
    directory.mkdir()
    script=directory/"gemm_source.py"
    script.write_text(body)
    spec=importlib.util.spec_from_file_location(name,script)
    mod=importlib.util.module_from_spec(spec)
    sys.modules[name]=mod
    spec.loader.exec_module(mod)
    fn=mod.make_gemm()
    with tvm.transform.PassContext(opt_level=3):
        artifact=tilelang.lower(fn,target="riscv")
    (directory/"device.tir").write_text(artifact.device_mod.script())
    raw=directory/"structured.mlir"
    raw.write_text(artifact.kernel_source)
    canonical=directory/"canonical.mlir"
    subprocess.run(["buddy-opt",raw,"--canonicalize","--cse","-o",canonical],check=True)
    checks={}
    for label,passes in [("contract",["--kernel-contract-annotate","--kernel-contract-verify"]),
                         ("direct",["--lower-linalg-to-boscame"])]:
        p=subprocess.run(["buddy-opt",canonical,"--mlir-disable-threading",*passes,"-o",directory/(label+".mlir")],
                         capture_output=True,text=True)
        (directory/(label+".stderr")).write_text(p.stderr)
        checks[label]={"status":p.returncode,"first_error":p.stderr.splitlines()[:2]}
    report[name]={"ops":{op:canonical.read_text().count(op) for op in ("linalg.fill","linalg.matmul","memref.store")},
                  "checks":checks}
    print(name,report[name],flush=True)
(out/"checks.json").write_text(json.dumps(report,indent=2))
