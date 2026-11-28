module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %c128 = arith.constant 128 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 1.44269502 : f32
    %cst_0 = arith.constant -1.000000e+00 : f32
    %cst_1 = arith.constant 1.000000e+00 : f32
    %c2_i32 = arith.constant 2 : i32
    %cst_2 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %alloca = memref.alloca() : memref<256xf32>
    %alloca_3 = memref.alloca() : memref<256xf32>
    linalg.fill ins(%cst_2 : f32) outs(%alloca_3 : memref<256xf32>)
    linalg.fill ins(%cst_2 : f32) outs(%alloca : memref<256xf32>)
    memref.copy %arg0, %alloca_3 : memref<256xf32> to memref<256xf32>
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c128, %c2) step (%c1, %c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c2_i32 : i32
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_3[%4] : memref<256xf32>
      %6 = arith.mulf %5, %cst_0 : f32
      %7 = arith.mulf %6, %cst : f32
      %8 = math.exp2 %7 : f32
      %9 = arith.addf %8, %cst_1 : f32
      %10 = arith.divf %5, %9 : f32
      memref.store %10, %alloca[%4] : memref<256xf32>
      scf.reduce 
    }
    memref.copy %alloca, %arg1 : memref<256xf32> to memref<256xf32>
    return
  }
}

