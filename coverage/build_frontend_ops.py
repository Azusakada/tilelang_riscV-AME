"""Compile the four fork-specific shuffle registrations for the macOS TIR survey.

The definitions and call-effect attributes are copied verbatim from the pinned
fork. This loads TIR operation descriptors only. RISC-V lowering and AME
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
    args=parser.parse_args()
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
    cc=out/"shuffles.cpp"
    cc.write_text('#include <tvm/tir/op.h>\n#include <tvm/tir/op_attr_types.h>\n'
                  'namespace tvm { namespace tl { using namespace tvm::tir;\n'
                  +macro+"\n"+"\n\n".join(snippets)+"\n}}\n")
    dylib=out/"libpinned_shuffles.dylib"
    subprocess.run(["clang++","-std=c++17","-fPIC","-shared","-fvisibility=hidden",
                    "-I"+str(tvm/"include"),"-I"+str(tvm/"3rdparty/dmlc-core/include"),
                    "-I"+str(ffi/"include"),str(cc),str(wheel/"lib/libtvm.dylib"),
                    str(ffi/"lib/libtvm_ffi.dylib"),"-Wl,-rpath,"+str(wheel/"lib"),
                    "-Wl,-rpath,"+str(ffi/"lib"),"-o",dylib],check=True)
    (out/"origin.json").write_text(json.dumps({"operators":OPS,
          "upstream_cpp_sha256":hashlib.sha256(src.read_bytes()).hexdigest(),
          "plugin_source_sha256":hashlib.sha256(cc.read_bytes()).hexdigest()},indent=2)+"\n")
    print(dylib)


if __name__=="__main__":
    main()
