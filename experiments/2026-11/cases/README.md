# 145 项算例与候选实现

[算例索引](index.json)记录每套输入、驱动与候选的校验值。8 项复用工具自带的驱动，其余驱动在 [cases](cases) 中。[candidates](candidates) 保存候选 MLIR。运行需要仓库中 [ako-ame](../../../ako-ame) 说明的 RISC-V 工具链和 AME gem5。

在仓库根目录执行。请为每次实验选择一个新的工作区目录。

```sh
export AME_CASES_DIR="$PWD/experiments/2026-11/cases/cases"
python3 ako-ame/ame.py init BitwiseXorFwdOp ~/ame-runs/xor-01
cp experiments/2026-11/cases/candidates/BitwiseXorFwdOp.mlir ~/ame-runs/xor-01/solution/kernel.mlir
bash ~/ame-runs/xor-01/scripts/bench.sh "复测按块异或"
```

首轮有 145 项基线在指定输入上算对，144 项候选也算对。[逐项评测](../catalog/README.md)给出完整调用周期和失败原因。
