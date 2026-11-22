"""Build the pinned RISC-V code generator with a local macOS MLIR 20 SDK."""
import argparse
import hashlib
import importlib.metadata
import json
from pathlib import Path
import shutil
import subprocess

def distribution(name, subdir):
    return Path(importlib.metadata.distribution(name).locate_file(subdir)).resolve()

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("repo", "mlir", "mlir-lib", "llvm", "out"):
        parser.add_argument("--" + name, type=Path, required=True)
    parser.add_argument("--shared-copy-fix", action="store_true",
                        help="apply the Engram shared async destination dependency patch to the isolated build")
    args = parser.parse_args()
    out = args.out.resolve()
    out.mkdir(exist_ok=True, parents=True)
    source = args.repo.resolve() / "src/target"
    tvm = distribution("tilelang", "tilelang/3rdparty/tvm")
    ffi = distribution("apache-tvm-ffi", "tvm_ffi")
    inc = out / "include/tvm/target"
    inc.mkdir(exist_ok=True, parents=True)
    shutil.copyfile(tvm / "include/tvm/target/target_kind.h", inc / "target_kind.h")
    shutil.copyfile(source / "codegen_riscv.cc", out / "codegen_riscv.cc")
    patch = Path(__file__).with_name("mlir20-host.patch").resolve()
    subprocess.run(["patch", "-f", "-p1", "-i", patch], cwd=out, check=True)
    dependency_patch = Path(__file__).resolve().parents[1]/"outputs/Engram-1900/backend.patch"
    if args.shared_copy_fix:
        subprocess.run(["patch", "-f", str(out/"codegen_riscv.cc"), "-i", dependency_patch], check=True)
    includes = [out / "include", source, args.mlir.resolve() / "include",
                args.llvm.resolve() / "include", tvm / "include",
                tvm / "3rdparty/dmlc-core/include", ffi / "include"]
    flags = ["-std=c++17", "-DTILELANG_ENABLE_RISCV_MLIR=1", "-fPIC", "-Wno-deprecated-declarations"]
    for filename, obj in [(out / "codegen_riscv.cc", "backend.o"), (source / "rt_mod_riscv.cc", "rt.o")]:
        subprocess.run(["clang++", *flags, *["-I" + str(i) for i in includes],
                        "-c", filename, "-o", out / obj], check=True)
    tllib = distribution("tilelang", "tilelang/lib")
    libs = [tllib / "libtvm.dylib", tllib / "libtilelang.dylib", ffi / "lib/libtvm_ffi.dylib",
            args.mlir_lib.resolve(), args.llvm.resolve() / "lib/libLLVM.20.1.dylib"]
    binary = out / "backend.dylib"
    subprocess.run(["clang++", "-shared", out / "backend.o", out / "rt.o", *libs,
                    *["-Wl,-rpath," + str(d) for d in sorted({lib.parent for lib in libs})],
                    "-o", binary], check=True)
    sha = lambda file: hashlib.sha256(file.read_bytes()).hexdigest()
    origin = {"upstream_revision": subprocess.check_output(
        ["git", "-C", args.repo, "rev-parse", "HEAD"], text=True).strip(),
        "source_sha256": sha(source / "codegen_riscv.cc"), "host_patch_sha256": sha(patch),
        "rt_mod_sha256": sha(source / "rt_mod_riscv.cc"),
        "library_sha256": sha(binary), "mlir_library_sha256": sha(args.mlir_lib),
        "tilelang_package": importlib.metadata.version("tilelang"),
        "ffi_package": importlib.metadata.version("apache-tvm-ffi")}
    if args.shared_copy_fix:
        origin["shared_copy_patch_sha256"] = sha(dependency_patch)
    (out / "origin.json").write_text(json.dumps(origin, indent=2) + "\n")

if __name__ == "__main__":
    main()
