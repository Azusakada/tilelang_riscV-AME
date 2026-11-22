"""Execute the archived gate IR on the host and watch the first bad output's operands."""
import argparse
import ctypes as C
import hashlib
import json
import math
import platform
import re
import struct
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCES = ROOT / "outputs/Engram-1900/results"
PASSES = ("convert-linalg-to-loops", "arith-expand", "convert-math-to-llvm",
          "expand-strided-metadata", "lower-affine", "convert-scf-to-cf",
          "convert-cf-to-llvm", "convert-arith-to-llvm", "convert-func-to-llvm",
          "finalize-memref-to-llvm", "reconcile-unrealized-casts")
# These SSA names and scratch shapes describe exactly this pair of captured modules.
PIN = {"original": "31f4e9726d2ec949828d1eb6d047de025ce27c3b65193284f606921144bcfd25",
       "patched": "4bd3bc88bdb9dcbe86edda612e4ba906b9c4a9947cf85b3de18cad6cdb2faa95"}
PROBE = """
#include <stdint.h>
int64_t used, lines[256], bits[256];
void engram_watch(int64_t line, int64_t head, int64_t pos, int64_t row,
                  int64_t column, int64_t bf16) {
  if (head || pos || row || column != 8) return;
  if (used >= 256) __builtin_trap();
  lines[used] = line;
  bits[used++] = bf16;
}
"""


def instrument(source):
    lines = source.splitlines()
    sites = {}
    for buffer, kind in [("%alloca_22", "x"), ("%alloca_21", "kv"), ("%arg4", "y")]:
        for operation in (("store",) if kind == "y" else ("load", "store")):
            pattern = (r"(%\w+) = memref.load " if operation == "load" else
                       r"memref.store (%\w+), ") + buffer + r"\[([^\]]+)\]"
            # Last accesses to each scratch buffer are in the output/prefetch region.
            matches = [(i, m) for i, line in enumerate(lines)
                       for m in [re.search(pattern, line)] if m]
            i, match = matches[-1]
            dims = match[2].split(", ")
            row = dims[0] if kind == "kv" else "%c0"
            if kind == "y" and dims[:2] != ["%arg10", "%arg9"]:
                raise ValueError("unexpected output layout")
            sites[i+1] = dict(event=operation+"_"+kind, source=lines[i].strip())
            lines[i] += (f"\n%watch_line_{i} = arith.constant {i+1} : index"
                         f"\n%watch_bits_{i} = arith.bitcast {match[1]} : bf16 to i16"
                         f"\n%watch_wide_{i} = arith.extui %watch_bits_{i} : i16 to i64"
                         f"\nfunc.call @engram_watch(%watch_line_{i}, %arg9, %arg10, {row}, "
                         f"{dims[-1]}, %watch_wide_{i}) : (index,index,index,index,index,i64) -> ()")
    lines.insert(1, "func.func private @engram_watch(index,index,index,index,index,i64)")
    return "\n".join(lines)+"\n", sites


def compile_kernel(source, directory, args, with_probe=False):
    dialect = directory / "kernel.llvm.mlir"
    llvm = directory / "kernel.ll"
    library = directory / "kernel.so"
    subprocess.run([args.mlir_opt, source, *["--"+p for p in PASSES], "-o", dialect], check=True)
    subprocess.run([args.mlir_translate, dialect, "--mlir-to-llvmir", "-o", llvm], check=True)
    files = [llvm]
    if with_probe:
        probe = directory / "watch.c"
        probe.write_text(PROBE)
        files.append(probe)
    subprocess.run([args.clang, "-shared", "-fPIC", "-O2", "-ffp-contract=off",
                    "-Wno-override-module", *files, "-lm", "-o", library], check=True)
    return C.CDLL(str(library))


def bf16(bits):
    return struct.unpack("<f", struct.pack("<I", bits << 16))[0]


