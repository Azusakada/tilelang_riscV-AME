"""Reject unsupported shapes, layouts and indexing instead of miscompiling."""
import json
import os
from pathlib import Path
import subprocess

root=Path(__file__).resolve().parent
out=root/"artifacts/pass-checks"
out.mkdir(parents=True,exist_ok=True)
tool=Path(os.environ["TILELANG_RISCV_LLVM_ROOT"])/"bin/mlir-opt"
plugin=root/"build/LowerMatmulToAME.so"
cases={
    "tile2":("memref<2x2xf32>","", "requires host-memory 4x4xf32"),
    "noncontiguous":("memref<4x4xf32, strided<[8,1]>>","", "requires host-memory 4x4xf32"),
    "transposed_map":("memref<4x4xf32>","",
        "requires ordinary A[m,k]*B[k,n] indexing"),
}
results=[]
for name,(typ,attrs,message) in cases.items():
    source=f'''module {{
  func.func @unsupported(%a: {typ}, %b: {typ}, %c: {typ}) {{
    linalg.matmul {attrs} ins(%a,%b : {typ}, {typ}) outs(%c : {typ})
    return
  }}
}}
'''
    if name=="transposed_map":
        # Ask this installed MLIR version to serialize inherent properties.
        source=subprocess.run([str(tool),"--mlir-print-op-generic"],
            input=source,capture_output=True,text=True,check=True).stdout
        original="affine_map<(d0, d1, d2) -> (d0, d2)>"
        assert original in source
        source=source.replace(original,"affine_map<(d0, d1, d2) -> (d2, d0)>")
    path=out/(name+".mlir")
    path.write_text(source)
    proc=subprocess.run([str(tool),"--load-pass-plugin="+str(plugin),
        "--pass-pipeline=builtin.module(tilelang-matmul-to-ame)",str(path)],capture_output=True,text=True)
    (out/(name+".log")).write_text(proc.stdout+proc.stderr)
    assert proc.returncode!=0 and message in proc.stderr,(name,proc.stderr)
    results.append({"case":name,"rejected_as_expected":True,"diagnostic":message})

# The stricter pass must leave accepted kernels identical to those executed.
for case in ["baseline","tails"]:
    case_dir=root/"artifacts"/case
    if not (case_dir/"03_ame_calls.mlir").exists():continue
    proc=subprocess.run([str(tool),"--load-pass-plugin="+str(plugin),
        "--pass-pipeline=builtin.module(tilelang-matmul-to-ame)",str(case_dir/"02_structured.mlir")],
        capture_output=True,text=True,check=True)
    assert proc.stdout==(case_dir/"03_ame_calls.mlir").read_text()
    results.append({"case":case,"accepted_output_identical_to_executed_kernel":True})
(out/"checks.json").write_text(json.dumps(results,indent=2)+"\n")
print(json.dumps(results,indent=2))
