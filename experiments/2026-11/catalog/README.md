# AKO4ALL 对 TileLang-RISCV 算子的适配结果

固定版本含 205 项 TileOps、48 项 TileKernels。同一项可以有多种输入、类型和实现。每项的数值结论只覆盖本次记录的输入。

504 份中间程序均重新生成了 RV64 目标文件，能关联到 210 项算子。157 项通过新版工具创建了可编辑的工作区并运行评测。145 项原始实现在 gem5 算对，144 项修改前后都算对。其中 9 项的候选源码含 AME 操作，两次运行均有矩阵指令计数。

同一批输入分别运行原始实现和候选各两次。周期列统计每次完整调用，多输入算例按一轮中各次调用的周期之和比较。正百分比表示候选更快。历史 Buddy 检查沿用既有记录，独立列在 JSON 中。

原始表保留月报使用的首轮结果。随后对 13 项做了诊断重放，另见[复测分布和逐项周期](诊断复测与加速分布.json)。两个批次的条件和数值分别记录。

| 算子 | 关联程序数 | gem5 结果 | 候选实测 AME | 完整调用周期变化 | 证据或缺口 |
|---|---:|---|---|---:|---|
| TileOps/GQADenseFwdOp | 6 | 候选数值通过 | 未见矩阵计算 | 减少 4.959% | [运行记录](<运行记录/TileOps--GQADenseFwdOp.json>) |
| TileOps/GQAVarlenFwdOp | 4 | 已关联 RV64 对象，缺完整目标评测 | — | — | 缺能独立核对完整输出的输入、调用参数或测试驱动 |
| TileOps/GQAPagedFwdOp | 20 | 已关联 RV64 对象，缺完整目标评测 | — | — | 含共享存储的输入须重建别名关系；多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/GQAPrefillPagedWithKVCacheFwdOp | 4 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局；多次调用、输入有副作用或独立断言未覆盖全部输出；显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/GQABwdOp | 3 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--GQABwdOp.json>) |
| TileOps/MHADecodePagedWithKVCacheFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/MLADecodeWithKVCacheFwdOp | 4 | 候选数值通过 | 未见矩阵计算 | 减少 2.033% | [运行记录](<运行记录/TileOps--MLADecodeWithKVCacheFwdOp.json>) |
| TileOps/DSADecodeWithKVCacheFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--DSADecodeWithKVCacheFwdOp.json>) |
| TileOps/NSACompressedVarlenFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 4.87% | [运行记录](<运行记录/TileOps--NSACompressedVarlenFwdOp.json>) |
| TileOps/NSATopKVarlenFwdOp | 1 | 基线通过，候选失败 | — | — | [gem5 报告访存异常，地址 0x8](<运行记录/TileOps--NSATopKVarlenFwdOp.json>) |
| TileOps/NSAVarlenFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.74% | [运行记录](<运行记录/TileOps--NSAVarlenFwdOp.json>) |
| TileOps/MLAPagedFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/MLAVarlenFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试；缺同版本程序与测试标识的对应 |
| TileOps/PagedKVCacheWriteFwdOp | 10 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局；显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/MLAKVCacheWriteFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/MergeAttentionStatesFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/DSAPagedFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/PagedKVCacheGatherFwdOp | 21 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局；多次调用、输入有副作用或独立断言未覆盖全部输出；显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/FP8LightningIndexerFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/TopKSelectFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--TopKSelectFwdOp.json>) |
| TileOps/Conv1dFwdOp | 4 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--Conv1dFwdOp.json>) |
| TileOps/Conv2dFwdOp | 5 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--Conv2dFwdOp.json>) |
| TileOps/Conv3dFwdOp | 3 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--Conv3dFwdOp.json>) |
| TileOps/PreluFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 13.414% | [运行记录](<运行记录/TileOps--PreluFwdOp.json>) |
| TileOps/MaskedFillTensorFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 10.97% | [运行记录](<运行记录/TileOps--MaskedFillTensorFwdOp.json>) |
| TileOps/MaskedFillScalarFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.127% | [运行记录](<运行记录/TileOps--MaskedFillScalarFwdOp.json>) |
| TileOps/AddFwdOp | 1 | 候选数值通过 | 是 | 减少 96.053% | [运行记录](<运行记录/TileOps--AddFwdOp.json>) |
| TileOps/SubFwdOp | 1 | 候选数值通过 | 是 | 减少 96.053% | [运行记录](<运行记录/TileOps--SubFwdOp.json>) |
| TileOps/MulFwdOp | 1 | 候选数值通过 | 是 | 减少 96.053% | [运行记录](<运行记录/TileOps--MulFwdOp.json>) |
| TileOps/DivFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 12.853% | [运行记录](<运行记录/TileOps--DivFwdOp.json>) |
| TileOps/RemainderFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 2.437% | [运行记录](<运行记录/TileOps--RemainderFwdOp.json>) |
| TileOps/PowFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--PowFwdOp.json>) |
| TileOps/FloorDivideFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/LerpScalarFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.722% | [运行记录](<运行记录/TileOps--LerpScalarFwdOp.json>) |
| TileOps/MaximumFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 5.692% | [运行记录](<运行记录/TileOps--MaximumFwdOp.json>) |
| TileOps/MinimumFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 4.681% | [运行记录](<运行记录/TileOps--MinimumFwdOp.json>) |
| TileOps/EqFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 15.324% | [运行记录](<运行记录/TileOps--EqFwdOp.json>) |
| TileOps/NeFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 13.999% | [运行记录](<运行记录/TileOps--NeFwdOp.json>) |
| TileOps/GtFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 15.324% | [运行记录](<运行记录/TileOps--GtFwdOp.json>) |
| TileOps/LtFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 15.324% | [运行记录](<运行记录/TileOps--LtFwdOp.json>) |
| TileOps/GeFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 15.324% | [运行记录](<运行记录/TileOps--GeFwdOp.json>) |
| TileOps/LeFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 15.324% | [运行记录](<运行记录/TileOps--LeFwdOp.json>) |
| TileOps/LogicalAndFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 7.252% | [运行记录](<运行记录/TileOps--LogicalAndFwdOp.json>) |
| TileOps/LogicalOrFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 7.252% | [运行记录](<运行记录/TileOps--LogicalOrFwdOp.json>) |
| TileOps/BitwiseAndFwdOp | 2 | 候选数值通过 | 是 | 减少 95.432% | [运行记录](<运行记录/TileOps--BitwiseAndFwdOp.json>) |
| TileOps/BitwiseOrFwdOp | 2 | 候选数值通过 | 是 | 减少 95.432% | [运行记录](<运行记录/TileOps--BitwiseOrFwdOp.json>) |
| TileOps/BitwiseXorFwdOp | 2 | 候选数值通过 | 是 | 减少 95.432% | [运行记录](<运行记录/TileOps--BitwiseXorFwdOp.json>) |
| TileOps/SiluAndMulFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--SiluAndMulFwdOp.json>) |
| TileOps/GeluAndMulFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--GeluAndMulFwdOp.json>) |
| TileOps/GeluTanhAndMulFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--GeluTanhAndMulFwdOp.json>) |
| TileOps/AlibiFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/SinusoidalFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/WhereFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 23.128% | [运行记录](<运行记录/TileOps--WhereFwdOp.json>) |
| TileOps/LerpTensorFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 16.462% | [运行记录](<运行记录/TileOps--LerpTensorFwdOp.json>) |
| TileOps/ReluFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 5.619% | [运行记录](<运行记录/TileOps--ReluFwdOp.json>) |
| TileOps/GeluFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 7.389% | [运行记录](<运行记录/TileOps--GeluFwdOp.json>) |
| TileOps/SiluFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--SiluFwdOp.json>) |
| TileOps/HardswishFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 8.95% | [运行记录](<运行记录/TileOps--HardswishFwdOp.json>) |
| TileOps/HardsigmoidFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.011% | [运行记录](<运行记录/TileOps--HardsigmoidFwdOp.json>) |
| TileOps/MishFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 2.864% | [运行记录](<运行记录/TileOps--MishFwdOp.json>) |
| TileOps/SeluFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 5.767% | [运行记录](<运行记录/TileOps--SeluFwdOp.json>) |
| TileOps/LeakyReluFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--LeakyReluFwdOp.json>) |
| TileOps/EluFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--EluFwdOp.json>) |
| TileOps/HardtanhFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--HardtanhFwdOp.json>) |
| TileOps/SoftplusFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 3.368% | [运行记录](<运行记录/TileOps--SoftplusFwdOp.json>) |
| TileOps/ClampTensorFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 12.317% | [运行记录](<运行记录/TileOps--ClampTensorFwdOp.json>) |
| TileOps/ClampScalarFwdOp | 3 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--ClampScalarFwdOp.json>) |
| TileOps/NanToNumFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--NanToNumFwdOp.json>) |
| TileOps/ExpFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 5.841% | [运行记录](<运行记录/TileOps--ExpFwdOp.json>) |
| TileOps/LogFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 4.695% | [运行记录](<运行记录/TileOps--LogFwdOp.json>) |
| TileOps/SqrtFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 5.873% | [运行记录](<运行记录/TileOps--SqrtFwdOp.json>) |
| TileOps/RsqrtFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 8.665% | [运行记录](<运行记录/TileOps--RsqrtFwdOp.json>) |
| TileOps/AbsFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 5.873% | [运行记录](<运行记录/TileOps--AbsFwdOp.json>) |
| TileOps/NegFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 2.072% | [运行记录](<运行记录/TileOps--NegFwdOp.json>) |
| TileOps/ReciprocalFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 6.111% | [运行记录](<运行记录/TileOps--ReciprocalFwdOp.json>) |
| TileOps/SignFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 6.973% | [运行记录](<运行记录/TileOps--SignFwdOp.json>) |
| TileOps/SinFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 7.99% | [运行记录](<运行记录/TileOps--SinFwdOp.json>) |
| TileOps/CosFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.677% | [运行记录](<运行记录/TileOps--CosFwdOp.json>) |
| TileOps/FloorFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.873% | [运行记录](<运行记录/TileOps--FloorFwdOp.json>) |
| TileOps/CeilFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.873% | [运行记录](<运行记录/TileOps--CeilFwdOp.json>) |
| TileOps/RoundFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 2.557% | [运行记录](<运行记录/TileOps--RoundFwdOp.json>) |
| TileOps/TruncFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.873% | [运行记录](<运行记录/TileOps--TruncFwdOp.json>) |
| TileOps/ErfFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 4.143% | [运行记录](<运行记录/TileOps--ErfFwdOp.json>) |
| TileOps/Log1pFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 6.188% | [运行记录](<运行记录/TileOps--Log1pFwdOp.json>) |
| TileOps/Expm1FwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 9.768% | [运行记录](<运行记录/TileOps--Expm1FwdOp.json>) |
| TileOps/SigmoidFwdOp | 7 | 候选数值通过 | 未见矩阵计算 | 增加 0.852% | [运行记录](<运行记录/TileOps--SigmoidFwdOp.json>) |
| TileOps/TanhFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.32% | [运行记录](<运行记录/TileOps--TanhFwdOp.json>) |
| TileOps/LogicalNotFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 增加 5.864% | [运行记录](<运行记录/TileOps--LogicalNotFwdOp.json>) |
| TileOps/BitwiseNotFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 1.758% | [运行记录](<运行记录/TileOps--BitwiseNotFwdOp.json>) |
| TileOps/IsnanFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 5.673% | [运行记录](<运行记录/TileOps--IsnanFwdOp.json>) |
| TileOps/IsinfFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 10.27% | [运行记录](<运行记录/TileOps--IsinfFwdOp.json>) |
| TileOps/IsfiniteFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 2.01% | [运行记录](<运行记录/TileOps--IsfiniteFwdOp.json>) |
| TileOps/DropoutFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出；独立参考值不是完整张量 |
| TileOps/FFTC2CFwdOp | 10 | 已关联 RV64 对象，缺完整目标评测 | — | — | 参数含指针表、特殊类型或未适配的内存布局；显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/GemmFwdOp | 9 | 候选数值通过 | 未见矩阵计算 | 减少 2.364% | [运行记录](<运行记录/TileOps--GemmFwdOp.json>) |
| TileOps/GemmFP8FwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/GemmW4A16FwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出；缺同版本程序与测试标识的对应；输入需要类型、布局或地址转换 |
| TileOps/GroupedGemmFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 0.432% | [运行记录](<运行记录/TileOps--GroupedGemmFwdOp.json>) |
| TileOps/GemmINT8W8A8FwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/GemmW4A8FwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/BmmFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--BmmFwdOp.json>) |
| TileOps/BmmFP8FwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/DeltaNetFwdOp | 8 | 已关联 RV64 对象，缺完整目标评测 | — | — | 含共享存储的输入须重建别名关系；多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/GDNFwdOp | 24 | 已关联 RV64 对象，缺完整目标评测 | — | — | 含共享存储的输入须重建别名关系；多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/KDAFwdOp | 4 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--KDAFwdOp.json>) |
| TileOps/DeltaNetRecurrentFwdOp | 3 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出；输出转换需显式校验 |
| TileOps/GLARecurrentFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 缺能独立核对完整输出的输入、调用参数或测试驱动 |
| TileOps/DeltaNetChunkFwdOp | 3 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出；输入需要类型、布局或地址转换 |
| TileOps/DeltaNetChunkBwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/GLAFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/GLAChunkFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/GLAChunkBwdOp | 4 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出；输入需要类型、布局或地址转换 |
| TileOps/SSDChunkCumsumFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/SSDChunkCouplingFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/SSDChunkStateFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/SSDStatePassingFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/SSDChunkScanFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/SSDRecurrentFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/Mamba2FwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/CausalConv1dFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/CausalConv1dUpdateFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/SelectiveScanFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/MoEPermuteAlignFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/FusedMoEExpertsFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/IndexedExpertMLPFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/FusedTopKFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/FusedMoEFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/MoEPrePermuteFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/MoEGroupedGemmFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/MoEExpertMLPFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/MoEPostPermuteFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/SharedExpertMLPFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/FusedMoESharedExpertFwdOp | 0 | 缺可归属的编译程序 | — | — | 已有测试覆盖内部组件，仍缺完整算子的调用与参考输出；当前程序与清单项无法可靠对应 |
| TileOps/MoEGroupedGemmFP8FwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/RMSNormFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--RMSNormFwdOp.json>) |
| TileOps/LayerNormFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--LayerNormFwdOp.json>) |
| TileOps/AdaLayerNormFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 3.433% | [运行记录](<运行记录/TileOps--AdaLayerNormFwdOp.json>) |
| TileOps/AdaLayerNormZeroFwdOp | 6 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--AdaLayerNormZeroFwdOp.json>) |
| TileOps/FusedAddLayerNormFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--FusedAddLayerNormFwdOp.json>) |
| TileOps/FusedAddRMSNormFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 0.276% | [运行记录](<运行记录/TileOps--FusedAddRMSNormFwdOp.json>) |
| TileOps/FusedAddRMSNormPerTokenQuantFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/BatchNormFwdOp | 3 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/BatchNormBwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/GroupNormFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--GroupNormFwdOp.json>) |
| TileOps/InstanceNormFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--InstanceNormFwdOp.json>) |
| TileOps/FusedQKNormRoPEFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/AvgPool1dFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--AvgPool1dFwdOp.json>) |
| TileOps/AvgPool2dFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--AvgPool2dFwdOp.json>) |
| TileOps/AvgPool3dFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 0.364% | [运行记录](<运行记录/TileOps--AvgPool3dFwdOp.json>) |
| TileOps/MaxPool1dFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--MaxPool1dFwdOp.json>) |
| TileOps/MaxPool1dIndicesFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0x7fc00000](<运行记录/TileOps--MaxPool1dIndicesFwdOp.json>) |
| TileOps/MaxPool2dFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--MaxPool2dFwdOp.json>) |
| TileOps/MaxPool2dIndicesFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--MaxPool2dIndicesFwdOp.json>) |
| TileOps/MaxPool3dFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 1.762% | [运行记录](<运行记录/TileOps--MaxPool3dFwdOp.json>) |
| TileOps/MaxPool3dIndicesFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--MaxPool3dIndicesFwdOp.json>) |
| TileOps/AdaptiveAvgPool2dFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 10.987% | [运行记录](<运行记录/TileOps--AdaptiveAvgPool2dFwdOp.json>) |
| TileOps/AdaptiveMaxPool2dFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 2.555% | [运行记录](<运行记录/TileOps--AdaptiveMaxPool2dFwdOp.json>) |
| TileOps/AdaptiveMaxPool2dIndicesFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 减少 1.036% | [运行记录](<运行记录/TileOps--AdaptiveMaxPool2dIndicesFwdOp.json>) |
| TileOps/MeanPoolingFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--MeanPoolingFwdOp.json>) |
| TileOps/FP8QuantFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/INT8QuantPerTensorFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试；缺同版本程序与测试标识的对应 |
| TileOps/INT8QuantPerChannelFwdOp | 6 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--INT8QuantPerChannelFwdOp.json>) |
| TileOps/INT8QuantPerBlockFwdOp | 6 | 候选数值通过 | 未见矩阵计算 | 增加 2.485% | [运行记录](<运行记录/TileOps--INT8QuantPerBlockFwdOp.json>) |
| TileOps/INT4QuantPerGroupFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileOps/SmoothQuantFwdOp | 6 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--SmoothQuantFwdOp.json>) |
| TileOps/INT8DequantPerTensorFwdOp | 6 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--INT8DequantPerTensorFwdOp.json>) |
| TileOps/INT8DequantPerChannelFwdOp | 6 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--INT8DequantPerChannelFwdOp.json>) |
| TileOps/INT8DequantPerBlockFwdOp | 6 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--INT8DequantPerBlockFwdOp.json>) |
| TileOps/FP8QuantPerBlockFwdOp | 12 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/SoftmaxFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--SoftmaxFwdOp.json>) |
| TileOps/LogSoftmaxFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 1.348% | [运行记录](<运行记录/TileOps--LogSoftmaxFwdOp.json>) |
| TileOps/LogSumExpFwdOp | 2 | 候选数值通过 | 未见矩阵计算 | 增加 0.212% | [运行记录](<运行记录/TileOps--LogSumExpFwdOp.json>) |
| TileOps/SumFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 1.703% | [运行记录](<运行记录/TileOps--SumFwdOp.json>) |
| TileOps/MeanFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 10.618% | [运行记录](<运行记录/TileOps--MeanFwdOp.json>) |
| TileOps/AmaxFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 18.151% | [运行记录](<运行记录/TileOps--AmaxFwdOp.json>) |
| TileOps/AminFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 19.369% | [运行记录](<运行记录/TileOps--AminFwdOp.json>) |
| TileOps/ProdFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 0.015% | [运行记录](<运行记录/TileOps--ProdFwdOp.json>) |
| TileOps/VarFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 18.818% | [运行记录](<运行记录/TileOps--VarFwdOp.json>) |
| TileOps/StdFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 5.197% | [运行记录](<运行记录/TileOps--StdFwdOp.json>) |
| TileOps/VarMeanFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--VarMeanFwdOp.json>) |
| TileOps/ArgmaxFwdOp | 3 | 候选数值通过 | 未见矩阵计算 | 减少 9.304% | [运行记录](<运行记录/TileOps--ArgmaxFwdOp.json>) |
| TileOps/ArgminFwdOp | 3 | 候选数值通过 | 未见矩阵计算 | 减少 8.975% | [运行记录](<运行记录/TileOps--ArgminFwdOp.json>) |
| TileOps/AllFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0x60](<运行记录/TileOps--AllFwdOp.json>) |
| TileOps/AnyFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0x60](<运行记录/TileOps--AnyFwdOp.json>) |
| TileOps/CountNonzeroFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.021% | [运行记录](<运行记录/TileOps--CountNonzeroFwdOp.json>) |
| TileOps/VectorNormFwdOp | 3 | 候选数值通过 | 未见矩阵计算 | 减少 7.243% | [运行记录](<运行记录/TileOps--VectorNormFwdOp.json>) |
| TileOps/CumsumFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--CumsumFwdOp.json>) |
| TileOps/CumprodFwdOp | 1 | 基线未通过 | — | — | [gem5 报告访存异常，地址 0](<运行记录/TileOps--CumprodFwdOp.json>) |
| TileOps/RoPEFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 减少 5.997% | [运行记录](<运行记录/TileOps--RoPEFwdOp.json>) |
| TileOps/RoPELlama31FwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/YaRNFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/LongRoPEFwdOp | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileOps/RoPENeoxPositionIdsFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--RoPENeoxPositionIdsFwdOp.json>) |
| TileOps/TopKMaskFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/MinPMaskFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/TopPMaskFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/TopKTopPMaskFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/SamplingFromProbsFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/ChainSpeculativeSamplingFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 参数含指针表、特殊类型或未适配的内存布局 |
| TileOps/EngramGateConvFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 增加 1.028% | [运行记录](<运行记录/TileOps--EngramGateConvFwdOp.json>) |
| TileOps/EngramGateConvBwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileOps/EngramDecodeFwdOp | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/MHCPreFwdOp | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileOps/MHCPostFwdOp | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileOps--MHCPostFwdOp.json>) |
| TileOps/HadamardTransformFwdOp | 0 | 缺可归属的编译程序 | — | — | 固定版本清单没有直接对应的 RISC-V 测试 |
| TileKernels/get_engram_fused_weight_kernel | 1 | 候选数值通过 | 是 | 减少 8.62% | [运行记录](<运行记录/TileKernels--get_engram_fused_weight_kernel.json>) |
| TileKernels/get_engram_gate_fwd_kernel | 1 | 候选数值通过 | 是 | 减少 2.206% | [运行记录](<运行记录/TileKernels--get_engram_gate_fwd_kernel.json>) |
| TileKernels/get_engram_gate_bwd_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileKernels/get_engram_grad_w_reduce_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 12.89% | [运行记录](<运行记录/TileKernels--get_engram_grad_w_reduce_kernel.json>) |
| TileKernels/get_engram_hash_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 8.839% | [运行记录](<运行记录/TileKernels--get_engram_hash_kernel.json>) |
| TileKernels/expand_to_mhc_fwd_tl | 1 | 候选数值通过 | 未见矩阵计算 | 增加 9.262% | [运行记录](<运行记录/TileKernels--expand_to_mhc_fwd_tl.json>) |
| TileKernels/expand_to_mhc_bwd_tl | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.204% | [运行记录](<运行记录/TileKernels--expand_to_mhc_bwd_tl.json>) |
| TileKernels/_mhc_head_compute_mix_fwd | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileKernels--_mhc_head_compute_mix_fwd.json>) |
| TileKernels/_mhc_head_compute_mix_bwd | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileKernels/_mhc_multilayer_recompute_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写；输入使用张量地址表，运行前需重建为目标地址 |
| TileKernels/_mhc_fn_normw_merge_fwd | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileKernels--_mhc_fn_normw_merge_fwd.json>) |
| TileKernels/_mhc_fn_normw_merge_bwd | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileKernels--_mhc_fn_normw_merge_bwd.json>) |
| TileKernels/_mhc_pre_norm_fn_fwd_mul | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileKernels/_mhc_pre_norm_fn_fwd_norm | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileKernels/_mhc_pre_norm_fn_bwd_norm | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileKernels/_mhc_pre_norm_fn_bwd_mul | 0 | 缺可归属的编译程序 | — | — | 当前程序与清单项无法可靠对应 |
| TileKernels/_mhc_post_fwd | 1 | 候选数值通过 | 未见矩阵计算 | 减少 20.743% | [运行记录](<运行记录/TileKernels--_mhc_post_fwd.json>) |
| TileKernels/_mhc_post_bwd | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.706% | [运行记录](<运行记录/TileKernels--_mhc_post_bwd.json>) |
| TileKernels/_mhc_pre_apply_mix_fwd | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.964% | [运行记录](<运行记录/TileKernels--_mhc_pre_apply_mix_fwd.json>) |
| TileKernels/_mhc_pre_apply_mix_bwd | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileKernels/_mhc_pre_big_fuse | 1 | 候选数值通过 | 未见矩阵计算 | 减少 5.866% | [运行记录](<运行记录/TileKernels--_mhc_pre_big_fuse.json>) |
| TileKernels/_mhc_pre_split_mixes_fwd | 1 | 候选数值通过 | 未见矩阵计算 | 减少 4.784% | [运行记录](<运行记录/TileKernels--_mhc_pre_split_mixes_fwd.json>) |
| TileKernels/_mhc_pre_split_mixes_bwd | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出 |
| TileKernels/_mhc_sinkhorn_fwd | 1 | 候选数值通过 | 未见矩阵计算 | 减少 1.504% | [运行记录](<运行记录/TileKernels--_mhc_sinkhorn_fwd.json>) |
| TileKernels/_mhc_sinkhorn_bwd | 2 | 候选数值通过 | 未见矩阵计算 | 减少 3.322% | [运行记录](<运行记录/TileKernels--_mhc_sinkhorn_bwd.json>) |
| TileKernels/get_aux_fi_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.371% | [运行记录](<运行记录/TileKernels--get_aux_fi_kernel.json>) |
| TileKernels/get_expand_to_fused_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 增加 31.792% | [运行记录](<运行记录/TileKernels--get_expand_to_fused_kernel.json>) |
| TileKernels/get_get_fused_mapping_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileKernels/get_group_count_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.367% | [运行记录](<运行记录/TileKernels--get_group_count_kernel.json>) |
| TileKernels/get_inplace_unique_group_indices_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 18.734% | [运行记录](<运行记录/TileKernels--get_inplace_unique_group_indices_kernel.json>) |
| TileKernels/get_mask_indices_by_tp_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileKernels--get_mask_indices_by_tp_kernel.json>) |
| TileKernels/get_normalize_weight_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileKernels--get_normalize_weight_kernel.json>) |
| TileKernels/get_reduce_fused_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.365% | [运行记录](<运行记录/TileKernels--get_reduce_fused_kernel.json>) |
| TileKernels/get_top2_sum_gate_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_topk_gate_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 减少 0.017% | [运行记录](<运行记录/TileKernels--get_topk_gate_kernel.json>) |
| TileKernels/get_topk_sum_and_topk_group_idx_kernel | 1 | 候选数值通过 | 未见矩阵计算 | 持平 | [运行记录](<运行记录/TileKernels--get_topk_sum_and_topk_group_idx_kernel.json>) |
| TileKernels/get_cast_back_e5m6_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 多次调用、输入有副作用或独立断言未覆盖全部输出；输入需要类型、布局或地址转换 |
| TileKernels/get_cast_back_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_per_block_cast_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_per_block_cast_lossless_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_per_channel_cast_and_transpose_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_per_channel_cast_fused_kernel | 2 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_per_token_cast_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_per_token_cast_to_e5m6_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 显式传入输出缓冲区，需要标注哪些输入可写 |
| TileKernels/get_swiglu_backward_and_per_token_cast_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_swiglu_forward_and_per_channel_cast_and_transpose_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_swiglu_forward_and_per_token_cast_kernel | 1 | 已关联 RV64 对象，缺完整目标评测 | — | — | 关联程序含 FP8 缓冲区，本版评测器需补对应的数值比较；参数含指针表、特殊类型或未适配的内存布局 |
| TileKernels/get_batched_transpose_kernel | 2 | 候选数值通过 | 是 | 减少 99.885% | [运行记录](<运行记录/TileKernels--get_batched_transpose_kernel.json>) |
