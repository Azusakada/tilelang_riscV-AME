module {
  func.func @tilelang_entry(%arg0: memref<1x4x1x4xf32>, %arg1: memref<1x4x1x4xf32>, %arg2: memref<1x4x1x4xf32>, %arg3: memref<1x4x1x4xf32>, %arg4: memref<1x1x4xf32>, %arg5: memref<1x1x4xf32>, %arg6: memref<1x4x1x4xf32>, %arg7: memref<1x4x1x4xf32>, %arg8: memref<1x4x1x4xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %cst = arith.constant 5.000000e-01 : f32
    %cst_0 = arith.constant 0.72134751 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 0.000000e+00 : f32
    %alloca = memref.alloca() : memref<4x4xf32>
    %alloca_2 = memref.alloca() : memref<4x4xf32>
    %alloca_3 = memref.alloca() : memref<4x4xf32>
    %alloca_4 = memref.alloca() : memref<4x4xf32>
    %alloca_5 = memref.alloca() : memref<4x4xf32>
    %alloca_6 = memref.alloca() : memref<4x4xf32>
    %alloca_7 = memref.alloca() : memref<4x4xf32>
    %alloca_8 = memref.alloca() : memref<4x4xf32>
    %alloca_9 = memref.alloca() : memref<4x4xf32>
    %alloca_10 = memref.alloca() : memref<4x4xf32>
    %alloca_11 = memref.alloca() : memref<4x4xf32>
    %alloca_12 = memref.alloca() : memref<4xf32>
    %alloca_13 = memref.alloca() : memref<4xf32>
    %alloca_14 = memref.alloca() : memref<4x4xf32>
    %alloca_15 = memref.alloca() : memref<4x4xf32>
    %alloca_16 = memref.alloca() : memref<4x4xf32>
    %alloca_17 = memref.alloca() : memref<4x4xf32>
    linalg.fill ins(%cst_1 : f32) outs(%alloca_17 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_16 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_15 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_14 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_13 : memref<4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_12 : memref<4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_11 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_10 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_9 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_8 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_7 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_6 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_5 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_4 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_3 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_2 : memref<4x4xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca : memref<4x4xf32>)
    %subview = memref.subview %arg1[0, 0, 0, 0] [1, 4, 1, 4] [1, 1, 1, 1] : memref<1x4x1x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %subview, %alloca_17 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32>
    %subview_18 = memref.subview %arg2[0, 0, 0, 0] [1, 4, 1, 4] [1, 1, 1, 1] : memref<1x4x1x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %subview_18, %alloca_14 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32>
    scf.for %arg9 = %c0 to %c4 step %c1 {
      scf.for %arg10 = %c0 to %c4 step %c1 {
        memref.store %cst_1, %alloca_3[%arg9, %arg10] : memref<4x4xf32>
      }
    }
    scf.for %arg9 = %c0 to %c4 step %c1 {
      scf.for %arg10 = %c0 to %c4 step %c1 {
        memref.store %cst_1, %alloca_2[%arg9, %arg10] : memref<4x4xf32>
      }
    }
    %subview_19 = memref.subview %arg0[0, 0, 0, 0] [1, 4, 1, 4] [1, 1, 1, 1] : memref<1x4x1x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %subview_19, %alloca_15 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32>
    scf.for %arg9 = %c0 to %c4 step %c1 {
      scf.for %arg10 = %c0 to %c4 step %c1 {
        memref.store %cst_1, %alloca_7[%arg9, %arg10] : memref<4x4xf32>
      }
    }
    linalg.matmul_transpose_b ins(%alloca_17, %alloca_15 : memref<4x4xf32>, memref<4x4xf32>) outs(%alloca_7 : memref<4x4xf32>)
    %subview_20 = memref.subview %arg3[0, 0, 0, 0] [1, 4, 1, 4] [1, 1, 1, 1] : memref<1x4x1x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %subview_20, %alloca_11 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32>
    scf.for %arg9 = %c0 to %c4 step %c1 {
      scf.for %arg10 = %c0 to %c4 step %c1 {
        memref.store %cst_1, %alloca_6[%arg9, %arg10] : memref<4x4xf32>
      }
    }
    linalg.matmul_transpose_b ins(%alloca_14, %alloca_11 : memref<4x4xf32>, memref<4x4xf32>) outs(%alloca_6 : memref<4x4xf32>)
    %subview_21 = memref.subview %arg4[0, 0, 0] [1, 1, 4] [1, 1, 1] : memref<1x1x4xf32> to memref<4xf32, strided<[1]>>
    memref.copy %subview_21, %alloca_13 : memref<4xf32, strided<[1]>> to memref<4xf32>
    scf.parallel (%arg9, %arg10) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
      %0 = memref.load %alloca_7[%arg9, %arg10] : memref<4x4xf32>
      %1 = arith.mulf %0, %cst_0 : f32
      %2 = memref.load %alloca_13[%arg10] : memref<4xf32>
      %3 = arith.subf %1, %2 : f32
      %4 = math.exp2 %3 : f32
      memref.store %4, %alloca_7[%arg9, %arg10] : memref<4x4xf32>
      scf.reduce 
    }
    memref.copy %alloca_7, %alloca_5 : memref<4x4xf32> to memref<4x4xf32>
    linalg.matmul ins(%alloca_5, %alloca_11 : memref<4x4xf32>, memref<4x4xf32>) outs(%alloca_3 : memref<4x4xf32>)
    %subview_22 = memref.subview %arg5[0, 0, 0] [1, 1, 4] [1, 1, 1] : memref<1x1x4xf32> to memref<4xf32, strided<[1]>>
    memref.copy %subview_22, %alloca_12 : memref<4xf32, strided<[1]>> to memref<4xf32>
    scf.parallel (%arg9, %arg10) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
      %0 = memref.load %alloca_7[%arg9, %arg10] : memref<4x4xf32>
      %1 = memref.load %alloca_6[%arg9, %arg10] : memref<4x4xf32>
      %2 = memref.load %alloca_12[%arg10] : memref<4xf32>
      %3 = arith.subf %1, %2 : f32
      %4 = arith.mulf %0, %3 : f32
      %5 = arith.mulf %4, %cst : f32
      memref.store %5, %alloca_4[%arg9, %arg10] : memref<4x4xf32>
      scf.reduce 
    }
    linalg.matmul ins(%alloca_4, %alloca_15 : memref<4x4xf32>, memref<4x4xf32>) outs(%alloca_2 : memref<4x4xf32>)
    memref.copy %alloca_4, %alloca_16 : memref<4x4xf32> to memref<4x4xf32>
    scf.for %arg9 = %c0 to %c4 step %c1 {
      scf.for %arg10 = %c0 to %c4 step %c1 {
        memref.store %cst_1, %alloca[%arg9, %arg10] : memref<4x4xf32>
      }
    }
    linalg.matmul_transpose_a ins(%alloca_16, %alloca_17 : memref<4x4xf32>, memref<4x4xf32>) outs(%alloca : memref<4x4xf32>)
    memref.copy %alloca, %alloca_10 : memref<4x4xf32> to memref<4x4xf32>
    scf.for %arg9 = %c0 to %c4 step %c1 {
      scf.for %arg10 = %c0 to %c4 step %c1 {
        %0 = memref.load %alloca_10[%arg9, %arg10] : memref<4x4xf32>
        %1 = memref.load %arg6[%c0, %arg9, %c0, %arg10] : memref<1x4x1x4xf32>
        %2 = arith.addf %1, %0 : f32
        memref.store %2, %arg6[%c0, %arg9, %c0, %arg10] : memref<1x4x1x4xf32>
      }
    }
    memref.copy %alloca_3, %alloca_9 : memref<4x4xf32> to memref<4x4xf32>
    %subview_23 = memref.subview %arg8[0, 0, 0, 0] [1, 4, 1, 4] [1, 1, 1, 1] : memref<1x4x1x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %alloca_9, %subview_23 : memref<4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %alloca_2, %alloca_8 : memref<4x4xf32> to memref<4x4xf32>
    %subview_24 = memref.subview %arg7[0, 0, 0, 0] [1, 4, 1, 4] [1, 1, 1, 1] : memref<1x4x1x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    memref.copy %alloca_8, %subview_24 : memref<4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    return
  }
}

