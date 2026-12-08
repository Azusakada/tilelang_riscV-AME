"""Local AKO4ALL-style optimization workspace for handwritten AME kernels."""
import argparse
from contextlib import contextmanager
from collections import Counter
import re
from toolchain import paths, check
import runtime as lab
import hashlib
import json
import math
import os
from pathlib import Path
import shutil
import statistics
import struct
import sys
from datetime import datetime
from tempfile import mkdtemp

from lowering import lower
import ztt_lower
import workspace

PROJECT = Path(__file__).resolve().parent
ROOT = Path(os.environ.get('AME_LAB_ROOT', PROJECT.parent)).resolve()
ARCHIVE = PROJECT/'fixtures'
CONFIG = ['--cpu=minor','--matrix-op-lat=16','--vector-op-lat=6']
PRE='canonicalize,cse,func.func(convert-linalg-to-loops),canonicalize,cse'
PIPELINE='convert-scf-to-cf,expand-strided-metadata,lower-affine,finalize-memref-to-llvm,arith-expand,convert-math-to-libm,convert-math-to-llvm,convert-arith-to-llvm,convert-func-to-llvm,convert-cf-to-llvm,reconcile-unrealized-casts'


# mlir-opt prints a definition's complete signature on one line, even when the
# original had comments, aliases or multiline arguments. Declarations have no body.
FUNCTION_HEADER = re.compile(
    r'^ *func\.func\s+(?:(?P<visibility>private|public|nested)\s+)?@(?P<name>[\w.$-]+)'
    r'\((?P<args>[^\n]*?)\)(?: -> (?P<result>[^\n]*?))?'
    r'(?: attributes \{(?P<attrs>[^\n]*)\})? (?P<body>\{)$', re.M)


def has_c_interface(header):
    return re.search(r'(?:^|, )llvm\.emit_c_interface(?:,|$)', header['attrs'] or '') is not None


def request_entry_interface(parsed, entry):
    for header in FUNCTION_HEADER.finditer(parsed):
        if header['name'] == entry:
            if has_c_interface(header):
                return parsed
            if header['attrs'] is None:
                pos, insertion = header.start('body'), 'attributes {llvm.emit_c_interface} '
            else:
                pos, insertion = header.start('attrs'), 'llvm.emit_c_interface, '
            return parsed[:pos] + insertion + parsed[pos:]
    raise ValueError(f'no func.func definition for fixture entry @{entry}')


