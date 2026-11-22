# 原始 TileLang 算子的前端 IR 覆盖

目标范围包括固定版本的 TileOps 和 TileKernels。清单有 205 个 TileOps 算子声明以及 48 个 TileKernels JIT 工厂。16 个 TileOps 声明在该版本的本地 RISC-V 测试中没有直接映射；`unmapped_sources.json` 记录了从上游测试源码找到的补充线索。

本轮运行了两套测试的原始输入构造和算子工厂，在每个测试第一次请求编译时保存输入 TIR。TileOps 的 451 个参数化用例中有 448 个取得 TIR，TileKernels 的 48 个用例中有 43 个取得 TIR。总共取得 491 个用例的 461 份不同程序。多个用例可能生成相同的程序，一项组合测试也可能包含多次编译。数值正确性、AME 指令执行和性能计时需要在后续目标运行中分别记录。

`input-tir-20261122.zip` 含每份程序的 TVM JSON、可读 TIR、逐用例索引和重新载入校验记录。新环境解压该包即可按哈希找到输入。实验使用 macOS arm64 的 TileLang 0.1.8 前端，加载固定仓库中的 Python 接口，以及从其源码编译的四种线程间数据交换操作的 TIR 注册定义。

在 macOS 的独立 Python 3.11 环境中，设 `FORK` 为固定版本的 tilelang-riscv checkout 路径，然后执行下列命令；输出目录由每次新运行独立创建。

```sh
python -m pip install 'tilelang==0.1.8' 'apache-tvm-ffi==0.1.9' 'torch==2.5.1' 'pytest<9' pyyaml
git -C "$FORK" submodule update --init -- 3rdparty/TileKernels 3rdparty/TileOPs
python coverage/build_frontend_ops.py --repo "$FORK" --out /tmp/tl-front-ops
python coverage/survey_all.py --repo "$FORK" --out /tmp/tl-survey --frontend-ops /tmp/tl-front-ops/libpinned_shuffles.dylib
python coverage/check_ir.py /tmp/tl-survey --frontend-ops /tmp/tl-front-ops/libpinned_shuffles.dylib
```

## 从原始 TIR 到 AME_gem5

固定版本的 491 个用例对应 461 份不同 TIR。在 macOS arm64 上使用原项目的 RISC-V C++ 代码生成器和 Python lowering 流程，461 份都生成了 RV64 可重定位目标文件。适配补丁保存在 `mlir20-host.patch`。它对接 MLIR 20 的类型和构造函数签名，以及本机 TVM 头文件的复制约束。SG2044 上原项目使用 LLVM/MLIR 24。逐份对象和结构化 MLIR 的哈希见 `backend-20261122.json`。

`ame/SelectAME.cpp` 扫描结构化 MLIR，检查矩阵乘的索引映射、元素类型、内存步长，或检查逐元素循环的边界、访存地址和运算。该版本在 461 份程序中选中了 27 份，涉及 30 个上游测试用例。每份程序的静态结果见 `ame/selection-20261122.json`。

在开芯院 AME_gem5 提交 `ca5dfffe0db6327e345c12aa49a080373ff419ee` 上实际验证了 TileOps 的 FP16 GEMM（5×7×16）、RMSNorm（2×257）、Neg、Add、Sub 和 Mul。GEMM 的 FP16 输入先扩为 FP32，再使用 4×4 的 AME 乘累加指令。RMSNorm 在 AME 上执行逐元素平方，求和与归一化的其余步骤由 CPU 完成。宿主为 Mac，模拟处理器为 1 GHz RISC-V MinorCPU，矩阵和向量运算延迟参数分别为 16 和 6。

每个算子使用相同的三个 PyTorch 输入和三种实现。标量版提供基线，普通 AME 版每次处理 16 个 FP32 元素时配置寄存器格式，复用版在格式保持相同期间复用该配置。每种实现独立启动模拟器两次，以客体内核两侧的 `rdcycle` 计时。验证覆盖每个输出、输入完整性、缓冲区两侧哨兵、AME 状态、完成的矩阵块数及 gem5 提交的矩阵指令数。结果见 `ame/gem5-20261122.json`。减法首次运行的反例和修复后的操作数编码见 `ame/subtraction-check.json`。

