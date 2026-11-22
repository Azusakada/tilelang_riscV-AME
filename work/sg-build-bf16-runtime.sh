set -euo pipefail
update_root=/home/chensiyuan/tilelang-riscv-update-work
source "$update_root/activate.sh"
runtime="$update_root/runtime"
sources="$runtime/compiler-rt-source"
for name in truncsfbf2 truncdfbf2; do
  "$TILELANG_RISCV_LLVM_ROOT/bin/clang" --gcc-toolchain=/opt/gcc-14 \
    -march=rv64gcv_zfh_zvfh -mabi=lp64d -O2 -fPIC -fvisibility=hidden \
    -ffreestanding -fno-builtin -I "$sources" -c "$sources/$name.c" \
    -o "$runtime/$name.o"
done
"$TILELANG_RISCV_LLVM_ROOT/bin/llvm-ar" rcs "$runtime/libclang_rt.bfloat16.a" \
  "$runtime/truncsfbf2.o" "$runtime/truncdfbf2.o"
printf 'Compiler-rt conversion symbol visibility\n'
readelf -s "$runtime/truncsfbf2.o" | awk '/truncsfbf2/'
cat > "$runtime/bfloat16-abi-smoke.c" <<'C'
#include <stdint.h>
#include <stdio.h>
#include <string.h>
__attribute__((noinline)) uint16_t convert(float value) {
  __bf16 result = (__bf16)value;
  uint16_t bits;
  memcpy(&bits, &result, sizeof(bits));
  return bits;
}
int main(void) {
  volatile float value = 1.0f;
  unsigned bits = convert(value);
  printf("Clang BF16 conversion bits: 0x%04x (expected 0x3f80)\n", bits);
  return bits == 0x3f80 ? 0 : 1;
}
C
"$TILELANG_RISCV_LLVM_ROOT/bin/clang" --gcc-toolchain=/opt/gcc-14 \
  -march=rv64gcv_zfh_zvfh -mabi=lp64d -O2 "$runtime/bfloat16-abi-smoke.c" \
  -Wl,"$runtime/libclang_rt.bfloat16.a" \
  -o "$runtime/bfloat16-abi-smoke"
"$runtime/bfloat16-abi-smoke"
cat >> "$update_root/activate.sh" <<'ENV'
# Use matching LLVM 24 compiler-rt BF16 builtins instead of the MLIR runner's
# weak integer-ABI fallback on RISC-V. Symbols are private to each JIT module.
export TILELANG_RISCV_CLANG_FLAGS="-Wl,/home/chensiyuan/tilelang-riscv-update-work/runtime/libclang_rt.bfloat16.a"
ENV
source "$update_root/activate.sh"
cd /home/chensiyuan/tilelang-riscv-latest
TILELANG_DISABLE_CACHE=1 python -m pytest -q testing/python/riscv/test_riscv_fp8_conversion.py \
  --junitxml="$update_root/results/fp8-runtime-fixed.xml" \
  > "$update_root/logs/test-fp8-runtime-fixed.log" 2>&1
tail -n 10 "$update_root/logs/test-fp8-runtime-fixed.log"
