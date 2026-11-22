"""Guard tests and a deliberately wrong AME operand to demonstrate oracle sensitivity."""
import json
import re
import torch
from compile_kernels import ROOT,OUT,run,select_file,lower_file
from cpu_model import expand
from check_values import Kernel

def fixture(end=8,op="mulf",index="%i",fst="",dest="%acc",suffix="",name="reduce"):
    return f"""module {{
    func.func @{name}(%answer: memref<1xf32>) {{
    %z = arith.constant 0 : index
    %one = arith.constant 1 : index
    %end = arith.constant {end} : index
    %zero = arith.constant 0.0 : f32
    %input = memref.alloca() : memref<8xf32>
    %acc = memref.alloca() : memref<1xf32>
    memref.store %zero, %acc[%z] : memref<1xf32>
    scf.for %i = %z to %end step %one {{
      %a = memref.load %input[{index}] : memref<8xf32>
      %s = memref.load %acc[%z] : memref<1xf32>
      %p = arith.{op} %a, %a {fst}: f32
      %ss = arith.addf %s, %p : f32
      memref.store %ss, {dest}[%z] : memref<1xf32>
      {suffix}
    }}
    %last = memref.load %acc[%z] : memref<1xf32>
    memref.store %last, %answer[%z] : memref<1xf32>
    return
    }} }}
"""
def main():
    d=OUT/"controls";d.mkdir(exist_ok=True)
    controls={"renamed_true_pattern":(fixture(name="different_name"),1),"short_tail":(fixture(end=7),0),
              "non_induction_index":(fixture(index="%z"),0),"wrong_op":(fixture(op="subf"),0),
              "fastmath":(fixture(fst="fastmath<fast> "),0),"unrelated_store":(fixture(dest="%answer"),0),
              "input_overwritten":(fixture(suffix="memref.store %a, %input[%i] : memref<8xf32>"),0)}
    report={}
    for name,(text,want) in controls.items():
        src=d/(name+".mlir");src.write_text(text)
        out=d/(name+".result.mlir")
        s=select_file(src,out)
        assert s["selected_products"]==want and s["matched_loops"]==want
        report[name]=s
    # Loads from every other element require explicit packing. They cannot be
    # fed to a tile load that assumes adjacent columns.
    strided=fixture().replace("%input = memref.alloca() : memref<8xf32>",
        "%back = memref.alloca() : memref<16xf32>\n    %input = memref.subview %back[0] [8] [2] : memref<16xf32> to memref<8xf32, strided<[2]>>").replace(
        "%input[%i] : memref<8xf32>","%input[%i] : memref<8xf32, strided<[2]>>")
    path=d/"strided.mlir";path.write_text(strided)
    s=select_file(path,d/"strided.result.mlir")
    assert s["matched_loops"]==1 and s["packed_load_sites"]==1 and s["direct_load_sites"]==0
    report["noncontiguous_uses_copy"]=s
    # A view and its own scalar accumulator can alias even if the SSA values differ.
    alias=fixture().replace("%acc = memref.alloca() : memref<1xf32>",
        "%acc = memref.subview %input[0] [1] [1] : memref<8xf32> to memref<1xf32, strided<[1]>>").replace(
        "%acc[%z] : memref<1xf32>","%acc[%z] : memref<1xf32, strided<[1]>>")
    path=d/"alias.mlir";path.write_text(alias)
    s=select_file(path,d/"alias.result.mlir")
    assert s["matched_loops"]==0
    report["overlapping_accumulator"]=s
    # This pass must leave a module with an existing AME configuration unchanged.
    done=OUT/"fwd512/auto.mlir"
    s=select_file(done,d/"second.result.mlir")
    assert s["selected_products"]==0
    assert run("buddy-opt",done,"--canonicalize","--cse").stdout==run("buddy-opt",d/"second.result.mlir").stdout
    report["idempotent"]=s
    text=done.read_text()
    loads=re.findall(r"(%\w+) = bosc_ame\.mlce32\.m ",text)
    a,b=loads[:2]
    pattern=r"(bosc_ame\.mfmul\.f\.mm )"+re.escape(a)+", "+re.escape(a)+r"( : )"
    altered,n=re.subn(pattern,lambda m:m[1]+a+", "+b+m[2],text,count=1)
    assert n==1 and a!=b
    mutant=d/"wrong_operand.mlir";mutant.write_text(altered)
    run("buddy-opt",mutant,"-o",d/"wrong_operand.verified.mlir")
    p=d/"wrong_operand_model.mlir";p.write_text(expand(altered));lower_file(p,False)
    kernel=Kernel(p.with_suffix(".so"),"engram_gate_fwd_kernel")
    reference=Kernel(OUT/"fwd512/canonical.so","engram_gate_fwd_kernel")
    x=torch.full((2,4,512),2.,dtype=torch.bfloat16)
    k=torch.ones_like(x);v=torch.ones(2,512,dtype=torch.bfloat16);w=torch.ones(4,512)
    templates=[x,*[torch.empty(2,4) for _ in range(4)]]
    actual=kernel([x,k,v,w],templates);baseline=reference([x,k,v,w],templates)
    changed=[int((l!=r).sum()) for l,r in zip(actual,baseline)]
    assert changed[3]==8 and changed[4]==0,changed
    report["well_typed_wrong_product"]={"incorrect_outputs_by_tensor":dict(zip(["out","dot","gate","rx","rk"],changed)),"baseline_rx":baseline[3][0,0].item(),"altered_rx":actual[3][0,0].item()}
    (d/"checks.json").write_text(json.dumps(report,indent=2)+"\n")
    print(report["well_typed_wrong_product"],flush=True)
if __name__=="__main__": main()
