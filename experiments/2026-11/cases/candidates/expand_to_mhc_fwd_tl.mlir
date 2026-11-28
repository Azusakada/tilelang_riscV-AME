module {
  func.func @tilelang_entry(%arg0: memref<?x16xbf16>, %arg1: memref<?x3x16xbf16>) attributes {llvm.emit_c_interface} {
    %c3 = arith.constant 3 : index
    %c16 = arith.constant 16 : index
    %c128 = arith.constant 128 : index
    %c32 = arith.constant 32 : index
    %c16_i32 = arith.constant 16 : i32
    %cst = arith.constant 0.000000e+00 : bf16
    %c1 = arith.constant 1 : index
    %c32_i32 = arith.constant 32 : i32
    %c31_i32 = arith.constant 31 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<32x128xbf16>
    %dim = memref.dim %arg0, %c0 : memref<?x16xbf16>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c31_i32 : i32
    %2 = arith.floordivsi %1, %c32_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    scf.for %arg2 = %c0 to %3 step %c1 {
      linalg.fill ins(%cst : bf16) outs(%alloca : memref<32x128xbf16>)
      %4 = arith.index_cast %arg2 : index to i32
      %5 = arith.muli %4, %c32_i32 : i32
      %6 = arith.index_cast %5 : i32 to index
      scf.for %arg3 = %c0 to %c32 step %c1 {
        %7 = arith.addi %arg3, %6 : index
        scf.for %arg4 = %c0 to %c128 step %c1 {
          %8 = arith.cmpi slt, %7, %dim : index
          %9 = arith.cmpi slt, %arg4, %c16 : index
          %10 = arith.andi %8, %9 : i1
          %11 = scf.if %10 -> (bf16) {
            %12 = memref.load %arg0[%7, %arg4] : memref<?x16xbf16>
            scf.yield %12 : bf16
          } else {
            scf.yield %cst : bf16
          }
          memref.store %11, %alloca[%arg3, %arg4] : memref<32x128xbf16>
        }
      }
      scf.for %arg3 = %c0 to %c3 step %c1 {
        scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c32, %c128) step (%c1, %c1) {
          %7 = arith.index_cast %arg4 : index to i32
          %8 = arith.addi %5, %7 : i32
          %9 = arith.cmpi slt, %8, %0 : i32
          %10 = arith.index_cast %arg5 : index to i32
          %11 = arith.cmpi slt, %10, %c16_i32 : i32
          %12 = arith.andi %9, %11 : i1
          scf.if %12 {
            %13 = arith.index_cast %8 : i32 to index
            %14 = memref.load %alloca[%arg4, %arg5] : memref<32x128xbf16>
            memref.store %14, %arg1[%13, %arg3, %arg5] : memref<?x3x16xbf16>
          }
          scf.reduce 
        }
      }
    }
    return
  }
}

