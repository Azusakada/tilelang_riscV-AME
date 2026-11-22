#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
root=$(cd "$(dirname "$0")/.." && pwd)
for kind in weight gate; do
  folder=selectors
  if [[ $kind == weight ]]; then folder=weight-selector; fi
  cmake -S "$root/trace/$folder" -B "$root/fresh-trace/build-$kind" -G Ninja -DMLIR_DIR="$ENGRAM_HOME/tools-llvm/lib/cmake/mlir" -DCMAKE_C_COMPILER=/opt/gcc-14/bin/gcc -DCMAKE_CXX_COMPILER=/opt/gcc-14/bin/g++ -DCMAKE_BUILD_TYPE=Release
  cmake --build "$root/fresh-trace/build-$kind" -j2
done
python "$root/src/fresh_trace.py" weight
export PYTHONPATH="$ENGRAM_HOME/Engram-1900/isolated:$PYTHONPATH"
export LD_LIBRARY_PATH="$ENGRAM_HOME/Engram-1900/isolated/build/lib:$LD_LIBRARY_PATH"
python "$root/src/fresh_trace.py" forward
python "$root/src/fresh_trace.py" backward
