"""Compile the fork-specific operation registrations for the macOS TIR survey.

The definitions and call-effect attributes are copied verbatim from the pinned
fork. The optional tile operation builders use the installed TileLang classes.
RISC-V lowering and AME
execution require the project's real backend.
"""
import argparse
import hashlib
import importlib.metadata
import json
from pathlib import Path
import platform
import re
import subprocess

OPS=("shfl_sync","shfl_xor_sync","shfl_up_sync","shfl_down_sync")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo",type=Path,required=True)
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--with-async-copy", metavar="HOST_INCLUDE", type=Path,
                        help="also compile the pinned asynchronous copy registration with build_host_codegen.py's include directory")
    parser.add_argument("--with-wgmma", action="store_true",
                        help="include the pinned WGMMA operation descriptor for source coverage")
    args=parser.parse_args()
    if args.with_wgmma and not args.with_async_copy:
        parser.error("--with-wgmma also needs the host include directory via --with-async-copy")
    if platform.system()!="Darwin":
        parser.error("this entry builds the local macOS frontend plugin")
    out=args.out.resolve()
    out.mkdir(parents=True,exist_ok=True)
    wheel=Path(importlib.metadata.distribution("tilelang").locate_file("tilelang"))
    ffi=Path(importlib.metadata.distribution("apache-tvm-ffi").locate_file("tvm_ffi"))
    tvm=wheel/"3rdparty/tvm"
    src=args.repo/"src/op/builtin.cc"
    text=src.read_text()
    first=text.index("#define TIR_DEFINE_TL_BUILTIN(")
    macro=text[first:text.index("\n\n",first)]
    snippets=[]
    for op in OPS:
        snippets.append(re.search(r"^TIR_DEFINE_TL_BUILTIN\("+op+r"\)[^;]+;",text,re.M).group())
    headers = ""
    extra_link = []
    extra_include = []
    op_sources = {}
    if args.with_async_copy:
        extra_include = ["-I"+str(args.with_async_copy.resolve())]
        source = args.repo/"src/op/copy.cc"
        original = source.read_text()
        begin = original.index('TVM_REGISTER_OP("tl.tileop.async_copy")')
        end = original.index("// Register the tma_copy", begin)
        snippets.append(original[begin:end].strip())
        headers = '#include "src/op/copy.h"\n'
        extra_link = [str(wheel/"lib/libtilelang.dylib")]
        op_sources["tl.tileop.async_copy"] = hashlib.sha256(source.read_bytes()).hexdigest()
    if args.with_wgmma:
        source = args.repo/"src/op/gemm.cc"
        original = source.read_text()
        begin = original.index('TVM_REGISTER_OP("tl.tileop.wgmma_gemm")')
        end = original.index('TVM_REGISTER_OP("tl.tileop.tcgen05_gemm")', begin)
        snippets.append(original[begin:end].strip())
        headers += '#include "src/op/gemm.h"\n'
        op_sources["tl.tileop.wgmma_gemm"] = hashlib.sha256(source.read_bytes()).hexdigest()
    cc=out/"shuffles.cpp"
    cc.write_text('#include <tvm/tir/op.h>\n#include <tvm/tir/op_attr_types.h>\n'
                  +headers+'namespace tvm { namespace tl { using namespace tvm::tir;\n'
                  +macro+"\n"+"\n\n".join(snippets)+"\n}}\n")
    dylib=out/"libpinned_shuffles.dylib"
    subprocess.run(["clang++","-std=c++17","-fPIC","-shared","-fvisibility=hidden",
                    *extra_include,"-I"+str(tvm/"include"),"-I"+str(tvm/"3rdparty/dmlc-core/include"),
                    "-I"+str(ffi/"include"),"-I"+str(wheel),str(cc),*extra_link,str(wheel/"lib/libtvm.dylib"),
                    str(ffi/"lib/libtvm_ffi.dylib"),"-Wl,-rpath,"+str(wheel/"lib"),
                    "-Wl,-rpath,"+str(ffi/"lib"),"-o",dylib],check=True)
    (out/"origin.json").write_text(json.dumps({"operators":list(OPS)+list(op_sources), "additional_sources":op_sources,
          "upstream_cpp_sha256":hashlib.sha256(src.read_bytes()).hexdigest(),
          "plugin_source_sha256":hashlib.sha256(cc.read_bytes()).hexdigest()},indent=2)+"\n")
    print(dylib)


if __name__=="__main__":
    main()
