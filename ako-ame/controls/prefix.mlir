!m = !llvm.target<"riscv.ztt.matrix", i32, 4, 4>
module {
  func.func private @tile(%s: !llvm.ptr, %d: !llvm.ptr, %f: i64) {
    %u = llvm.mlir.undef : !m
    %c = "ame.msettyp"(%u, %f) : (!m, i64) -> !m
    %x = llvm.mlir.undef : !m
    %dc = "ame.msettyp"(%x, %f) : (!m, i64) -> !m
    %v = "ame.mls.rm"(%c, %s) : (!m, !llvm.ptr) -> !m
    %sum = "ame.mprefixadd.row"(%dc, %v) : (!m, !m) -> !m
    "ame.mss.rm"(%sum, %d) : (!m, !llvm.ptr) -> ()
    return
  }
  func.func @kernel(%s: !llvm.ptr, %d: !llvm.ptr) {
    %z = arith.constant 0 : index
    %one = arith.constant 1 : index
    %four = arith.constant 4 : index
    %sixteen = arith.constant 16 : index
    %n = arith.constant 256 : index
    %fmt = arith.constant 1073741856 : i64
    scf.for %i = %z to %n step %sixteen {
    %sx = arith.index_cast %i : index to i64
    %sxp = llvm.getelementptr %s[%sx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    %dy = arith.index_cast %i : index to i64
    %dyp = llvm.getelementptr %d[%dy] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    func.call @tile(%sxp, %dyp, %fmt) : (!llvm.ptr, !llvm.ptr, i64) -> ()
    }
    return
  }
}
