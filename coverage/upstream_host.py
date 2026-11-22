"""Run original test assertions with the fork's real RISC-V adapter and a native scalar library."""
import ctypes
import hashlib
import importlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import zipfile

def prepare(repo, plugin, llc, survey, out, record_buffers=False, frontend_ops=None):
    import tilelang
    from tilelang import tvm
    adapters=importlib.import_module("tilelang.jit.adapter")
    from tilelang.engine.param import KernelParam
    ctypes.CDLL(str(plugin.resolve()))
    tilelang.__path__.append(str(repo/"tilelang"))
    adapters.__path__.append(str(repo/"tilelang/jit/adapter"))
    from tilelang.jit.adapter.riscv.adapter import RiscvKernelAdapter
    from tilelang.jit.adapter.riscv.wrapper import _emit_host_helper_source, _decode_ptr_to_memref_shape
    target=tvm.target.Target("riscv")

    def compile_kernel(func,key,idx,node,row):
        d=out/"native"/key
        d.mkdir(exist_ok=True,parents=True)
        path = survey/key
        if not (path/"kernel.ll").is_file() and os.environ.get("TILELANG_SURVEY_MLIR_BIN"):
            # Pipeline tests can compile additional helpers after the first kernel call.
            extra = d/"extra-lowering"
            path = extra/key
            if not (path/"kernel.ll").is_file():
                bundle = d/"input.zip"
                with zipfile.ZipFile(bundle, "w") as archive:
                    archive.write(out/"tir"/(key+".json.gz"), "tir/"+key+".json.gz")
                    archive.writestr("summary.json", json.dumps({"cases":{node:{"tir":key}}}))
                mlir = Path(os.environ["TILELANG_SURVEY_MLIR_BIN"])
                command = [sys.executable, Path(__file__).with_name("lower_survey.py"),
                           "--repo", repo, "--archive", bundle, "--out", extra,
                           "--host-plugin", plugin, "--mlir-opt", mlir/"mlir-opt",
                           "--mlir-translate", mlir/"mlir-translate", "--llc", llc]
                if frontend_ops:
                    command.extend(["--frontend-ops", frontend_ops])
                if os.environ.get("TILELANG_SURVEY_DYLIB_DIRS"):
                    command.extend(["--dylib-dirs", os.environ["TILELANG_SURVEY_DYLIB_DIRS"]])
                subprocess.run(command, check=True)
                result = json.loads((path/"result.json").read_text())
                if result["status"] == "failed" and result["stage"] == "tilelang_to_mlir":
                    # Preserve the original exception type for upstream negative tests.
                    from lower_survey import load_module
                    load_module("tilelang.engine.phase", repo/"tilelang/engine/phase.py")
                    lower = load_module("pinned_lower", repo/"tilelang/engine/lower.py").lower
                    with tvm.transform.PassContext(opt_level=3):
                        lower(func, target=target)
                if result["status"] != "ok":
                    raise RuntimeError(f"helper failed at {result['stage']}: {result.get('error', result['status'])}")
        structured=(path/"structured.mlir").read_text()
        ir=path/"kernel.ll"
        dylib=d/"kernel.dylib"
        if not dylib.exists():
            llvm=ir.read_text()
            # MLIR's C interface stores aggregate returns into an explicit first
            # argument. Reuse the fork's descriptor constructor behind that ABI.
            pointer_decls = re.findall(
                r"^define private (\{ [^}]+ \}) @(tilelang_riscv_ptr_i64_to_memref_\w+)\(([^)]*)\)",
                llvm, re.M)
            decls = "\n".join(f"declare {ty} @{name}({args})" for ty,name,args in pointer_decls)
            source = _emit_host_helper_source(llvm+"\n"+decls)
            for _, name, _ in pointer_decls:
                shape = _decode_ptr_to_memref_shape(name)
                desc = f"struct tilelang_riscv_memref_r{len(shape)}"
                args = ["raw"] + [f"dim{i}" for i in range(shape.count(None))]
                params = ", ".join("int64_t "+arg for arg in args)
                source += f"\nvoid _mlir_ciface_{name}({desc} *out, {params}) {{ *out = {name}({', '.join(args)}); }}\n"
            if "@roundevenf(" in llvm:
                source += "\nfloat roundevenf(float x) { return __builtin_roundevenf(x); }\n"
            # The C wrapper pass also wraps external helpers for low-precision casts.
            names=sorted(set(re.findall(r"@_mlir_ciface_(tilelang_riscv_\w+)\(",llvm)))
            names = [n for n in names if not n.startswith("tilelang_riscv_ptr_i64_to_memref_")]
            (d/"helpers.c").write_text(''.join(f'#define {n} _mlir_ciface_{n}\n' for n in names)+source+'\n')
            subprocess.run([llc,"-O2","-mtriple=arm64-apple-macosx14.0","-mattr=+fullfp16",
                            "-filetype=obj",ir,"-o",d/"host.o"],check=True)
            cmd=["clang","-dynamiclib",d/"host.o",d/"helpers.c"]
            if "@memrefCopy(" in llvm:
                runtime = os.environ.get("MLIR_C_RUNNER_UTILS")
                if not runtime or not Path(runtime).is_file():
                    raise FileNotFoundError("set MLIR_C_RUNNER_UTILS to the host MLIR C runner library")
                runtime = Path(runtime).resolve()
                cmd.extend([runtime, "-Wl,-rpath," + str(runtime.parent)])
            subprocess.run([*cmd,"-o",dylib],check=True)
        params=[KernelParam.from_buffer(func.buffer_map[v]) if v in func.buffer_map else
                KernelParam.from_var(v) for v in func.params]
        adapter=RiscvKernelAdapter.from_database(params,idx,target,func,"",structured,str(dylib))
        native=adapter._get_host_library()
        import numpy as np
        class LibraryCapture:
            def __call__(self,*args):
                counter=row.setdefault("invocations",[])
                if not record_buffers:
                    native(*args)
                    counter.append(key)
                    return
                directory=out/"native-calls"/hashlib.sha256(node.encode()).hexdigest()/str(len(counter))
                directory.mkdir(parents=True,exist_ok=False)
                output_indices=set(adapter.result_idx)
                arrays=[(i,v) for i,v in enumerate(args) if isinstance(v,np.ndarray)]
                overlaps=[(i,j) for pos,(i,x) in enumerate(arrays) for j,y in arrays[:pos] if np.shares_memory(x,y)]
                info=[]
                for i,value in enumerate(args):
                    dtype=str(params[i].dtype)
                    if isinstance(value,np.ndarray):
                        r={"kind":"buffer","dtype":dtype,"storage_dtype":str(value.dtype),
                           "shape":list(value.shape),"strides_bytes":list(value.strides),
                           "role":"output" if i in output_indices else "input"}
                        if i not in output_indices:
                            value.tofile(directory/f"input-{i}.bin")
                    else:
                        r={"kind":"scalar","dtype":dtype,"value":value.item() if hasattr(value,"item") else value}
                    info.append(r)
                native(*args)
                for i,value in enumerate(args):
                    if isinstance(value,np.ndarray):
                        final=value.tobytes(order="C")
                        if i in output_indices or final!=(directory/f"input-{i}.bin").read_bytes():
                            (directory/f"final-{i}.bin").write_bytes(final)
                            info[i]["check_final"]=True
                counter.append(str(directory.relative_to(out)))
                (directory/"call.json").write_text(json.dumps({"test":node,"tir":key,"overlaps":overlaps,"args":info},indent=2)+"\n")
        adapter._host_library=LibraryCapture()
        class Kernel:
            def __init__(self):
                self.adapter=adapter
            def __call__(self,*args,**kwargs):
                return adapter(*args,**kwargs)
            def get_kernel_source(self,*args,**kwargs):
                return adapter.get_kernel_source(*args,**kwargs)
            def close(self):
                native.close()
        return Kernel()
    return compile_kernel
