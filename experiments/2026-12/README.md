# 2026 年 12 月 AME 本地实验

这轮把 AKO4ALL 的 AME 评测迁到 Mac。[本地工具](../../ako-ame/)把手写 AME 中间代码编译成 RISC-V 程序，用 AME_gem5 执行完整算子、核对输出和记录模拟周期。

## Engram 实现与实验记录

| 算例 | AME 候选源码 | 12 月 6 日，两台机器执行同一二进制 | 12 月 8 日，本地重编译与运行 |
| --- | --- | ---: | ---: |
| 融合权重 `weight` | [weight.mlir](engram/weight.mlir) | 210,991 至 13,358 | 210,991 至 13,107 |
| Gate 前向 `gate` | [gate.mlir](engram/gate.mlir) | 5,905,352 至 134,013 | 5,905,404 至 134,125 |
| Gate 反向 `gate_backward` | [gate_backward.mlir](engram/gate_backward.mlir) | 19,856,710 至 449,529 | 20,625,934 至 452,899 |

每个单元格是同轮原版与候选版的完整调用模拟周期。两个日期对应不同的编译产物或驱动。12 月 8 日表内的候选均通过各自固定输入的数值检查，两次重复均无坏地址读取告警。

- [跨主机复现记录](engram/cross-host-20261206.json)保留 Mac 和 SG2044 的对照数据及二进制指纹。
- [本地评测记录](engram/local-20261208.json)包含当前三个源码的指纹、基线和候选计时，以及输出核对。融合权重还保留了一次使用新版指令降低代码的对照，耗时 13,443 周期，数值通过，每次有 1 条坏地址读取告警。
- [发布前复跑](engram/release-check.json)使用本分支的脚本和源码。三项均通过数值检查，完整调用分别为 13,443、134,125、452,899 周期。两种指令降低路径各通过 138 项编码检查。
- Gate 前向的两次提前读取尝试分别产生 1,007 和 753 个输出元素不匹配，目前保留通过数值校验的实现。

## 从源码重新测试

按 [AKO4ALL AME 配置说明](../../ako-ame/README.md#评测机配置)指向本机已有的 AME_gem5、LLVM/MLIR 和目标运行库。下面以 Gate 反向为例，从此分支的仓库根目录运行。

```sh
python3 ako-ame/ame.py doctor
workdir=$(mktemp -d)
python3 ako-ame/ame.py init gate_backward "$workdir/gate_backward"
cp experiments/2026-12/engram/gate_backward.mlir "$workdir/gate_backward/solution/kernel.mlir"
python3 ako-ame/ame.py bench "$workdir/gate_backward" --hypothesis reproduce
```

融合权重和 Gate 前向可用同一流程，把算例名和候选文件名替换为 `weight` 或 `gate`。输入、调用程序和参考输出位于 [fixtures](../../ako-ame/fixtures/)。Gate 反向包含 9 份固定输入和 4 份独立参考输出。换工具链后应记录本轮自己的周期和精度结果。

完整上游清单及已验证、未覆盖情况见 [11 月 253 项算子台账](../2026-11/catalog/)。本轮表里的三项范围为对应 Engram 测试。
