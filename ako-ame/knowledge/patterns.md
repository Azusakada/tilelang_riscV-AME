# 从张量元素到 AME 操作

转置可按 transpose、transposed store 或 mss.tst 搜索本地指令索引。4×4 块从二维数组读入时，行与行之间的字节数取决于原矩阵的行宽。64 列 FP32 的步长为 256 字节。输出块的行列起点也要互换。下面是项目实验语法，可以复制到普通 MLIR 模块。%fmt 是与目标配置相符的描述符。

    !m = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
    func.func private @tile(%s: !llvm.ptr, %d: !llvm.ptr, %fmt: i64, %stride: i64) {
      %u = llvm.mlir.undef : !m
      %cfg = "ame.msettyp"(%u, %fmt) : (!m, i64) -> !m
      %x = "ame.mls.st"(%cfg, %s, %stride) : (!m, !llvm.ptr, i64) -> !m
      "ame.mss.tst"(%x, %d, %stride) : (!m, !llvm.ptr, i64) -> ()
      return
    }

前缀和用 mprefixadd.row 从每一行的第一个元素重新累计。要求整条数组连续累计时，下一行还要加上前一行的总和。按行前缀和算例为 64 行、每行 4 个整数。

融合权重与 Gate 的输出包含 BF16 与 FP32。改变算子时保留形状、舍入、临时结果、输入别名条件和归约顺序所需的精度。机器编码是否存在、模拟器能否运行、完整调用能否加速，各自有独立证据。
