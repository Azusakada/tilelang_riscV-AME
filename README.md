# TileLang-RISCV 与 RISC-V AME v0.6

这个仓库保存陈思远在 TileLang-RISCV 上的编译验证、AKO4ALL 移植和 AME 算子优化实验。

| 内容 | 入口 |
| --- | --- |
| Mac 本地移植、Engram 融合权重和 Gate 前后向的候选源码、复跑说明及数值记录 | [12 月本地实验](https://github.com/Azusakada/tilelang_riscV-AME/tree/feature/ame-local/experiments/2026-12) |
| AKO4ALL AME 评测源码、现有算例与环境配置 | [评测工具](https://github.com/Azusakada/tilelang_riscV-AME/tree/feature/ame-local/ako-ame) |
| 11 月交付材料与 253 项上游算子适配记录 | [11 月归档](https://github.com/Azusakada/tilelang_riscV-AME/tree/report/2026-11-ame/experiments/2026-11) |
| 较早的编译链路和覆盖实验 | [编译与覆盖分支](https://github.com/Azusakada/tilelang_riscV-AME/tree/feature/ame-coverage) |

各项性能记录采用 AME_gem5 模拟器。结果目录记录所用基线、输入范围、数值检查和完整调用周期。
