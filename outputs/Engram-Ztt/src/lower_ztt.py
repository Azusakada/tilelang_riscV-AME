"""Retarget the explicit Buddy FP32 tile operations in an exported LLVM module.

Only contiguous 2x4 and 4x4 tiles within a basic block are supported. Keep
the numeric SSA names so all surrounding TileLang-generated code stays intact.
"""
import argparse
import collections
from pathlib import Path
import re

PREFIX = "llvm.riscv.bosc."
VEC = "<vscale x 32 x float>"
CONFIG = {"msettypei": {32}, "msettilemi": {2, 4}, "msettileni": {4}, "msettileki": {4}}


def translate_function(lines, counts):
    slots, translated, config, values = [], [], {}, {}
    body = "\n".join(lines)
    for line in lines[1:]:
        if line.strip().endswith(":") or re.match(r"^[-.\w]+:", line):
            config, values = {}, {}
        if PREFIX not in line:
            translated.append(line)
            continue
        match = re.fullmatch(r"  (?:(%\d+) = )?call (.+?) @llvm\.riscv\.bosc\.([\w.]+)\((.*)\)", line)
        if not match:
            raise ValueError(f"Unsupported instruction: {line}")
        dst, typ, name, args = match.groups()
        op = name.split(".")[0]
        counts[op] += 1
        if op in CONFIG:
            if op == "msettypei":
                config, values = {}, {}
            if name != op + ".i64" or typ != "i64" or not re.fullmatch("i64 [0-9]+",args):
                raise ValueError(line)
            setting = int(args.split()[1])
            if setting not in CONFIG[op] or len(re.findall(re.escape(dst)+r"(?!\d)",body)) != 1:
                raise ValueError("Invalid setting or observed configuration return: "+line)
            config[op] = setting
            translated.append(f"  {dst} = add i64 0, {setting}")
            continue
        if set(config) != set(CONFIG):
            raise ValueError("Missing tile dimensions: "+line)
        lanes = 4 * config["msettilemi"]
        if name == "msce32.m.nxv32f32.i64" and typ == "void":
            src, target = re.fullmatch(re.escape(VEC)+r" (%\d+), ptr (%\d+), i64 16",args).groups()
            if values.get(src) != lanes:
                raise ValueError(line)
            translated.append(f"  call void @ztt_store{lanes}(ptr {target}, ptr {src})")
            continue
        if not dst or typ != VEC:
            raise ValueError(line)
        slot = "%ztt_scratch_" + dst[1:]
        slots.append(f"  {slot} = alloca [16 x float], align 64")
        translated.append(f"  {dst} = getelementptr [16 x float], ptr {slot}, i64 0, i64 0")
        if name == "mlce32.m.nxv32f32.i64":
            source = re.fullmatch(r"ptr (%\d+), i64 16",args)[1]
            translated.append(f"  call void @ztt_load{lanes}(ptr {dst}, ptr {source})")
        elif name == "mfmul.f.mm.nxv32f32":
            a,b = re.fullmatch(re.escape(VEC)+r" (%\d+), "+re.escape(VEC)+r" (%\d+)",args).groups()
            if any(values.get(v) != lanes for v in (a,b)):
                raise ValueError(line)
            translated.append(f"  call void @ztt_mul(ptr {dst}, ptr {a}, ptr {b})")
        else:
            raise ValueError(line)
        values[dst] = lanes
    return [lines[0], *slots, *translated]


def lower(source, target):
    result, function = [], []
    counts = collections.Counter()
    for line in source.read_text().splitlines():
        if line.startswith("define "):
            function = [line]
        elif function:
            function.append(line)
            if line == "}":
                result.extend(translate_function(function, counts))
                function = []
        elif not (line.startswith("declare ") and PREFIX in line):
            result.append(line)
    if function or not counts["mfmul"] or any(PREFIX in s or VEC in s for s in result):
        raise ValueError("Incomplete module conversion")
    for n in (8,16):
        for action in ("load","store"):
            result.append(f"declare void @ztt_{action}{n}(ptr, ptr)")
    result.append("declare void @ztt_mul(ptr, ptr, ptr)")
    target.write_text("\n".join(result)+"\n")
    print(source, dict(counts))


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("source",type=Path)
    p.add_argument("target",type=Path)
    args=p.parse_args()
    lower(args.source,args.target)
