#!/usr/bin/env bash
set -euo pipefail
source /home/chensiyuan/tilelang-riscv-update-work/activate.sh
prototype=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$prototype/build" "$prototype/logs"
"$CXX" -std=c++17 -O2 -fPIC -shared -fno-rtti -fno-exceptions \
  -D_GLIBCXX_USE_CXX11_ABI=1 -I"$TILELANG_RISCV_LLVM_ROOT/include" \
  "$prototype/LowerMatmulToAME.cpp" -o "$prototype/build/LowerMatmulToAME.so"
"$TILELANG_RISCV_LLVM_ROOT/bin/mlir-opt" \
  --load-pass-plugin="$prototype/build/LowerMatmulToAME.so" --help \
  > "$prototype/logs/plugin-help.txt"
grep -F -- '--tilelang-matmul-to-ame' "$prototype/logs/plugin-help.txt"
