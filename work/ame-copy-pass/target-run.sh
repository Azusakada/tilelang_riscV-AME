#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
root=$(cd "$(dirname "$0")" && pwd)
kind=${1:?}
dim=${2:-2}
model=${3:-minor}
tag=${4:-whole}
out="$root/target-$tag-$kind"
mkdir -p "$out"/{src,ir,stage}
cp "$ENGRAM_HOME/Engram-Ztt"/src/*.{py,c,sh} "$out/src/"
cp "$ENGRAM_HOME/Engram-Ztt/ir/$kind-cpu.ll" "$out/ir/"
cd "$out/stage"
mlir-opt --load-pass-plugin="$root/build/copy-pass.so" --pass-pipeline='builtin.module(func.func(tilelang-dedup-copies),canonicalize,cse)' "$ENGRAM_HOME/Engram-Ztt/trace/$kind/canonical.mlir" -o after.mlir 2> selection-remarks.log
buddy-opt after.mlir --mlir-print-op-generic -o generic.mlir
"$ENGRAM_HOME/Engram-Ztt/fresh-trace/build-gate/select-ame-products" generic.mlir > selected.mlir
buddy-opt selected.mlir --canonicalize --cse -o ame.mlir
buddy-opt ame.mlir --arith-expand --convert-math-to-llvm --lower-bosc-ame --convert-linalg-to-loops --expand-strided-metadata --lower-affine --convert-scf-to-cf --convert-cf-to-llvm --convert-arith-to-llvm --convert-func-to-llvm --finalize-memref-to-llvm --reconcile-unrealized-casts -o ame.llvm.mlir
buddy-translate ame.llvm.mlir --buddy-to-llvmir -o "$out/ir/$kind-auto.ll"
bash "$out/src/build.sh" "$kind" "$dim" pass
name="$kind-$dim-pass"
if [[ "$model" == minor ]]; then
  bash "$out/src/sim.sh" "$name"
else
  python "$out/src/functional.py" "$out/results/$name"
fi
