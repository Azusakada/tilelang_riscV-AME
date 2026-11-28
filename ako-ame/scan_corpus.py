"""Compile each distinct TileLang MLIR to a RISC-V object and retain per-item evidence."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

from ame import ROOT, PRE, PIPELINE, prepare_host
from toolchain import paths


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for key in ('scan','corpus','out'):
        parser.add_argument('--'+key,type=Path,required=True)
    parser.add_argument('--jobs',type=int,default=4)
    args=parser.parse_args()
    index=json.loads(args.scan.read_text())
    tools=paths(ROOT)
    env=dict(os.environ)
    loader='DYLD_LIBRARY_PATH' if sys.platform=='darwin' else 'LD_LIBRARY_PATH'
    env[loader]=os.pathsep.join(filter(None,[str(tools['llvm'].parent/'lib'),os.getenv('AME_MLIR_LIB','/private/tmp/engram-mlir-20-lib/lib'),env.get(loader)]))
    def compile_program(key):
        src=args.corpus/key/'structured.mlir'
        if not src.is_file():
            return key,{'status':'missing source'}
        result={'source_sha256':hashlib.sha256(src.read_bytes()).hexdigest()}
        with tempfile.TemporaryDirectory() as tmp:
            d=Path(tmp)
            def run(*cmd):
                return subprocess.run(cmd,env=env,capture_output=True,text=True,check=True)
            try:
                legal=prepare_host(run,tools['mlir'],src,d)
            except subprocess.CalledProcessError as exc:
                return key,dict(result,status='failed',stage='RISC-V legalization',diagnostic=exc.stderr[:1800])
            steps=[('lower',[tools['mlir']/'mlir-opt',legal,'--pass-pipeline=builtin.module('+PIPELINE+')','-o',d/'kernel.mlir']),
                   ('translate',[tools['mlir']/'mlir-translate','--mlir-to-llvmir',d/'kernel.mlir','-o',d/'kernel.ll']),
                   ('object',[tools['llvm']/'llc','-O2','-mtriple=riscv64-unknown-elf','-mattr=+m,+a,+f,+d,+c,+zfh','-target-abi=lp64d','-code-model=medium','-filetype=obj',d/'kernel.ll','-o',d/'kernel.o'])]
            for name,cmd in steps:
                proc=subprocess.run(cmd,env=env,capture_output=True,text=True)
                if proc.returncode:
                    result.update(status='failed',stage=name,diagnostic=proc.stderr[:1800])
                    break
            else:
                result.update(status='compiled',object_sha256=hashlib.sha256((d/'kernel.o').read_bytes()).hexdigest())
        return key,result
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        programs=dict(pool.map(compile_program,sorted(index['programs'])))
    items={}
    for name,row in index['catalog'].items():
        keys=row['associated_programs']
        items[name]={'programs':keys,'ambiguous':row['ambiguous_programs'],'compiled':sum(programs[k]['status']=='compiled' for k in keys),
                     'scope':'static object only' if keys else 'no unambiguous program'}
    summary={'listed':len(items),'programs':len(programs),'compiled':sum(x['status']=='compiled' for x in programs.values()),
             'items_with_mapped_programs':sum(bool(x['programs']) for x in items.values())}
    args.out.write_text(json.dumps({'summary':summary,'pipeline':[PRE,'tilelang-riscv low-precision and math legalization',PIPELINE],'items':items,'programs':programs},indent=2)+'\n')
    print(json.dumps(summary))
if __name__=='__main__':
    main()
