!m = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
module {
  func.func private @tile(%s: !llvm.ptr, %d: !llvm.ptr, %f: i64, %stride: i64) {
    %u = llvm.mlir.undef : !m
    %c = "ame.msettyp"(%u, %f) : (!m, i64) -> !m
    %v = "ame.mls.st"(%c, %s, %stride) : (!m, !llvm.ptr, i64) -> !m
    "ame.mss.tst"(%v, %d, %stride) : (!m, !llvm.ptr, i64) -> ()
    return
  }
  func.func @kernel(%s: !llvm.ptr, %d: !llvm.ptr) {
    %z = arith.constant 0 : index
    %one = arith.constant 1 : index
    %four = arith.constant 4 : index
    %sixteen = arith.constant 16 : index
    %n = arith.constant 256 : index
    %fmt = arith.constant 540016928 : i64
    %stride = arith.constant 256 : i64
    %side = arith.constant 64 : index
    %batch = arith.constant 2 : index
    %matrix = arith.constant 4096 : index
    scf.for %b = %z to %batch step %one {
      %base = arith.muli %b, %matrix : index
      scf.for %i = %z to %side step %four {
        scf.for %j = %z to %side step %four {
          %r = arith.muli %i, %side : index
          %c = arith.muli %j, %side : index
          %row = arith.addi %base, %r : index
          %col = arith.addi %base, %c : index
          %x = arith.addi %row, %j : index
          %y = arith.addi %col, %i : index
    %sx = arith.index_cast %x : index to i64
    %sxp = llvm.getelementptr %s[%sx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    %dy = arith.index_cast %y : index to i64
    %dyp = llvm.getelementptr %d[%dy] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    func.call @tile(%sxp, %dyp, %fmt, %stride) : (!llvm.ptr, !llvm.ptr, i64, i64) -> ()
        }
      }
    }
    return
  }
}
