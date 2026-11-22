#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
src=$(cd "$(dirname "$0")" && pwd)
cd "$src/../results/${1:?e.g. forward-2-auto}"
g5="$HOME/tilelang-riscv-study/ame-gem5"
ulimit -c 0
# Each invocation uses a fresh directory so validation cannot read stale output.
run=$(mktemp -d "$PWD/run-XXXXXX")
sha256sum kernel.elf kernel.ll fixture.json buf*.bin *.torch *.cpu > "$run/build-inputs.sha256"
/usr/bin/time -f 'wall %e exit %x' -o "$run/time.txt" timeout "${ENGRAM_GEM5_TIMEOUT:-10800}" "$g5/build/RISCV/gem5.opt" -d "$run/m5" "$g5/example/ame_config.py" --cpu=minor --matrix-op-lat=16 --vector-op-lat=6 --cmd="$PWD/kernel.elf $run/guest.txt $run/actual.bin" > "$run/gem5.log" 2>&1
python "$src/verify.py" "$PWD" "$run"
