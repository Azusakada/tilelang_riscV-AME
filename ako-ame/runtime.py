"""Local gem5 evaluator support; derived from the existing Engram test harness."""
import math
import re
import struct
import shlex
import subprocess
import threading
import shutil
import tempfile
from pathlib import Path
from lowering import VIEW

def host_lower(text):
    """Use shared fixed-tile leaf functions; lower the entire surrounding MLIR normally."""
    def lower(m):
        name, args = m.group(1,2)
        params = re.findall(r"(%\w+): (memref<4x4xf32(?:, strided<\[4, 1\], offset: \?>)?>)",args)
        assert len(params)==(3 if name=="single" else 5)
        target="tl_tile_mul" if name=="single" else "chain_product"
        arity=", ".join(["index"]*len(params))
        fn=[f"  func.func private @{target}({arity})", f"  func.func private @{name}({args}) {{"]
        for var,typ in params:
            fn.append(f"    {var}_base = memref.extract_aligned_pointer_as_index {var} : {typ} -> index")
            if typ==VIEW:
                fn.extend([f"    %basebuf, %off, %sizes:2, %strides:2 = memref.extract_strided_metadata {var} : {typ} -> memref<f32>, index, index, index, index, index",
                           "    %four_bytes = arith.constant 4 : index",
                           "    %delta = arith.muli %off, %four_bytes : index",
                           f"    {var}_addr = arith.addi {var}_base, %delta : index"])
        # tl_tile_mul uses (output, left, right); chain_product uses MLIR operand order.
        ordered=[params[2],params[0],params[1]] if name=="single" else params
        values=", ".join(v+("_addr" if t==VIEW else "_base") for v,t in ordered)
        fn.extend([f"    func.call @{target}({values}) : ({arity}) -> ()","    return","  }"])
        return "\n".join(fn)
    return re.sub(r"  func.func (?:private )?@(single|product)\((.*?)\) \{\n.*?\n  \}",lower,text,flags=re.S)


FORMATS = {
    'int8': 'b', 'uint8': 'B', 'int16': 'h', 'uint16': 'H', 'int32': 'i',
    'uint32': 'I', 'int64': 'q', 'uint64': 'Q', 'bool': '?', 'float16': 'e',
    'float32': 'f', 'float64': 'd', 'bfloat16': 'H', 'float8_e4m3fn': 'B',
    'float8_e4m3fnuz': 'B', 'float8_e5m2': 'B', 'float4_e2m1fn': 'B',
}


def element_size(dtype):
    return struct.calcsize('<' + FORMATS[dtype])


def _e4m3(raw, bias, fnuz):
    if (fnuz and raw == 0x80) or (not fnuz and (raw & 0x7f) == 0x7f):
        return math.nan
    exponent, mantissa = (raw >> 3) & 15, raw & 7
    magnitude = math.ldexp(mantissa if exponent == 0 else 8 + mantissa,
                           max(exponent, 1) - bias - 3)
    return -magnitude if raw & 0x80 else magnitude


# E5M2 has the binary16 sign, exponent and top two fraction bits.
_BYTE_FLOATS = {
    'float8_e4m3fn': tuple(_e4m3(b, 7, False) for b in range(256)),
    'float8_e4m3fnuz': tuple(_e4m3(b, 8, True) for b in range(256)),
    'float8_e5m2': tuple(struct.unpack('<e', bytes((0, b)))[0] for b in range(256)),
    'float4_e2m1fn': tuple((-1 if b & 8 else 1) * (0., .5, 1., 1.5, 2., 3., 4., 6.)[b & 7]
                           for b in range(256)),
}


def values(raw, dtype):
    if dtype in _BYTE_FLOATS:
        table = _BYTE_FLOATS[dtype]
        return [table[b] for b in raw]
    if dtype == 'bfloat16':
        return [struct.unpack('<f', b'\x00\x00' + v)[0] for v, in struct.iter_unpack('<2s', raw)]
    return [v for v, in struct.iter_unpack('<' + FORMATS[dtype], raw)]