def run_case(lib, n):
    large, small = (n,4,512), (n,4)
    args, types, buffers = [], [], []
    def tensor(shape, ctype, values):
        data = (ctype * math.prod(shape))(*values)
        buffers.append(data)
        args.extend([C.addressof(data), C.addressof(data), 0, *shape,
                     *(math.prod(shape[i+1:]) for i in range(len(shape)))])
        types.extend([C.c_void_p, C.c_void_p] + [C.c_int64]*(2*len(shape)+1))
        return data

    # x[p] = p+1, k = 1, v = 0, w = 1. Read the actual bit representation of x.
    xs = [struct.unpack("<I",struct.pack("<f", 1.+p))[0] >> 16 for p in range(n)]
    tensor(large, C.c_uint16, [v for v in xs for _ in range(2048)])
    tensor(large, C.c_uint16, [0x3f80] * math.prod(large))
    tensor((n,512), C.c_uint16, [0] * (n*512))
    tensor((4,512), C.c_float, [1.]*2048)
    y = tensor(large, C.c_uint16, [0x7fc0]*math.prod(large))
    aux = [tensor(small, C.c_float, [math.nan]*(4*n)) for _ in range(4)]
    fn = lib.engram_gate_fwd_kernel
    fn.argtypes, fn.restype = types, None
    fn(*args)
    results = {}
    for i, (name, values) in enumerate(zip(("y","dot","gate","rx","rk"), (y,*aux))):
        bad = []
        for j, value in enumerate(values):
            pos = j // (2048 if i==0 else 4)
            x = pos + 1.
            rx, rk = 1/math.sqrt(x*x+1e-6), 1/math.sqrt(1+1e-6)
            ref = (x, 512*x, 1/(1+math.exp(-math.sqrt(512*x*rx*rk*.75))), rx,rk)[i]
            actual = bf16(value) if i==0 else value
            if not math.isfinite(actual) or abs(actual-ref) > (0 if i==0 else 2e-5 + 1e-4*abs(ref)):
                bad.append((j, actual, ref))
        entry = dict(elements=len(values), mismatches=len(bad))
        if bad:
            index, actual, ref = bad[0]
            coords = [index//2048, index%2048//512, index%512] if i==0 else [index//4, index%4]
            entry["first"] = dict(index=coords, actual=actual if math.isfinite(actual) else str(actual), expected=ref)
        results[name] = entry
    return results, b"".join(bytes(v) for v in (y,*aux))


def investigate(args, base):
    result = {"host":platform.machine()+"-"+platform.system(),
              "mlir":subprocess.check_output([args.mlir_opt, "--version"], text=True).strip(),
              "coordinate":[0,0,8], "variants":{}}
    for variant in PIN:
        file = SOURCES / variant / "h4-d512.canonical.mlir"
        if hashlib.sha256(file.read_bytes()).hexdigest()!=PIN[variant]:
            raise ValueError(f"Watchpoints need review for {file}")
        work = base / variant
        work.mkdir()
        lib = compile_kernel(file, work, args)
        watched = work / "watched"
        watched.mkdir()
        ir, sites = instrument(file.read_text())
        source = watched / "probe.mlir"
        source.write_text(ir)
        watch = compile_kernel(source, watched, args, True)
        counter = C.c_int64.in_dll(watch,"used")
        lines = (C.c_int64*256).in_dll(watch,"lines")
        bits = (C.c_int64*256).in_dll(watch,"bits")
        variant_result = {"source_sha256":PIN[variant], "watch_sites":sites, "sizes":{}}
        result["variants"][variant] = variant_result
        for n in (1,2,3):
            plain, output = run_case(lib,n)
            counter.value = 0
            _, instrumented = run_case(watch,n)
            if output!=instrumented:
                raise ValueError(f"probe changed {variant} output at n={n}")
            events = [dict(line=lines[i],event=sites[lines[i]]["event"],value=bf16(bits[i]))
                      for i in range(counter.value)]
            numerics = sum(field["mismatches"] for field in plain.values())
            if (numerics==0)!=(variant=="patched" or n==1):
                raise ValueError((variant,n,plain))
            reads = {e["event"]:e["value"] for e in events if e["event"] in ("load_x","load_kv","store_y")}
            expected = (2.,1.,3.) if variant=="original" and n>1 else (1.,0.,1.)
            if tuple(reads[k] for k in ("load_x","load_kv","store_y")) != expected:
                raise ValueError((variant,n,reads))
            # Observe global event order across both producers and both consumers.
            if n>1:
                for buf in ("x","kv"):
                    sequence = [e["event"] for e in events]
                    r, w = sequence.index("load_"+buf), sequence.index("store_"+buf)
                    if (w<r)!=(variant=="original"):
                        raise ValueError((variant,n,buf,events))
            variant_result["sizes"][n] = {"outputs":plain, "unchanged_by_probe":True,
                                          "events":events}
    return result


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--mlir-opt", default="mlir-opt")
    parser.add_argument("--mlir-translate", default="mlir-translate")
    parser.add_argument("--clang", default="clang")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as temp:
        evidence = investigate(args,Path(temp))
    serialized = json.dumps(evidence, indent=2, allow_nan=False)+"\n"
    if args.output:
        args.output.write_text(serialized)
    else:
        print(serialized,end="")