def prepare_host(run, mlir, src, folder):
    from riscv_legalize import _legalize_low_precision_conversions_for_riscv, _legalize_unsupported_math_ops_for_riscv
    run(mlir/'mlir-opt',src,'--pass-pipeline=builtin.module('+PRE+')','-o',folder/'loops.mlir')
    loops=(folder/'loops.mlir').read_text()
    (folder/'legal.mlir').write_text(_legalize_unsupported_math_ops_for_riscv(_legalize_low_precision_conversions_for_riscv(loops)))
    return folder/'legal.mlir'


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def evaluate(case, folder, report, data, backend):
    tools=paths(ROOT)
    missing=check(tools)
    if missing:
        raise FileNotFoundError('缺少评测依赖: '+', '.join(missing))
    cfg,gem5,mlir=tools['config'],tools['gem5'],tools['mlir']
    optimizer=Path(os.getenv('AME_NATIVE_OPT',mlir/'mlir-opt')) if backend=='native' else mlir/'mlir-opt'
    translator=Path(os.getenv('AME_NATIVE_TRANSLATE',mlir/'mlir-translate')) if backend=='native' else mlir/'mlir-translate'
    libs=os.getenv('AME_MLIR_LIB',str(mlir.parent/'lib'))
    env=dict(os.environ)
    env['PATH']=os.pathsep.join(filter(None,[str(mlir),env.get('PATH')]))
    loader='DYLD_LIBRARY_PATH' if sys.platform=='darwin' else 'LD_LIBRARY_PATH'
    # ld.lld's own libraries come from a different prefix than llc, and macOS
    # strips DYLD_* variables when exec'ing the system python, so name them here.
    env[loader]=os.pathsep.join(filter(None,[tools['lld_lib'],str(tools['llvm'].parent/'lib'),libs,env.get(loader)]))
    run,obj,c_object,assemble=lab.compiler_tools(tools['llvm'],cfg.parent/'common',env,clang=tools['clang'])
    shared=support=ARCHIVE
    libc=tools['libc']
    manifest=json.loads((data/'fixture.json').read_text())
    outputs=manifest['outputs']
    plugins=['--load-pass-plugin='+p for p in manifest.get('plugins',[])] if backend=='native' else []
    dialects=['--load-dialect-plugin='+p for p in manifest.get('dialect_plugins',[])] if backend=='native' else []
    report.update(gem5_sha256=digest(gem5),config_sha256=digest(cfg),simulator_options=CONFIG,
                  timing='guest rdcycle per complete call; score is sum over inputs per repeat',seeds=manifest.get('seeds'),variants={})
    variants=['baseline','candidate']
    reference=data/'reference.c'
    if reference.is_file():
        variants.append('reference')
    for variant in variants:
        d=folder/variant
        row={'cycles':[]}
        report['variants'][variant]=row
        asm=''
        inline_instructions=[]
        if variant=='reference':
            d.mkdir()
            shutil.copyfile(reference,d/'reference.c')
            row['c_sha256']=digest(d/'reference.c')
            c_object(d/'reference.c',d/'kernel.o')
            (d/'tiles.s').write_text('')
            assemble(d/'tiles.s',d/'leaf.o')
        else:
            src=d/'full.mlir'
            row['mlir_sha256']=digest(src)
            report['stage']=variant+': parse and lower'
            run(optimizer,*dialects,'--allow-unregistered-dialect',src,'-o',d/'parsed.mlir')
            parsed=(d/'parsed.mlir').read_text()
            if 'entry' in manifest:
                parsed=request_entry_interface(parsed,manifest['entry'])
            row['static_operations']=dict(Counter(re.findall(r'\b(?:scf\.(?:for|parallel|if)|memref\.(?:load|store|copy)|(?:bosc_ame|ame)\.[\w.]+)(?=\b)',parsed)))
            if backend=='engram':
                host,asm=lower(parsed if 'entry' in manifest else src.read_text(),case,lab.host_lower)
                if '"ame.' in host:
                    # Lower tile helpers before mlir-opt parses anything: parsing
                    # renumbers SSA values, which would erase the %group<N> names
                    # that pin a helper's physical matrix registers.
                    host,extra=ztt_lower.lower(host)
                    asm+='\n'+extra
                    tmp=d/'mixed.mlir'
                    tmp.write_text(host)
                    run(mlir/'mlir-opt','--allow-unregistered-dialect',tmp,'-o',d/'mixed-parsed.mlir')
                    host=(d/'mixed-parsed.mlir').read_text()
            elif backend=='ztt':
                host,asm=ztt_lower.lower(parsed)
            elif backend=='native':
                host,asm=parsed,''
            else:
                raise ValueError('unknown MLIR backend: '+backend)
            (d/'host.mlir').write_text(host)
            (d/'tiles.s').write_text(asm)
            assemble(d/'tiles.s',d/'leaf.o')
            pipeline=manifest.get('pipeline',PIPELINE) if backend=='native' else PIPELINE
            input_mlir=d/'host.mlir' if backend=='native' else prepare_host(run,mlir,d/'host.mlir',d)
            run(optimizer,*plugins,*dialects,input_mlir,'--pass-pipeline=builtin.module('+pipeline+')','-o',d/'llvm.mlir')
            use_inliner = backend != 'native' and 'ame.inline' in parsed and 'llvm.always_inline' in host
            ir = d/('before-inline.ll' if use_inliner else 'kernel.ll')
            run(translator,'--mlir-to-llvmir',d/'llvm.mlir','-o',ir)
            if use_inliner:
                # llc -O2 runs code generation, so run the LLVM IR inliner first.
                run(mlir/'opt','-passes=always-inline','-S',ir,'-o',d/'kernel.ll')
                inline_instructions = ztt_lower.inline_mnemonics((d/'kernel.ll').read_text())
            target_flags=json.loads((data/'fixture.json').read_text()).get('llc_args',[]) if backend=='native' else []
            obj(d/'kernel.ll',d/'kernel.o',target_flags)
        driver=data/'driver.o'
        if (data/'driver.c').exists():
            driver=d/'driver.o'
            c_object(data/'driver.c',driver)
        inputs=[data/'inputs.o'] if (data/'inputs.o').exists() else []
        if variant!='reference' and re.search(r'@tilelang_riscv_(f[48]|f32_to_f[48])', (d/'kernel.ll').read_text()):
            c_object(shared/'low_precision.c',d/'low_precision.o')
            inputs.append(d/'low_precision.o')
        row['emitted_tile_instructions']=re.findall(r'# ([\w.]+)$',asm,re.M) + inline_instructions
        if asm.strip():
            row['tile_assembly']='tiles.s'
        elf=d/'kernel.elf'
        run(tools['lld'],'--gc-sections','-T',tools['link'],shared/'crt.o',shared/'semihost.o',
            driver,*inputs,support/'tiles.o',shared/'rsqrt.o',d/'kernel.o',d/'leaf.o',
            support/'bf.o',support/'frame.o',libc/'libm.a',libc/'libc.a','-o',elf)
        row['elf_sha256']=digest(elf)
        report['stage']=variant+': gem5 and numerical check'
        for i in range(2):
            dst=d/str(i)
            dst.mkdir()
            read_warnings = lab.simulate(gem5,cfg,CONFIG,elf,dst)
            row.setdefault('bad_address_read_warnings_per_repeat', []).append(read_warnings)
            stats=(dst/'m5'/'stats.txt').read_text()
            counters=dict(re.findall(r'^system\.cpu\.commitStats0\.committedInstType::(Matrix(?:Mov|OP)?)\s+(\d+)',stats,re.M))
            if counters:
                row.setdefault('simulator_matrix_counters',[]).append({k:int(v) for k,v in counters.items()})
            payload=(dst/'guest.bin').read_bytes()
            pos=0
            per_seed=[]
            for seed in manifest.get('seeds',[None]):
                refdir=data/str(seed) if seed is not None else data
                cycles,status,guards=struct.unpack_from('<3Q',payload,pos)
                pos+=24
                if cycles<=0 or status!=0 or guards!=1:
                    raise ValueError(f'guest status={status}, guards={guards}, cycles={cycles}')
                for output in outputs:
                    size=math.prod(output['shape'])*lab.element_size(output['dtype'])
                    actual=payload[pos:pos+size]
                    expected=(refdir/(output['name']+'.torch')).read_bytes()
                    if len(actual)!=size or len(expected)!=size:
                        raise ValueError('output size mismatch: '+output['name'])
                    mismatches=lab.output_errors(actual,expected,output)
                    if i==0:
                        row.setdefault('output_checks',[]).append({
                            'seed':seed,'name':output['name'],'dtype':output['dtype'],'elements':math.prod(output['shape']),
                            'mismatches':mismatches,'reference_sha256':hashlib.sha256(expected).hexdigest(),
                            'actual_sha256':hashlib.sha256(actual).hexdigest()})
                    if mismatches:
                        row.update(correct=False,failed_output=output['name'],mismatches=mismatches)
                        raise ValueError(f"{output['name']}: {mismatches} mismatched elements")
                    pos+=size
                per_seed.append(cycles)
            if pos!=len(payload):
                raise ValueError('trailing output bytes')
            row.setdefault('cycles_per_input',[]).append(per_seed)
            row['cycles'].append(sum(per_seed))
        row['correct']=True
    b,c=(statistics.median(report['variants'][name]['cycles']) for name in ('baseline','candidate'))
    if 'reference' in report['variants']:
        reference_cycles=statistics.median(report['variants']['reference']['cycles'])
        report['saved_vs_reference_c_percent']=round(100*(1-c/reference_cycles),3)
    report.update(stage='complete',status='improved' if c<b else 'regression' if c>b else 'unchanged',saved_percent=round(100*(1-c/b),3))