**直接复核**。解压 `ame/verified-six.zip` 后执行以下命令。压缩包包含 18 个独立 ELF、原始输入和独立参考输出、36 次模拟产生的输出、选出的 gem5 统计行，以及六份原始源码重新生成 TIR 的哈希。数值复核需要 NumPy。

```sh
unzip coverage/ame/verified-six.zip -d /tmp/tilelang-six
python coverage/ame/check_checkpoint.py /tmp/tilelang-six
```

**从源码重建**。以下命令在仓库根目录运行，使用原项目固定 checkout、Python 3.11、TileLang 0.1.8、TVM FFI 0.1.9、PyTorch 2.5.1、MLIR/LLVM/LLD 20.1.8。设 `FORK` 为 tilelang-riscv 源码，`G5` 为上述 AME_gem5 源码，`MLIR` 和 `LLVM` 为两个本机 SDK，`MLIRLIB` 为 libMLIR 的绝对路径，`LLD` 为 ld.lld。设 `WORK` 为新的工作目录，`PY` 为独立 Python 环境。模拟器用 SCons 编译，C++ 头文件路径需包含 Boost.Multiprecision。此流程只写入实验工作目录。

```sh
mkdir -p "$WORK"
export TILELANG_CACHE_DIR="$WORK/cache" TVM_FFI_DISABLE_TORCH_C_DLPACK=1
SDKLIB="$(dirname "$MLIRLIB"):$LLVM/lib"
"$PY" coverage/build_frontend_ops.py --repo "$FORK" --out "$WORK/shuffle"
"$PY" coverage/build_host_codegen.py --repo "$FORK" --mlir "$MLIR" --mlir-lib "$MLIRLIB" --llvm "$LLVM" --out "$WORK/codegen"
clang++ -std=c++17 -fPIC -shared -I"$MLIR/include" -I"$LLVM/include" coverage/ame/SelectAME.cpp "$MLIRLIB" "$LLVM/lib/libLLVM.20.1.dylib" -o "$WORK/select.dylib"
"$PY" coverage/lower_survey.py --repo "$FORK" --archive coverage/input-tir-20261122.zip --out "$WORK/all" --mlir-opt "$MLIR/bin/mlir-opt" --mlir-translate "$MLIR/bin/mlir-translate" --llc "$LLVM/bin/llc" --dylib-dirs "$SDKLIB" --host-plugin "$WORK/codegen/backend.dylib" --frontend-ops "$WORK/shuffle/libpinned_shuffles.dylib"
"$PY" coverage/ame/survey_selection.py --survey "$WORK/all" --mlir-opt "$MLIR/bin/mlir-opt" --plugin "$WORK/select.dylib" --dylib-dirs "$SDKLIB" --out "$WORK/selection.json"
"$PY" coverage/lower_survey.py --repo "$FORK" --archive coverage/input-tir-20261122.zip --out "$WORK/pilot" --mlir-opt "$MLIR/bin/mlir-opt" --mlir-translate "$MLIR/bin/mlir-translate" --llc "$LLVM/bin/llc" --dylib-dirs "$SDKLIB" --host-plugin "$WORK/codegen/backend.dylib" --frontend-ops "$WORK/shuffle/libpinned_shuffles.dylib" --match 'test_gemm_basic_runtime_compare\[dtype0-False-False|\[(Silu|Add|Mul|Sub|Neg|Relu)FwdKernel-|rms_norm_float32'
"$PY" coverage/check_pilot.py "$WORK/pilot" --llc "$LLVM/bin/llc" --out "$WORK/fixtures"
"$PY" coverage/ame/build_guests.py --survey "$WORK/pilot" --fixtures "$WORK/fixtures" --mlir "$MLIR" --llvm "$LLVM" --lld "$LLD" --plugin "$WORK/select.dylib" --gem5-src "$G5" --out "$WORK/guests" --dylib-dirs "$SDKLIB"
"$PY" coverage/ame/run_guests.py --guests "$WORK/guests" --fixtures "$WORK/fixtures" --gem5 "$G5/build/RISCV/gem5.fast" --config "$G5/example/ame_config.py" --out "$WORK/runs"
```

独立构建中使用 gem5 自带的 semihosting 源码，在本机交叉编译时对该文件使用 `-O0`。用 `-O1` 和 `-O2` 构建的运行时在这次测试中未正常返回。计时范围仅包含 `-O2` 的算子函数以及它调用的 AME 微内核。
