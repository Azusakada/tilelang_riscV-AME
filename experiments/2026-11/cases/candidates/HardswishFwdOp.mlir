module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c256 = arith.constant 256 : index
    %c512 = arith.constant 512 : index
    %cst = arith.constant 0.166666672 : f32
    %cst_0 = arith.constant 6.000000e+00 : f32
    %cst_1 = arith.constant 3.000000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_2 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_3 = memref.alloca() : memref<512xf32>
    linalg.fill ins(%cst_2 : f32) outs(%alloca_3 : memref<512xf32>)
    linalg.fill ins(%cst_2 : f32) outs(%alloca : memref<512xf32>)
    scf.for %arg2 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg2, %c256 : index
      %1 = scf.if %0 -> (f32) {
        %2 = memref.load %arg0[%arg2] : memref<256xf32>
        scf.yield %2 : f32
      } else {
        scf.yield %cst_2 : f32
      }
      memref.store %1, %alloca_3[%arg2] : memref<512xf32>
    }
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c4_i32 : i32
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_3[%4] : memref<512xf32>
      %6 = arith.addf %5, %cst_1 : f32
      %7 = arith.cmpf ogt, %6, %cst_2 : f32
      %8 = arith.select %7, %6, %cst_2 : f32
      %9 = arith.cmpf olt, %8, %cst_0 : f32
      %10 = arith.select %9, %8, %cst_0 : f32
      %11 = arith.mulf %5, %10 : f32
      %12 = arith.mulf %11, %cst : f32
      memref.store %12, %alloca[%4] : memref<512xf32>
      scf.reduce 
    }
    scf.for %arg2 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg2, %c256 : index
      scf.if %0 {
        %1 = memref.load %alloca[%arg2] : memref<512xf32>
        memref.store %1, %arg1[%arg2] : memref<256xf32>
      }
    }
    return
  }
}

