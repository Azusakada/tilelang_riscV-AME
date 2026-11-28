"""Resolve host tools independently of the location of a student's checkout."""
import os
from pathlib import Path
import shutil


def pick(name, local=None, command=None):
    explicit=os.getenv(name)
    if explicit:
        return Path(explicit).expanduser().resolve()
    if local and local.exists():
        return local
    found=shutil.which(command) if command else None
    return Path(found) if found else (local or Path('/missing')/name)


def paths(root):
    cov=root/'work/ame-coverage'
    config=next(iter(sorted(cov.glob('AME_gem5-*/example/ame_config.py'))),cov/'AME_gem5/example/ame_config.py')
    cfg=pick('AME_GEM5_CONFIG',config)
    llvm=pick('AME_LLVM_BIN',root/'work/ir-study/tools/llvm-env/bin')
    if not llvm.is_dir() and not os.getenv('AME_LLVM_BIN') and shutil.which('llc'):
        llvm=Path(shutil.which('llc')).parent
    mlir=pick('AME_MLIR_BIN',Path('/private/tmp/engram-mlir-20-bin/bin'))
    if not mlir.is_dir() and not os.getenv('AME_MLIR_BIN') and shutil.which('mlir-opt'):
        mlir=Path(shutil.which('mlir-opt')).parent
    return dict(config=cfg,gem5=pick('AME_GEM5',cfg.parents[1]/'build/RISCV/gem5.fast'),
                link=pick('AME_LINK_SCRIPT',cfg.parent/'common/link.ld'),
                mlir=mlir,llvm=llvm,lld=pick('AME_LLD',cov/'lld-host/bin/ld.lld','ld.lld'),
                libc=pick('AME_PICOLIBC_LIB',cov/'picolibc/usr/riscv64-unknown-elf/lib'))


def check(p):
    files=[p['config'],p['link'],p['libc']/'libc.a',p['libc']/'libm.a']
    executables=[p['gem5'],p['lld'],p['llvm']/'llc',p['llvm']/'llvm-mc',p['mlir']/'mlir-opt',p['mlir']/'mlir-translate']
    missing=[str(f) for f in files if not f.is_file()]
    missing.extend(str(f) for f in executables if not f.is_file() or not os.access(f,os.X_OK))
    if not shutil.which('clang'):
        missing.append('clang (PATH)')
    return missing
