module {
  func.func @tilelang_entry(%arg0: memref<1024xf32>, %arg1: memref<1024xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c256 = arith.constant 256 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 1.000000e+00 : f32
    %cst_0 = arith.constant 1.250000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_1 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %alloca = memref.alloca() : memref<1024xf32>
    %alloca_2 = memref.alloca() : memref<1024xf32>
    linalg.fill ins(%cst_1 : f32) outs(%alloca_2 : memref<1024xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca : memref<1024xf32>)
    memref.copy %arg0, %alloca_2 : memref<1024xf32> to memref<1024xf32>
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c256, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c4_i32 : i32
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_2[%4] : memref<1024xf32>
      %6 = arith.cmpf olt, %cst_1, %5 : f32
      %7 = scf.if %6 -> (f32) {
        %8 = memref.load %alloca_2[%4] : memref<1024xf32>
        scf.yield %8 : f32
      } else {
        %8 = memref.load %alloca_2[%4] : memref<1024xf32>
        %9 = math.exp %8 : f32
        %10 = arith.subf %9, %cst : f32
        %11 = arith.mulf %10, %cst_0 : f32
        scf.yield %11 : f32
      }
      memref.store %7, %alloca[%4] : memref<1024xf32>
      scf.reduce 
    }
    memref.copy %alloca, %arg1 : memref<1024xf32> to memref<1024xf32>
    return
  }
}

