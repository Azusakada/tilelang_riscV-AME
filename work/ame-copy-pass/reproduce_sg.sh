#!/usr/bin/env bash
# On the configured SG2044 account. All new artifacts go into a fresh directory.
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
here=$(cd "$(dirname "$0")" && pwd)
archive=${ENGRAM_ARCHIVE:-"$ENGRAM_HOME/Engram-Ztt"}
work=$(mktemp -d "${ENGRAM_RUN_PARENT:-$ENGRAM_HOME}/engram-trial-XXXXXX")
printf 'Artifacts: %s\n' "$work"
mkdir -p "$work"/{frontend,backend/ir,regression,pass}
cp -R "$archive/src" "$archive/ir" "$archive/trace" "$work/frontend/"
cp -R "$archive/src" "$work/backend/"

# The backend below only consumes fresh frontend output. The archive is a pin
# checked by fresh_trace.py and a source of the benchmark harness.
bash "$work/frontend/src/fresh_trace.sh"
python "$here/capture_boundary.py" original "$work/regression"
export PYTHONPATH="$ENGRAM_HOME/Engram-1900/isolated:$PYTHONPATH"
export LD_LIBRARY_PATH="$ENGRAM_HOME/Engram-1900/isolated/build/lib:$LD_LIBRARY_PATH"
python "$here/capture_boundary.py" patched "$work/regression"
cmp "$work/regression/patched/structured.mlir" "$work/frontend/fresh-trace/forward/tilelang.mlir"
python - "$work/regression" <<'PY'
import json,sys
from pathlib import Path
base=Path(sys.argv[1])
old,new=[json.loads((base/k/"jit-check.json").read_text()) for k in ("original","patched")]
if any(v["mismatches"] for v in old["1"].values()) or not old["2"]["output"]["mismatches"]:
    raise ValueError("the old JIT did not reproduce the size-dependent error")
if any(v["mismatches"] for shape in new.values() for v in shape.values()):
    raise ValueError("patched JIT regression")
for name in ("input.tir", "device.tir"):
    if (base/"original"/name).read_bytes()!=(base/"patched"/name).read_bytes():
        raise ValueError(name)
print("Old compiler reproduced the counterexample; repaired compiler passed both sizes.")
PY

lower=(--arith-expand --convert-math-to-llvm --lower-bosc-ame --convert-linalg-to-loops
       --expand-strided-metadata --lower-affine --convert-scf-to-cf --convert-cf-to-llvm
       --convert-arith-to-llvm --convert-func-to-llvm --finalize-memref-to-llvm --reconcile-unrealized-casts)
for kind in weight forward backward; do
  stage="$work/frontend/fresh-trace/$kind"
  cp "$stage/auto.mlir" "$work/backend/ir/$kind-auto.mlir"
  cp "$stage/auto.ll" "$work/backend/ir/$kind-auto.ll"
  buddy-opt "$stage/canonical.mlir" "${lower[@]}" -o "$stage/cpu.llvm.mlir"
  buddy-translate "$stage/cpu.llvm.mlir" --buddy-to-llvmir -o "$work/backend/ir/$kind-cpu.ll"
done

build="$work/backend/src/build.sh"
sim="$work/backend/src/sim.sh"
run_minor() {
  local kind=$1 size=$2 variant=$3
  bash "$build" "$kind" "$size" "$variant" || return $?
  bash "$sim" "$kind-$size-$variant"
}
run_minor weight 1 auto
run_minor forward 2 auto
for variant in fused copy-once; do
  run_minor forward 2 "$variant" || echo "$variant failed; see its trial directory" >&2
done

pass="$work/pass"
set +e
(
set -e
/opt/gcc-14/bin/g++ -std=c++17 -O2 -fPIC -shared -fno-rtti -I"$ENGRAM_HOME/tools-llvm/include" "$here/CopyPass.cpp" -o "$pass/dedup.so"
mlir-opt --load-pass-plugin="$pass/dedup.so" --pass-pipeline='builtin.module(func.func(tilelang-dedup-copies),canonicalize,cse)' "$work/frontend/fresh-trace/forward/canonical.mlir" -o "$pass/after.mlir" 2>"$pass/remarks.log"
buddy-opt "$pass/after.mlir" --mlir-print-op-generic -o "$pass/generic.mlir"
"$work/frontend/fresh-trace/build-gate/select-ame-products" "$pass/generic.mlir" > "$pass/selected.mlir"
buddy-opt "$pass/selected.mlir" --canonicalize --cse -o "$pass/ame.mlir"
buddy-opt "$pass/ame.mlir" "${lower[@]}" -o "$pass/ame.llvm.mlir"
buddy-translate "$pass/ame.llvm.mlir" --buddy-to-llvmir -o "$pass/forward-optimized.ll"
# Build the optimized candidate in its own directory so the baseline IR and
# the input paths in its ELF build manifest remain unchanged.
mkdir -p "$pass/build/ir"
cp -R "$work/backend/src" "$pass/build/"
cp "$work/backend/ir/forward-cpu.ll" "$pass/build/ir/"
cp "$pass/forward-optimized.ll" "$pass/build/ir/forward-auto.ll"
bash "$pass/build/src/build.sh" forward 2 structural
bash "$pass/build/src/sim.sh" forward-2-structural
)
structural_status=$?
set -e
if [[ $structural_status != 0 ]]; then
  echo "structural candidate failed; see $pass" >&2
fi

# Backward needs only a functional test. Only MinorCPU runs enter the ranking.
bash "$build" backward 2 auto
python "$work/backend/src/functional.py" "$work/backend/results/backward-2-auto"

trials=("$work/backend/results/forward-2-auto"/run-* "$work/backend/results/forward-2-fused"/run-*
        "$work/backend/results/forward-2-copy-once"/run-* "$pass/build/results/forward-2-structural"/run-*)
[[ ${#trials[@]} == 4 ]]
python "$here/select_fastest.py" --exact --oracle "$archive/src/offline_check.py" "${trials[@]}" > "$work/forward-ranking.json"
python - "$work/forward-ranking.json" <<'PY'
import json,sys
r=json.load(open(sys.argv[1]))
if not any(k!=r["baseline"] and "excluded" not in t for k,t in r["trials"].items()):
    raise ValueError("No second validated implementation for comparison")
print("Winner:",r["winner"],"cycles:",r["trials"][r["winner"]]["cycles"],"saved:",r["cycles_saved"])
PY