def rounded(f):return struct.unpack("<f",struct.pack("<f",f))[0]


def errors(lhs, rhs, atol, rtol, *, match_nonfinite=False):
    bad = abs(len(lhs) - len(rhs))
    for actual, expected in zip(lhs, rhs):
        if math.isfinite(actual) and math.isfinite(expected):
            bad += abs(actual - expected) > atol + rtol * abs(expected)
        elif not (match_nonfinite and (actual == expected or
                                       (math.isnan(actual) and math.isnan(expected)))):
            bad += 1
    return bad


def output_errors(actual, expected, output):
    """Count element mismatches in two size-checked guest/reference payloads."""
    dtype = output['dtype']
    if output.get('compare') == 'bits' or dtype == 'bool' or dtype.startswith(('int', 'uint')):
        width = element_size(dtype)
        return sum(actual[j:j+width] != expected[j:j+width] for j in range(0, len(actual), width))
    return errors(values(actual, dtype), values(expected, dtype), output['atol'], output['rtol'],
                  match_nonfinite=dtype in _BYTE_FLOATS)


def simulate(gem5,config,cfg,elf,d,timeout=1200):
    # Filename lengths in the semihosted argv affect the guest stack address.
    # Give every variant equal-length guest arguments, independent of --out.
    # /tmp matches the SG2044 argv lengths (32/30 bytes). Keep the /tmp
    # spelling: resolving it on macOS adds /private to guest argv.
    with tempfile.TemporaryDirectory(prefix="tl-ame-", dir="/tmp") as tmp:
        stage = Path(tmp)
        image = stage/"program.elf"
        output = stage/"guest.bin"
        image.symlink_to(elf.resolve())
        cmd = [gem5.resolve(), "-d", d/"m5", config.resolve(), *cfg,
               "--cmd="+shlex.join([str(image), str(output)])]
        with (d/"gem5.log").open("w") as log, subprocess.Popen(
                cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True) as sim:
            watchdog = threading.Timer(timeout, sim.kill)
            watchdog.start()
            read_warnings = 0
            try:
                for line in sim.stdout:
                    log.write(line)
                    # MinorCPU can discard a speculative read after the bus reports it.
                    if "badaddr_responder accessed by read to address " in line:
                        read_warnings += 1
                    elif "badaddr_responder accessed" in line:
                        sim.kill()
                        raise ValueError("unexpected simulator memory access: "+line.strip())
                    if log.tell() > 4_000_000:
                        sim.kill()
                        raise ValueError("gem5 log exceeded 4 MB")
                if sim.wait() != 0:
                    raise ValueError(f"gem5 exited with {sim.returncode}")
            finally:
                watchdog.cancel()
        shutil.move(output, d/"guest.bin")
        return read_warnings
def compiler_tools(llvm, common, env, *, clang="clang"):
    def run(*cmd, **kwargs): return subprocess.run(cmd,check=True,env=env,**kwargs)
    flags=['--target=riscv64-unknown-elf','-march=rv64gc_zfh','-mabi=lp64d','-O2',
           '-ffreestanding','-mcmodel=medany','-ffp-contract=off','-fno-vectorize','-fno-slp-vectorize',
           '-ffunction-sections','-fdata-sections','-I'+str(common/'include')]
    def object_from_ir(src,obj,options=()):
        run(llvm/'llc','-O2','-mtriple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh','-target-abi=lp64d',
            '-code-model=medium',*options,'-filetype=obj',src,'-o',obj)
    def c_object(src,obj,*more,backend=()):
        ir=obj.with_suffix('.ll')
        run(clang,*flags,*more,'-S','-emit-llvm',src,'-o',ir)
        object_from_ir(ir,obj,backend)
    def assemble(src,obj):
        asm=obj.with_suffix('.pre.s')
        run(clang,'-E','-P','-x','assembler-with-cpp',src,'-o',asm)
        run(llvm/'llvm-mc','-triple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh',
            '-target-abi=lp64d','-filetype=obj',asm,'-o',obj)
    return run,object_from_ir,c_object,assemble
