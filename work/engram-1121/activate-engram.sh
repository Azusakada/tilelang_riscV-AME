# On SG2044, source this file from any directory.
source "$HOME/tilelang-riscv-update-work/activate.sh"
export ENGRAM_HOME="$HOME/engram-buddy-20261121"
export ENGRAM_REPO="$ENGRAM_HOME/tlr"
export BOSC_BUDDY_SOURCE="$ENGRAM_HOME/buddy"
if test -d "$ENGRAM_HOME/buddy-stable"; then export BOSC_BUDDY_SOURCE="$ENGRAM_HOME/buddy-stable"; fi
export TILELANG_RISCV_BUDDY_ROOT="$ENGRAM_HOME/tools-buddy"
export TILELANG_RISCV_OPT="$TILELANG_RISCV_BUDDY_ROOT/bin/buddy-opt"
export TILELANG_DISABLE_CACHE=1
export PYTHONPATH="$ENGRAM_REPO:$ENGRAM_REPO/3rdparty/TileKernels:$PYTHONPATH"
export LD_LIBRARY_PATH="$ENGRAM_REPO/build/lib:$LD_LIBRARY_PATH"
export PATH="$TILELANG_RISCV_BUDDY_ROOT/bin:$PATH"
if test -x "$ENGRAM_HOME/tools-llvm/bin/mlir-opt"; then
  export TILELANG_RISCV_LLVM_ROOT="$ENGRAM_HOME/tools-llvm"
  export PATH="$TILELANG_RISCV_BUDDY_ROOT/bin:$TILELANG_RISCV_LLVM_ROOT/bin:$PATH"
fi
