module {
  func.func @tilelang_entry(%arg0: memref<1x512xf32>, %arg1: memref<1x256xf32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %cst = arith.constant 1.44269502 : f32
    %cst_0 = arith.constant -1.000000e+00 : f32
    %cst_1 = arith.constant 1.000000e+00 : f32
    %c256_i32 = arith.constant 256 : i32
    %c2_i32 = arith.constant 2 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c128, %c2) step (%c1, %c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c2_i32 : i32
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %arg0[%c0, %4] : memref<1x512xf32>
      %6 = arith.addi %3, %c256_i32 : i32
      %7 = arith.index_cast %6 : i32 to index
      %8 = memref.load %arg0[%c0, %7] : memref<1x512xf32>
      %9 = arith.mulf %5, %cst_0 : f32
      %10 = arith.mulf %9, %cst : f32
      %11 = math.exp2 %10 : f32
      %12 = arith.addf %11, %cst_1 : f32
      %13 = arith.divf %5, %12 : f32
      %14 = arith.mulf %13, %8 : f32
      memref.store %14, %arg1[%c0, %4] : memref<1x256xf32>
      scf.reduce 
    }
    return
  }
}

