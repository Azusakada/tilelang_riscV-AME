"""Run the pinned upstream test factories and save their real TileLang input TIR.

This is a source-front-end survey. Stop each test at its first compile request,
before it launches a kernel. Track skips and preparation errors separately.
"""
import argparse
import gzip
import hashlib
import importlib
import ctypes
import json
import os
from pathlib import Path
import subprocess
import sys
import types


def revision(folder):
    return subprocess.check_output(["git","-C",folder,"rev-parse","HEAD"],text=True).strip()


def load_python(repo, name):
    src=repo/"tilelang"/(name+".py")
    spec=importlib.util.spec_from_file_location("riscv_"+src.stem,src)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo",type=Path,required=True)
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--frontend-ops",type=Path,help="load the pinned TIR-only shuffle descriptors")
    parser.add_argument("--backend-survey",type=Path,help="use real host libraries and run the upstream assertions")
    parser.add_argument("--host-plugin",type=Path)
    parser.add_argument("--llc",type=Path)
    parser.add_argument("--record-buffers",action="store_true",help="save arguments and completed host outputs for target replay")
    parser.add_argument("--capture-call",action="store_true",help="also save actual test tensors at the first kernel invocation")
    parser.add_argument("selectors",nargs="*",help="test path or pytest node relative to testing/python/riscv")
    parser.add_argument("--traceback", choices=("line","short"), default="line")
    parser.add_argument("--pinned-pointer-proxy", action="store_true",
                        help="use the fork's Tensor pointer-table and make_tensor implementation")
    parser.add_argument("--quant-source-arch", choices=("sm_90","sm_100"),
                        help="select an upstream quantization vector-width schedule; compilation still targets RISC-V")
    args=parser.parse_args()
    if args.backend_survey and (not args.host_plugin or not args.llc or args.capture_call):
        parser.error("--backend-survey needs --host-plugin and --llc and executes the real call")
    repo=args.repo.resolve()
    out=args.out.resolve()
    out.mkdir(parents=True,exist_ok=False)
    ir=out/"tir"
    ir.mkdir()
    os.environ.setdefault("TVM_FFI_DISABLE_TORCH_C_DLPACK","1")
    os.environ.setdefault("TILELANG_CACHE_DIR",str(out.parent/"frontend-cache"))
    os.environ.setdefault("TILELANG_DISABLE_CACHE","1")
    os.environ["PYTEST_DISABLE_PLUGIN_AUTOLOAD"]="1"
    import tilelang
    import pytest
    from tilelang import tvm
    import tilelang.language as language
    plugin_sha=None
    if args.frontend_ops:
        plugin=args.frontend_ops.resolve()
        existing=set(tvm.ir.Op.list_op_names())
        ops={"tl."+s for s in ("shfl_sync","shfl_xor_sync","shfl_up_sync","shfl_down_sync")}
        if ops & existing:
            raise ValueError("plugin would register an existing TIR operation")
        library=ctypes.CDLL(str(plugin))
        if not ops.issubset(tvm.ir.Op.list_op_names()):
            raise ValueError("TIR registration failed")
        plugin_sha=hashlib.sha256(plugin.read_bytes()).hexdigest()

    tests=repo/"testing/python/riscv"
    # The fork added Python-only annotations after the 0.1.8 upstream wheel.
    # Use its implementation so the generated TIR includes the annotated IR.
    annotations=load_python(repo,"language/annotations")
    bindings=[]
    for name in annotations.__all__:
        if not hasattr(language,name):
            setattr(language,name,getattr(annotations,name))
            bindings.append(name)
    if args.pinned_pointer_proxy:
        proxy = load_python(repo, "language/proxy")
        for name in ("ptr","make_tensor","make_tensor_from_addr","Tensor"):
            setattr(language, name, getattr(proxy, name))
            bindings.append(name)
    registered=set(tvm.ir.Op.list_op_names())
    required={"shfl_xor":"tl.shfl_xor_sync","shfl_up":"tl.shfl_up_sync",
              "shfl_down":"tl.shfl_down_sync","shfl_sync":"tl.shfl_sync",
              "async_copy":"tl.tileop.async_copy","wgmma_gemm":"tl.tileop.wgmma_gemm",
              "c2d_im2col":"tl.tileop.c2d_im2col"}
    def unavailable(op):
        def fail(*args,**kwargs):
            raise NotImplementedError("native frontend does not register "+op)
        return fail
    for name,functions in {
            "builtin":("shfl_xor","shfl_down","shfl_up","shfl_sync"),
            "gemm_op":("wgmma_gemm",), "copy_op":("async_copy","c2d_im2col")}.items():
        module=load_python(repo,"language/"+name)
        for f in functions:
            public = "im2col" if f=="c2d_im2col" else f
            impl=getattr(module,f) if required[f] in registered else unavailable(required[f])
            setattr(language,public,impl)
            bindings.append(public)
    tilelang.PassConfigKey=load_python(repo,"transform/pass_config").PassConfigKey
    bindings.append("PassConfigKey")
    for path in (tests, repo/"3rdparty/TileKernels",repo/"3rdparty/TileOPs/src"):
        sys.path.insert(0,str(path))
    # Reuse precisely the CUDA metadata/import compatibility supplied by the
    # RISC-V tests; no CPU/GPU results are synthesized for downstream stages.
    harness=importlib.import_module("TileOps._harness")
    harness._ensure_tvm_tirx_shim()
    harness._ensure_torch_library_custom_op_shim()
    for name in ("tilelang.cuda","tilelang.cuda.intrinsics","tilelang.cuda.intrinsics.macro"):
        if name not in sys.modules:
            pkg=types.ModuleType(name)
            pkg.__path__=[]
            sys.modules[name]=pkg
    sys.modules.setdefault("tilelang.cuda.intrinsics.macro.wgmma_macro_generator",
                           importlib.import_module("tilelang.intrinsics.wgmma_macro_generator"))
    harness._ensure_minimal_tileops_kernel_modules()
    if args.quant_source_arch:
        quant = importlib.import_module("tile_kernels.quant.common")
        arch_target = tvm.target.Target("cuda -arch="+args.quant_source_arch)
        quant.determine_target = lambda return_object=True: arch_target
    host_compile=None
    if args.backend_survey:
        from upstream_host import prepare
        host_compile=prepare(repo,args.host_plugin,args.llc,args.backend_survey,out,args.record_buffers,args.frontend_ops)
    rows={}
    collection_errors={}
    current=[None]
    def dump_tir(func,*a,**kwargs):
        script=func.script().encode()
        key=hashlib.sha256(script).hexdigest()
        blob=ir/(key+".tir.py.gz")
        if not blob.exists():
            blob.write_bytes(gzip.compress(script,mtime=0))
            (ir/(key+".json.gz")).write_bytes(gzip.compress(tvm.ir.save_json(func).encode(),mtime=0))
        row=rows[current[0]]
        row["tir_sha256"]=key
        row["symbol"]=str(func.attrs["global_symbol"])
        row["target_requested"]=str(kwargs.get("target"))
        row["out_idx"]=kwargs.get("out_idx")
        if host_compile:
            return host_compile(func,key,kwargs.get("out_idx"),current[0],row)
        if args.capture_call:
            import torch
            class CaptureCall:
                def close(self):
                    pass

                def __call__(self,*values,**named):
                    if named:
                        raise NotImplementedError("keyword invocation needs an explicit ABI mapping")
                    folder=out/"calls"/hashlib.sha256(current[0].encode()).hexdigest()
                    folder.mkdir(parents=True,exist_ok=False)
                    arguments=[]
                    storages={}
                    for i,v in enumerate(values):
                        if isinstance(v,torch.Tensor):
                            t=v.detach().cpu()
                            file=folder/f"arg{i}.bin"
                            t.contiguous().reshape(-1).view(torch.uint8).numpy().tofile(file)
                            base=t.untyped_storage().data_ptr()
                            arguments.append({"kind":"tensor","dtype":str(t.dtype),"shape":list(t.shape),
                                "stride":list(t.stride()),"storage_offset":t.storage_offset(),
                                "storage_group":storages.setdefault(base,len(storages)),
                                "sha256":hashlib.sha256(file.read_bytes()).hexdigest(),"bytes":file.stat().st_size})
                        elif isinstance(v,(int,bool,float)):
                            arguments.append({"kind":"scalar","value":v,"type":type(v).__name__})
                        else:
                            raise TypeError("unhandled call argument "+type(v).__name__)
                    record={"case":current[0],"tir":key,"out_idx":kwargs.get("out_idx"),"arguments":arguments}
                    (folder/"call.json").write_text(json.dumps(record,indent=2)+"\n")
                    row["observed_call"]=str(folder.relative_to(out))
                    pytest.skip("saved genuine call operands before execution")
            return CaptureCall()
        pytest.skip("captured input TIR before target compilation")

    class Plugin:
        def pytest_collection_modifyitems(self,items):
            for item in items:
                rows[item.nodeid]={}
            (out/"collection.json").write_text(json.dumps(list(rows)))
        def pytest_runtest_setup(self,item):
            current[0]=item.nodeid
            (out/"current-case.txt").write_text(item.nodeid+"\n")
        def pytest_collectreport(self,report):
            if report.failed or report.skipped:
                collection_errors[report.nodeid]=str(report.longrepr)[-1800:]
        def pytest_runtest_logreport(self,report):
            row=rows.setdefault(report.nodeid,{})
            if report.failed or report.skipped or report.when=="call":
                row["pytest_phase"]=report.when
                row["pytest_outcome"]=report.outcome
                if not row.get("tir_sha256") or report.failed:
                    row["detail"]=str(report.longrepr)[-1800:]
                with (out/"case-events.jsonl").open("a") as f:
                    f.write(json.dumps({"nodeid":report.nodeid,**row},default=str)+"\n")
    original_compile=tilelang.compile
    jit_api=importlib.import_module("tilelang.jit")
    jit_compile=jit_api.compile
    tilelang.compile=dump_tir
    jit_api.compile=dump_tir
    try:
        selected=args.selectors or ["TileOps","TileKernels"]
        result=pytest.main(["--noconftest","--continue-on-collection-errors","-q","--tb="+args.traceback,
                "--disable-warnings","-o","addopts=","--rootdir",str(tests),
                *[str(tests/x) for x in selected]],plugins=[Plugin()])
    finally:
        tilelang.compile=original_compile
        jit_api.compile=jit_compile
        captured=sum("tir_sha256" in r for r in rows.values())
        report={"stage":("upstream assertions on native scalar code" if host_compile else "input TIR only"),"tilelang_frontend":tilelang.__version__,
                "fork_revision":revision(repo),"fork_python_bindings":bindings,"quant_source_arch":args.quant_source_arch,"frontend_plugin_sha256":plugin_sha,
                "tileops_revision":revision(repo/"3rdparty/TileOPs"),
                "tilekernels_revision":revision(repo/"3rdparty/TileKernels"),
                "cases_with_tir":captured,"collected_cases":len(rows),
                "collection_errors":collection_errors,"cases":rows}
        (out/"survey.json").write_text(json.dumps(report,indent=2,default=str)+"\n")
        print(f"Captured TIR in {captured}/{len(rows)} cases; {len(collection_errors)} collection exceptions.")
    if result not in (0,1) or not captured:
        raise SystemExit(int(result) or 1)


if __name__=="__main__":
    main()
