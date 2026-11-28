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
FORMATS={'uint32':'I','int32':'i','int8':'b','uint8':'B','int16':'h','uint16':'H','int64':'q','uint64':'Q','float64':'d','float16':'e','float32':'f','bfloat16':'H'}

def element_size(dtype):
    return struct.calcsize('<'+FORMATS[dtype])

def values(raw,dtype):
    if dtype!="bfloat16":return [v for v, in struct.iter_unpack("<"+FORMATS[dtype],raw)]
    return [struct.unpack("<f",b"\x00\x00"+v)[0] for v, in struct.iter_unpack("<2s",raw)]

def rounded(f):return struct.unpack("<f",struct.pack("<f",f))[0]

def errors(lhs,rhs,atol,rtol):
    return sum(not math.isfinite(x) or not math.isfinite(y) or
               abs(x-y)>atol+rtol*abs(y) for x,y in zip(lhs,rhs))
def simulate(gem5,config,cfg,elf,d,timeout=1200):
    # Filename lengths in the semihosted argv affect the guest stack address.
    # Give every variant equal-length guest arguments, independent of --out.
    with tempfile.TemporaryDirectory(prefix="tl-ame-") as tmp:
        stage = Path(tmp).resolve()
        image = stage/"program.elf"
        output = stage/"guest.bin"
        image.symlink_to(elf.resolve())
        cmd = [gem5.resolve(), "-d", d/"m5", config.resolve(), *cfg,
               "--cmd="+shlex.join([str(image), str(output)])]
        with (d/"gem5.log").open("w") as log, subprocess.Popen(
                cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True) as sim:
            watchdog = threading.Timer(timeout, sim.kill)
            watchdog.start()
            try:
                for line in sim.stdout:
                    log.write(line)
                    if "badaddr_responder accessed" in line or log.tell() > 4_000_000:
                        sim.kill()
                        raise ValueError("unexpected simulator memory access or excessive logging: "+line.strip())
                if sim.wait() != 0:
                    raise ValueError(f"gem5 exited with {sim.returncode}")
            finally:
                watchdog.cancel()
        shutil.move(output, d/"guest.bin")
def compiler_tools(llvm, common, env):
    def run(*cmd, **kwargs): return subprocess.run(cmd,check=True,env=env,**kwargs)
    flags=['--target=riscv64-unknown-elf','-march=rv64gc_zfh','-mabi=lp64d','-O2',
           '-ffreestanding','-mcmodel=medany','-ffp-contract=off','-fno-vectorize','-fno-slp-vectorize',
           '-ffunction-sections','-fdata-sections','-I'+str(common/'include')]
    def object_from_ir(src,obj,options=()):
        run(llvm/'llc','-O2','-mtriple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh','-target-abi=lp64d',
            '-code-model=medium',*options,'-filetype=obj',src,'-o',obj)
    def c_object(src,obj,*more,backend=()):
        ir=obj.with_suffix('.ll')
        run('clang',*flags,*more,'-S','-emit-llvm',src,'-o',ir)
        object_from_ir(ir,obj,backend)
    def assemble(src,obj):
        asm=obj.with_suffix('.pre.s')
        run('clang','-E','-P','-x','assembler-with-cpp',src,'-o',asm)
        run(llvm/'llvm-mc','-triple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh',
            '-target-abi=lp64d','-filetype=obj',asm,'-o',obj)
    return run,object_from_ir,c_object,assemble
