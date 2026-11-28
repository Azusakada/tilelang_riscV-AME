# Engram Gate 前向

[原实现](gate_spill.mlir)在两次乘法之间把乘积写回内存并读回。[候选实现](gate_keep.mlir)直接复用寄存器中的乘积。[gem5 记录](results.json)中，完整前向从 6,282,055 降至 5,944,212 周期，数值检查均通过。
