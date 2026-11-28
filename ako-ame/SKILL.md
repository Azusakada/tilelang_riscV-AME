---
name: ako4all-riscv-ame
description: 在 TileLang-RISCV 工作区迭代优化算子 MLIR，用 Ztt 资料和 AME gem5 校验完整调用。
---

若还没有工作区，可在工具目录运行 python3 ame.py list，然后用 python3 ame.py init 算例名 新目录 初始化。进入新目录后按下面的步骤运行。

1. 从 case.json 确认后端，从 source/fixture.json 了解入口输出、形状和容差。阅读 HINTS.md 与 source/baseline.mlir，先运行 bash scripts/bench.sh baseline。
2. 在 knowledge/INDEX.md 查指令页码，可在本机获准使用的 Ztt v0.6 规范中查看对应页和编码图。knowledge/backend.md 定义本机采用的 MLIR 写法。按需读 knowledge/patterns.md，核对操作数、地址单位、步长、寄存器类型和设备所有权。
3. 在 solution/kernel.mlir 做一项能通过对照实验解释的修改。明确改了普通循环、内存访问还是矩阵操作。同一个算子的所有对照继续使用同一驱动、完整输入与参考答案。
4. 运行 bash scripts/bench.sh iter-N。查看 trajectory/ 的本轮 result.json。数值错误先看输出名与错位数量；若编译失败，查 build.log、host.mlir 和已生成的中间文件。对照候选 tiles.s、最终 ELF 指纹与完整调用计时。
5. 从评测脚本所在工具包运行 `python3 ame.py best 工作区路径`，得到最快且正确的源码快照。把返回的 source 文件复制到 solution/kernel.mlir，再开始下一轮修改或交付。ITERATIONS.md 记录每轮结果。报告基线、完整调用次数、周期和测试输入范围，并注明改动来自本轮编辑还是随包对照。
