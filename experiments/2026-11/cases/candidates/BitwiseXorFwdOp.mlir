!m = !llvm.target<"riscv.ztt.matrix", i32, 4, 4>
module {
  func.func private @bit_block(%left: !llvm.ptr, %right: !llvm.ptr, %out: !llvm.ptr, %fmt: i64) {
    %l = llvm.mlir.undef : !m
    %r = llvm.mlir.undef : !m
    %lc = "ame.msettyp"(%l, %fmt) : (!m, i64) -> !m
    %rc = "ame.msettyp"(%r, %fmt) : (!m, i64) -> !m
    %x = "ame.mls.rm"(%lc, %left) : (!m, !llvm.ptr) -> !m
    %y = "ame.mls.rm"(%rc, %right) : (!m, !llvm.ptr) -> !m
    %sum = "ame.mxor.ew"(%x, %x, %y) : (!m, !m, !m) -> !m
    "ame.mss.rm"(%sum, %out) : (!m, !llvm.ptr) -> ()
    return
  }
  func.func @tilelang_entry(%left: memref<256xi32>, %right: memref<256xi32>, %out: memref<256xi32>) attributes {llvm.emit_c_interface} {
    %zero = arith.constant 0 : index
    %limit = arith.constant 256 : index
    %block = arith.constant 16 : index
    %fmt = arith.constant 1073741856 : i64
    %l = memref.extract_aligned_pointer_as_index %left : memref<256xi32> -> index
    %r = memref.extract_aligned_pointer_as_index %right : memref<256xi32> -> index
    %o = memref.extract_aligned_pointer_as_index %out : memref<256xi32> -> index
    %li = arith.index_cast %l : index to i64
    %ri = arith.index_cast %r : index to i64
    %oi = arith.index_cast %o : index to i64
    %lp = llvm.inttoptr %li : i64 to !llvm.ptr
    %rp = llvm.inttoptr %ri : i64 to !llvm.ptr
    %op = llvm.inttoptr %oi : i64 to !llvm.ptr
    scf.for %i = %zero to %limit step %block {
      %idx = arith.index_cast %i : index to i64
      %a = llvm.getelementptr %lp[%idx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %b = llvm.getelementptr %rp[%idx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %c = llvm.getelementptr %op[%idx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      func.call @bit_block(%a, %b, %c, %fmt) : (!llvm.ptr, !llvm.ptr, !llvm.ptr, i64) -> ()
    }
    return
  }
}
