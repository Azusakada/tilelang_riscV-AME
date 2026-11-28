module {
  func.func @kernel(%s: !llvm.ptr, %d: !llvm.ptr) {
    %z = arith.constant 0 : index
    %one = arith.constant 1 : index
    %four = arith.constant 4 : index
    %sixteen = arith.constant 16 : index
    %n = arith.constant 256 : index
    %side = arith.constant 64 : index
    %batch = arith.constant 2 : index
    %matrix = arith.constant 4096 : index
    scf.for %b = %z to %batch step %one {
      %base = arith.muli %b, %matrix : index
      scf.for %i = %z to %side step %one {
        scf.for %j = %z to %side step %one {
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
    %v = llvm.load %sxp : !llvm.ptr -> i32
    llvm.store %v, %dyp : i32, !llvm.ptr
        }
      }
    }
    return
  }
}
