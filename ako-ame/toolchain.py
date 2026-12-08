"""Resolve the host tools from environment variables or a local lab checkout."""
import os
from pathlib import Path
import shutil


def absolute(path):
    # Keep the ld.lld symlink name for LLVM's multicall driver.
    return Path(os.path.abspath(os.path.expanduser(str(path))))


def pick(name, local=None, command=None):
    path = os.getenv(name)
    if path:
        return absolute(path)
    if local is not None and local.exists():
        return absolute(local)
    found = shutil.which(command) if command else None
    return absolute(found) if found else (local or Path('/missing') / name)


def tool_directory(name, local, command):
    executable = shutil.which(command)
    default = local if local.is_dir() or not executable else Path(executable).parent
    return pick(name, default)


def paths(root):
    coverage = root / 'work/ame-coverage'
    config = next(iter(sorted(coverage.glob('AME_gem5-*/example/ame_config.py'))),
                  coverage / 'AME_gem5/example/ame_config.py')
    config = pick('AME_GEM5_CONFIG', config)
    llvm = tool_directory('AME_LLVM_BIN', root / 'work/ir-study/tools/llvm-env/bin', 'llc')
    installed_mlir = shutil.which('mlir-opt')
    mlir_default = Path(installed_mlir).parent if installed_mlir and not (llvm / 'mlir-opt').is_file() else llvm
    mlir = pick('AME_MLIR_BIN', mlir_default)
    return {
        'config': config,
        'gem5': pick('AME_GEM5', config.parents[1] / 'build/RISCV/gem5.fast'),
        'link': pick('AME_LINK_SCRIPT', config.parent / 'common/link.ld'),
        'mlir': mlir,
        'llvm': llvm,
        'lld': pick('AME_LLD', coverage / 'lld-host/bin/ld.lld', 'ld.lld'),
        'lld_lib': os.getenv('AME_LLD_LIB'),
        'clang': pick('AME_CLANG', mlir / 'clang', 'clang'),
        'libc': pick('AME_PICOLIBC_LIB', coverage / 'picolibc/usr/riscv64-unknown-elf/lib'),
    }


def check(tools):
    files = [tools['config'], tools['link'], tools['libc'] / 'libc.a', tools['libc'] / 'libm.a']
    executables = [tools['gem5'], tools['lld'], tools['clang'],
                   tools['llvm'] / 'llc', tools['llvm'] / 'llvm-mc',
                   tools['mlir'] / 'mlir-opt', tools['mlir'] / 'mlir-translate', tools['mlir'] / 'opt']
    missing = [str(path) for path in files if not path.is_file()]
    missing.extend(str(path) for path in executables if not path.is_file() or not os.access(path, os.X_OK))
    return missing
