# tilelang_riscV-AME

- [2026 年 12 月 Mac 本地移植和 Engram 实验](experiments/2026-12/README.md)
- [2026 年 11 月算子代码与实验记录](experiments/2026-11/README.md)
- [AKO4ALL AME 评测工具](ako-ame/README.md)

## TileLang 到 RISC-V AME v0.6 的算子实验

本仓库保存 Engram 融合权重、门控算子的编译器修改，以及扩展算子覆盖率的工作。历史路径沿用原型目录名，方便与已验证的产物对应。

| 目录 | 内容 |
| --- | --- |
| `outputs/Engram-1900/` | 共享缓冲区依赖修复、隔离构建脚本和门控回归用例 |
| `outputs/Engram-Ztt/src/` 和 `outputs/Engram-Ztt/trace/` | TileLang 到 Buddy MLIR、Ztt 代码生成、gem5 驱动与结果验证 |
| `work/ame-copy-pass/` | 拷贝优化、IR 错误定位、同输入下的周期比较 |
| `work/tilelang-ame-prototype/` | 早期 GEMM 编译和验证原型 |
| `work/compiler-rt-bf16/` | BF16 转换函数源码及原始许可证 |

TileLang-RISCV 基线为 `2204c7ec7925fea43688e448531517c5ea6ad5bb`，TileKernels 为 `36d9e45d38e204ebb87e6f6e833821eee0482fe5`。SG2044 重建使用已配置的个人工具链、裸机启动对象和 gem5。

已验证的原始实验包名为 `Engram-AME-v06-prototype.zip`，校验和在 `evidence.sha256`。在单独目录解压该包后运行 `python3 work/ame-copy-pass/replay.py`，即可复核 SG2044 原始输出、回归和周期比较。
