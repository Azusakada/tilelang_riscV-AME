module {
  func.func @kernel(%s: !llvm.ptr, %d: !llvm.ptr) {
    %z = arith.constant 0 : index
    %one = arith.constant 1 : index
    %four = arith.constant 4 : index
    %sixteen = arith.constant 16 : index
    %n = arith.constant 256 : index
    %zero = arith.constant 0 : i32
    scf.for %i = %z to %n step %four {
      %sum = scf.for %j = %z to %four step %one iter_args(%acc = %zero) -> i32 {
        %x = arith.addi %i, %j : index
    %sx = arith.index_cast %x : index to i64
    %sxp = llvm.getelementptr %s[%sx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    %dy = arith.index_cast %x : index to i64
    %dyp = llvm.getelementptr %d[%dy] : (!llvm.ptr, i64) -> !llvm.ptr, i32
        %v = llvm.load %sxp : !llvm.ptr -> i32
        %next = arith.addi %v, %acc : i32
        llvm.store %next, %dyp : i32, !llvm.ptr
        scf.yield %next : i32
      }
    }
    return
  }
}
