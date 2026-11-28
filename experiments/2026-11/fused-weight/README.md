# Engram 融合权重

在同一组输入上比较[写临时数组再复制](weight_copy.mlir)和[直接写最终输出](weight_direct.mlir)。[gem5 记录](results.json)中，两版的完整调用分别为 375,063 和 210,917 周期，数值检查均通过。
