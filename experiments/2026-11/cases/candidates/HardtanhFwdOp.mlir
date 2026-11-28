module {
  func.func @tilelang_entry(%arg0: memref<1024xf32>, %arg1: memref<1024xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c256 = arith.constant 256 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 1.250000e+00 : f32
    %cst_0 = arith.constant 0x7FC00000 : f32
    %cst_1 = arith.constant -7.500000e-01 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_2 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %alloca = memref.alloca() : memref<1024xf32>
    %alloca_3 = memref.alloca() : memref<1024xf32>
    linalg.fill ins(%cst_2 : f32) outs(%alloca_3 : memref<1024xf32>)
    linalg.fill ins(%cst_2 : f32) outs(%alloca : memref<1024xf32>)
    memref.copy %arg0, %alloca_3 : memref<1024xf32> to memref<1024xf32>
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c256, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c4_i32 : i32
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_3[%4] : memref<1024xf32>
      %6 = arith.cmpf uno, %5, %5 : f32
      %7 = scf.if %6 -> (f32) {
        scf.yield %cst_0 : f32
      } else {
        %10 = arith.cmpf ogt, %5, %cst_1 : f32
        %11 = arith.select %10, %5, %cst_1 : f32
        scf.yield %11 : f32
      }
      %8 = arith.cmpf uno, %7, %7 : f32
      %9 = scf.if %8 -> (f32) {
        scf.yield %cst_0 : f32
      } else {
        %10 = arith.cmpf olt, %7, %cst : f32
        %11 = arith.select %10, %7, %cst : f32
        scf.yield %11 : f32
      }
      memref.store %9, %alloca[%4] : memref<1024xf32>
      scf.reduce 
    }
    memref.copy %alloca, %arg1 : memref<1024xf32> to memref<1024xf32>
    return
  }
}

