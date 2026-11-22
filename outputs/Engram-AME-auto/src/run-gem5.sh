#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
cd "$(dirname "$0")/.."
root=$PWD
g5=$HOME/tilelang-riscv-study/ame-gem5
in=$root/evidence/4x256
dst=$root/evidence/gem5
mkdir -p "$dst"
cd "$dst"
ulimit -c 0
cc=(clang --gcc-toolchain=/opt/gcc-14 -march=rv64imafdc -mabi=lp64d -O2 -fno-builtin -ffreestanding -fno-stack-protector -mno-relax)
"${cc[@]}" -c "$root/src/gem5_main.c" -o harness.o
"${cc[@]}" -c "$root/src/start.S" -o start.o
buddy-llc "$in/original.ll" -mtriple=riscv64-unknown-elf -mattr=+m,+a,+f,+d,+c,-v -target-abi=lp64d -filetype=obj -o scalar.o
for variant in scalar ame; do
  if [[ "$variant" = scalar ]]; then obj=scalar.o; else obj=$in/ame.o; fi
  ld.lld --no-relax --entry=_start -static start.o harness.o "$obj" -o "$variant.elf"
  llvm-objdump -d "$variant.elf" > "$variant.dis"
  status=0
  timeout 100 "$g5/build/RISCV/gem5.opt" -d "$dst/m5-$variant" "$g5/configs/deprecated/example/se.py" --cpu-type=RiscvMinorCPU --caches --mem-size=128MiB --cmd="$dst/$variant.elf" > "$variant.log" 2>&1 || status=$?
  echo "$status" > "$variant.status"
  tail -7 "$variant.log"
done
grep -q 'PASS: 1024 products' scalar.log
test "$(cat scalar.status)" = 0
if ! grep -q 'PASS: 1024 products' ame.log; then
  test "$(cat ame.status)" != 0
  grep -m1 'panic: Unknown instruction' ame.log
fi
