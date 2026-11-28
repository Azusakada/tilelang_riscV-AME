"""Benchmark both original TileKernels transpose variants against three controls."""
import hashlib
import json
import os
import re
from pathlib import Path
import statistics
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tilelang-ame/coverage/ame'))
from build_guests import compiler_tools
from run_guests import simulate

MODES = ('original', 'scalar', 'transpose_store', 'transpose_load')
OPTIONS = ['--cpu=minor', '--matrix-op-lat=16', '--vector-op-lat=6']


def main(build, blocked=False, single_write=False):
    first = 'blocked_scalar' if blocked else 'single_write' if single_write else 'original'
    modes = (first, *MODES[1:])
    build.mkdir(parents=True, exist_ok=False)
    coverage = ROOT / 'work/ame-coverage'
    config = next(coverage.glob('AME_gem5-*/example/ame_config.py'))
    common = config.parent / 'common'
    gem5 = config.parents[1] / 'build/RISCV/gem5.fast'
    llvm = ROOT / 'work/ir-study/tools/llvm-env'
    run, obj, cc, assemble = compiler_tools(llvm / 'bin', common,
        dict(os.environ, DYLD_LIBRARY_PATH=str(llvm / 'lib')))
    programs = json.loads((ROOT / 'outputs/跨算子优化/范围检查/scan.json').read_text())['programs']
    shared = coverage / 'results/guests-source'
    assemble(HERE / 'transpose.S', build / 'transpose.o')
    report = dict(simulator=config.parents[1].name, gem5_sha256=hashlib.sha256(gem5.read_bytes()).hexdigest(),
                  config=OPTIONS, shape=[2,64,64], modes=modes,
                  columns=['input_case','mode','cycles','ame_status','wrong_elements','input_or_guard_errors'],
                  inputs=['arange / 32 (rounded to target type)', 'distinct raw bit patterns'],
                  timing='one complete invocation, includes datatype programming; excludes ownership and validation',
                  results={})
    for dtype, bits in [('float32',32), ('bfloat16',16)]:
        d = build / dtype
        d.mkdir()
        key, = [k for k,v in programs.items() if any('test_batched_transpose_kernel.py' in t and
                                                     '-'+dtype+'-' in t for t in v['tests'])]
        source = coverage / 'results/backend-with-gates' / key / 'kernel.ll'
        ir = source.read_text()
        assert ir.count('define void @_mlir_ciface_batched_transpose_kernel(')==1
        if single_write:
            # A deliberately narrow control on these two recorded upstream guests.
            # Verify that this loop counter is used only to count iterations.
            uses = [line.strip() for line in ir.splitlines() if re.search(r'%232\b', line)]
            assert uses == ['%232 = phi i64 [ %269, %268 ], [ 0, %230 ]',
                            '%233 = icmp slt i64 %232, 256', '%269 = add i64 %232, 1']
            ir = ir.replace(uses[1], '%233 = icmp slt i64 %232, 1')
        (d / 'original.ll').write_text(ir.replace('@_mlir_ciface_batched_transpose_kernel(', '@original('))
        obj(d / 'original.ll', d / 'original.o')
        cc(HERE / 'driver.c', d / 'driver.o', f'-DELEM_BITS={bits}', *(['-DBLOCKED_CONTROL'] if blocked else []))
        elf = d / 'transpose.elf'
        run(coverage / 'lld-host/bin/ld.lld', '--gc-sections', '-T', common / 'link.ld',
            shared / 'crt.o', shared / 'semihost.o', d / 'driver.o', d / 'original.o',
            build / 'transpose.o', shared / 'tiles.o', '-o', elf)
        runs = []
        for repeat in range(2):
            out = d / str(repeat)
            out.mkdir()
            simulate(gem5, config, OPTIONS, elf, out, timeout=480)
            rows = [list(map(int,line.split())) for line in (out/'guest.bin').read_text().splitlines()]
            print(dtype, repeat, rows, flush=True)
            assert len(rows)==8 and {(r[0],r[1]) for r in rows}=={(s,m) for s in range(2) for m in range(4)}
            assert all(len(r)==6 and r[2]>0 and r[3:]==[0,0,0] for r in rows)
            runs.append(rows)
        means = {mode:statistics.mean(r[2] for rows in runs for r in rows if r[1]==i)
                 for i,mode in enumerate(modes)}
        report['results'][dtype] = dict(program=key, tests=programs[key]['tests'],
            llvm_sha256=hashlib.sha256(source.read_bytes()).hexdigest(), runs=runs, mean_cycles=means,
            saved_percent={mode:{base: round(100*(1-means[mode]/means[base]),2) for base in modes[:2]}
                           for mode in modes[2:]})
    (build/'results.json').write_text(json.dumps(report, indent=2)+'\n')


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('build', type=Path)
    group = parser.add_mutually_exclusive_group()
    group.add_argument('--blocked-control', action='store_true')
    group.add_argument('--single-write-control', action='store_true')
    args = parser.parse_args()
    main(args.build.resolve(), args.blocked_control, args.single_write_control)
