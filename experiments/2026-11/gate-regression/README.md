# Gate 预取回归

[修改和回归用例](upstream-review.patch)针对共享缓冲区被提前覆盖的问题。[原始失败](results/original/regression.log)记录 992/4,096 个输出错误。[修复后反例](results/patched/regression.xml)和[22 项上游测试](results/patched/upstream.xml)均通过。
