module {
  func.func @tilelang_entry(%arg0: memref<1x4x4xf32>, %arg1: memref<1x2x4xf32>, %arg2: memref<2xi32>, %arg3: memref<2x2xi32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 5.000000e-01 : f32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c2_i32 = arith.constant 2 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<4xf32>
    scf.for %arg4 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca : memref<4xf32>)
      scf.for %arg5 = %c0 to %c4 step %c1 {
        memref.store %cst_0, %alloca[%arg5] : memref<4xf32>
      }
      %0 = arith.index_cast %arg4 : index to i32
      %1 = arith.muli %0, %c2_i32 : i32
      scf.for %arg5 = %c0 to %c2 step %c1 {
        %2 = arith.index_cast %arg5 : index to i32
        %3 = arith.addi %1, %2 : i32
        %4 = arith.index_cast %3 : i32 to index
        scf.parallel (%arg6) = (%c0) to (%c4) step (%c1) {
          %5 = memref.load %alloca[%arg6] : memref<4xf32>
          %6 = memref.load %arg0[%c0, %4, %arg6] : memref<1x4x4xf32>
          %7 = arith.addf %5, %6 : f32
          memref.store %7, %alloca[%arg6] : memref<4xf32>
          scf.reduce 
        }
      }
      scf.parallel (%arg5) = (%c0) to (%c4) step (%c1) {
        %2 = memref.load %alloca[%arg5] : memref<4xf32>
        %3 = arith.mulf %2, %cst : f32
        memref.store %3, %arg1[%c0, %arg4, %arg5] : memref<1x2x4xf32>
        scf.reduce 
      }
    }
    return
  }
}

