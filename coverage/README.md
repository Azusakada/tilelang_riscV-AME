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
