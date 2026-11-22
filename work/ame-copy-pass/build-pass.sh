#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
cd "$(dirname "$0")"
mkdir -p build
/opt/gcc-14/bin/g++ -std=c++17 -O2 -fPIC -shared -fno-rtti -I"$ENGRAM_HOME/tools-llvm/include" CopyPass.cpp -o build/copy-pass.so
for k in weight forward backward; do
  mkdir -p "build/$k"
  mlir-opt --load-pass-plugin=build/copy-pass.so --pass-pipeline='builtin.module(func.func(tilelang-dedup-copies),canonicalize,cse)' "$ENGRAM_HOME/Engram-Ztt/trace/$k/canonical.mlir" -o "build/$k/after.mlir" 2>"build/$k/matches.log"
  echo "$k $(grep -c 'remark: collapsed' "build/$k/matches.log" || true)"
done
