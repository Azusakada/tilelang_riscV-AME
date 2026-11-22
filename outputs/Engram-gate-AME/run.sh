#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
cd "$(dirname "$0")"
export PYTHONPATH="$ENGRAM_HOME/Engram-1900/isolated:$PYTHONPATH"
export LD_LIBRARY_PATH="$ENGRAM_HOME/Engram-1900/isolated/build/lib:$LD_LIBRARY_PATH"
cmake -S src -B build -G Ninja -DMLIR_DIR="$ENGRAM_HOME/tools-llvm/lib/cmake/mlir" -DCMAKE_C_COMPILER=/opt/gcc-14/bin/gcc -DCMAKE_CXX_COMPILER=/opt/gcc-14/bin/g++ -DCMAKE_BUILD_TYPE=Release
cmake --build build -j2
bash probe/check_offset.sh
python -u src/compile_kernels.py
python -u src/check_values.py
python -u src/check_selection.py
