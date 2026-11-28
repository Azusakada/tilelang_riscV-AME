# AME 批量转置

在两张 64×64 矩阵上比较[分块 C](driver.c)和[AME 转置实现](transpose.S)。[按相同分块 C 基线测得的完整调用](blocked-results.json)中，FP32 与 BF16 的周期分别下降 55.5% 和 75.1%。[其他基线](results.json)单独记录。
