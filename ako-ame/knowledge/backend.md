# 这台评测机能编译什么

打开工作区的 case.json 查看 backend，打开 source/fixture.json 查看接口测试和输出。算子实现在 solution/kernel.mlir。以下名称中的 MLIR 指编译器用来表达循环、内存访问和矩阵操作的中间代码。

## ztt

普通 func、scf、arith、memref、llvm 走 MLIR/LLVM。矩阵部分可以新建直线 func.func 辅助函数，接受最多 8 个 !llvm.ptr 或 i64 参数，返回 void 或一个 i64。这里的 "ame.*" 是本项目为实验定义的通用 MLIR 操作拼写。Buddy 的注册方言有自己的类型、校验和转换 pass。

参考 patterns.md。操作名使用 ame. 加规范助记符，生命周期直接写 ame.acquire、ame.release。!llvm.target<"riscv.ztt.matrix", T, 4, 4> 表示一个矩阵值，将 matrix 改成 acc 表示累加寄存器。当前寄存器分配以 4×4 块为单位，接受 i8、i16、i32、bf16、f16、f32 的容器。元素格式及硬件布局由运行时描述符决定，每个组合需要独立验证。每个辅助函数最多分配八组对齐的矩阵寄存器和四个累加寄存器。

按 knowledge/boscztt-v0.6.json 的 args 顺序传参。matrix/set 首个操作数表示要更新的寄存器，并返回更新后的矩阵值。store 不返回值。get/extract/acquire 返回 i64，省略 args 中用于编码返回值的 rd。zip 输入两个不同矩阵并返回两个更新后的值（用 %pair:2 接收，后续取 %pair#0 和 %pair#1）。旧值仍然要使用时需要独立寄存器。release 没有参数和结果。内置评测驱动已管理设备的获取和释放。

全部 138 项通过编码对照和生成 RV64 对象测试。对算子报告数值和周期，须实际执行该算子。根据本项目 gem5 配置使用描述符，规范和 LLVM 文档涉及多种硬件配置。

## engram

历史代码使用 bosc_ame 的 mlce32.m、mfmul.f.mm、msce32.m。保留其旧辅助函数可复现实验；可以替换这些函数，或加入上述 ame.* 直线辅助函数，修改周围普通 MLIR。controls/weight-ztt.mlir 给出完整迁移对照。

## native

使用所安装版本的 MLIR 或 Buddy 解析器、转换 pass 及 LLVM 后端。可在可信算例 fixture.json 设置 pipeline、plugins、dialect_plugins、llc_args。AME_NATIVE_OPT 和 AME_NATIVE_TRANSLATE 可选择配套可执行文件。原生方言的接受范围取决于这些工具。切换到其他工具链后重测数值结果和基线。
