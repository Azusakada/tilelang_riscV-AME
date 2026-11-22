#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
bash src/fresh_trace.sh
for spec in weight:1:measured weight:1:hand weight:1:wrong-add forward:2:auto forward:2:hand forward:2:fused forward:2:copy-once backward:2:hand backward:2:serial-copies; do
  IFS=: read -r kind n version <<< "$spec"
  bash src/build.sh "$kind" "$n" "$version"
  bash src/sim.sh "$kind-$n-$version"
done
source "$HOME/engram-buddy-20261121/activate-engram.sh"
bash src/build.sh backward 2 measured
python src/functional.py results/backward-2-measured
if [[ ${ENGRAM_LONG_TIMING:-0} == 1 ]]; then
  bash src/sim.sh backward-2-measured
  bash src/build.sh backward 2 copy-once
  bash src/sim.sh backward-2-copy-once
fi
python src/collect.py