@contextmanager
def build_log(path):
    """Capture child tool diagnostics; keep stdout available for result JSON."""
    sys.stdout.flush()
    sys.stderr.flush()
    with path.open('w') as stream:
        saved=[os.dup(fd) for fd in (1,2)]
        try:
            for fd in (1,2):
                os.dup2(stream.fileno(),fd)
            yield
        finally:
            sys.stdout.flush()
            sys.stderr.flush()
            for fd,original in zip((1,2),saved):
                os.dup2(original,fd)
                os.close(original)


def main():
    cli=argparse.ArgumentParser()
    commands=cli.add_subparsers(dest='action',required=True)
    init=commands.add_parser('init')
    init.add_argument('case',help='installed case name or trusted fixture directory')
    init.add_argument('workspace',type=Path)
    bench=commands.add_parser('bench')
    bench.add_argument('workspace',type=Path)
    bench.add_argument('--hypothesis',required=True)
    bench.add_argument('--ako-metrics',action='store_true',help='输出 AKO4ALL 兼容的摘要，周期为单位')
    best=commands.add_parser('best', help='列出已验证最佳版本与源码快照')
    best.add_argument('workspace',type=Path)
    commands.add_parser('list',help='列出已接入评测入口的算子')
    commands.add_parser('doctor',help='检查本机 gem5 和编译环境')
    args=cli.parse_args()
    if args.action=='list':
        print('\n'.join(sorted(workspace.catalog())))
        return 0
    if args.action=='doctor':
        missing=check(paths(ROOT))
        print(json.dumps({'missing':missing},ensure_ascii=False))
        return int(bool(missing))
    w=args.workspace.resolve()
    if args.action=='best':
        meta=json.loads((w/'case.json').read_text())
        rows=[]
        expected=None
        data_dir=Path(meta.get('data_dir',ARCHIVE/meta['case']))
        signature=workspace.fixture_signature(data_dir)
        for result in sorted((w/'rounds').glob('*/result.json'),reverse=True):
            data=json.loads(result.read_text())
            variants=data.get('variants',{})
            if not variants.get('baseline',{}).get('correct'):
                continue
            if data['case']!=meta['case'] or variants['baseline']['mlir_sha256']!=meta['baseline_sha256']:
                continue
            if 'fixture_sha256' in data and data['fixture_sha256']!=signature:
                continue
            context=(data.get('fixture_sha256'),data['gem5_sha256'],data.get('config_sha256'),data['simulator_options'],variants['baseline']['elf_sha256'])
            if expected is None:
                expected=context
            if context!=expected:
                continue
            for name,row in variants.items():
                if name=='candidate' and data.get('status')=='failed':
                    continue
                if name in ('baseline','candidate') and row.get('correct'):
                    rows.append((statistics.median(row['cycles']),str(result.parent/name/'full.mlir')))
        if not rows:
            cli.error('还没有完成且通过数值验证的对照轮次')
        fastest,path=min(rows)
        print(json.dumps({'cycles':fastest,'source':path},ensure_ascii=False))
        return 0
    if args.action=='init':
        print(workspace.init(args.case,w))
        return 0
    meta=json.loads((w/'case.json').read_text())
    case=meta['case']
    data=Path(meta['data_dir']) if 'data_dir' in meta else ARCHIVE/case
    src=workspace.source_path(data)
    backend=meta.get('backend','engram')
    folder=Path(mkdtemp(prefix=datetime.now().strftime('%Y%m%d-%H%M%S-'),dir=w/'rounds'))
    report=dict(case=case,backend=backend,hypothesis=args.hypothesis,stage='snapshot',directory=str(folder))
    try:
        report['fixture_sha256']=workspace.fixture_signature(data)
        if meta.get('fixture_sha256',report['fixture_sha256'])!=report['fixture_sha256']:
            raise ValueError('fixture changed; initialize a new workspace for comparable measurements')
        for variant,path in [('baseline',src),('candidate',workspace.candidate_path(w))]:
            (folder/variant).mkdir()
            shutil.copyfile(path,folder/variant/'full.mlir')
        if digest(folder/'baseline/full.mlir')!=meta['baseline_sha256']:
            raise ValueError('baseline changed since workspace initialization')
        with build_log(folder/'build.log'):
            evaluate(case,folder,report,data,backend)
    except Exception as exc:
        report.update(status='failed',error=str(exc))
    (folder/'result.json').write_text(json.dumps(report,indent=2)+'\n')
    if (w/'ITERATIONS.md').is_file():
        with (w/'ITERATIONS.md').open('a') as log:
            log.write(f"\n- {folder.name} · {args.hypothesis} · {report['status']} · {report.get('saved_percent','—')}% · trajectory/{folder.name}/result.json\n")
    if args.ako_metrics:
        cand=report.get('variants',{}).get('candidate',{})
        print(f"COMPILED={bool(cand.get('elf_sha256'))} CORRECT={cand.get('correct',False)}",file=sys.stderr)
        if cand.get('correct') and report['status']!='failed':
            med=statistics.median(cand['cycles'])
            base=statistics.median(report['variants']['baseline']['cycles'])
            print(f"RUNTIME={med} cycles SPEEDUP={base/med:.6f}",file=sys.stderr)
    print(json.dumps(report,ensure_ascii=False))
    return int(report['status']=='failed')


if __name__=='__main__':
    sys.exit(main())
