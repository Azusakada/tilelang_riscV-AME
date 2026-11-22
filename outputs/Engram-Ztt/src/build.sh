#!/usr/bin/env bash
set -eo pipefail
source "$HOME/engram-buddy-20261121/activate-engram.sh"
export PYTHONPATH="$ENGRAM_HOME/Engram-1900/isolated:$PYTHONPATH"
export LD_LIBRARY_PATH="$ENGRAM_HOME/Engram-1900/isolated/build/lib:$LD_LIBRARY_PATH"
src=$(cd "$(dirname "$0")" && pwd)
kind=${1:?weight/forward/backward}
n=${2:-2}
variant=${3:-auto}
dst="$src/../results/$kind-$n-$variant"
mkdir -p "$dst"
cd "$dst"
dst=$PWD
source_variant=auto
if [[ $variant == hand ]]; then source_variant=hand; fi
input="$src/../ir/$kind-$source_variant.ll"
g5="$HOME/tilelang-riscv-study/ame-gem5"
support="$HOME/tilelang-riscv-study/ame-work"
mc="$support/llvm-mc-build/bin/llvm-mc"
common="$g5/example/common"
if [[ $variant == copy-once || $variant == serial-copies ]]; then
  edit=copy_once.py
  if [[ $kind == backward ]]; then edit=backward_copy_once.py; fi
  if [[ $variant == serial-copies ]]; then edit=backward_serial_copies.py; fi
  python "$src/$edit" "$src/../ir/$kind-auto.mlir" once.mlir
  buddy-opt once.mlir --arith-expand --convert-math-to-llvm --lower-bosc-ame --convert-linalg-to-loops --expand-strided-metadata --lower-affine --convert-scf-to-cf --convert-cf-to-llvm --convert-arith-to-llvm --convert-func-to-llvm --finalize-memref-to-llvm --reconcile-unrealized-casts -o once.llvm.mlir
  buddy-translate once.llvm.mlir --buddy-to-llvmir -o once.ll
  input="$PWD/once.ll"
fi
python "$src/lower_ztt.py" "$input" kernel.ll
if [[ $variant == fused ]]; then python "$src/forward_chain.py" kernel.ll; fi
bf="$HOME/tilelang-riscv-update-work/runtime/libclang_rt.bfloat16.a"
cpu_lib="$ENGRAM_HOME/tools-llvm/lib"
clang --gcc-toolchain=/opt/gcc-14 -march=rv64gcv_zfh_zvfh -mabi=lp64d -O2 -shared -fPIC "$src/../ir/$kind-cpu.ll" "$bf" "$cpu_lib/libmlir_c_runner_utils.so" -Wl,-rpath,"$cpu_lib" -Wl,-z,defs -lm -o cpu.so
python "$src/fixtures.py" "$dst" "$kind" "$n" "$variant"
flags=(-target riscv64-unknown-elf -march=rv64gc -mabi=lp64d -O2 -mcmodel=medany -ffreestanding -fno-builtin -ffunction-sections -fdata-sections -fno-vectorize -fno-slp-vectorize -ffp-contract=off -fno-integrated-as)
feat=+m,+a,+f,+d,+c,+v,+boscztt,+boscztt-ame-gem5
extra=()
if [[ $variant == wrong-add ]]; then extra=(-DWRONG_ADD=1); fi
for name in tiles driver; do
  file="$src/tiles.c"
  if [[ $name == driver ]]; then file=driver.c; fi
  clang "${flags[@]}" "${extra[@]}" -I"$common" -I"$common/include" -S "$file" -o "$name.s"
  sed -E '/^[[:space:]]*\.attribute[[:space:]]+5,/a\        .option arch, +boscztt' "$name.s" > "$name.ame.s"
  "$mc" --triple=riscv64-unknown-elf --mattr="$feat" -target-abi=lp64d -filetype=obj "$name.ame.s" -o "$name.o"
done
"$mc" --triple=riscv64-unknown-elf --mattr="$feat" -target-abi=lp64d -filetype=obj inputs.s -o inputs.o
# Keep standard scalar LLVM optimization enabled. All Ztt operations are in tiles.o.
clang "${flags[@]}" -c -fintegrated-as kernel.ll -o kernel.o
clang "${flags[@]}" -c -fintegrated-as -I"$common/include" "$src/memref.c" -o copy.o
"$CC" -march=rv64gc -mabi=lp64d -nostdlib -nostartfiles -static -no-pie -Wl,-T,"$common/link.ld" -Wl,--gc-sections -Wl,--no-relax "$support"/smoke/objects/{crt0,runtime}.o driver.o kernel.o tiles.o inputs.o copy.o "$bf" -lm -lgcc -o kernel.elf
llvm-objcopy -O binary --only-section=.text.ztt_mul tiles.o tile-text.bin
od -An -tx1 -v tile-text.bin | awk '{for(i=1;i<=NF;i++)printf "0x%s ",$i;print ""}' | "$mc" --triple=riscv64-unknown-elf --mattr="$feat" --disassemble > tile-disassembly.txt
if [[ $variant == fused ]]; then
  llvm-objcopy -O binary --only-section=.text.ztt_mul3 tiles.o chain-text.bin
  od -An -tx1 -v chain-text.bin | awk '{for(i=1;i<=NF;i++)printf "0x%s ",$i;print ""}' | "$mc" --triple=riscv64-unknown-elf --mattr="$feat" --disassemble > chain-disassembly.txt
fi
sha256sum "$input" kernel.ll kernel.elf > hashes.txt
git -C "$g5" rev-parse HEAD > gem5-commit.txt
