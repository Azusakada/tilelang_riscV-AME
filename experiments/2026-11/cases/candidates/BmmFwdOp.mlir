module {
  func.func @tilelang_entry(%arg0: memref<1x8x16xf32>, %arg1: memref<1x16x8xf32>, %arg2: memref<1x8x8xf32>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 0.000000e+00 : f32
    %alloca = memref.alloca() : memref<8x8xf32>
    %alloca_0 = memref.alloca() : memref<8x8xf32>
    %alloca_1 = memref.alloca() : memref<16x8xf32>
    %alloca_2 = memref.alloca() : memref<8x16xf32>
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<8x16xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<16x8xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<8x8xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca : memref<8x8xf32>)
    scf.for %arg3 = %c0 to %c8 step %c1 {
      scf.for %arg4 = %c0 to %c8 step %c1 {
        memref.store %cst, %alloca[%arg3, %arg4] : memref<8x8xf32>
      }
    }
    %subview = memref.subview %arg0[0, 0, 0] [1, 8, 16] [1, 1, 1] : memref<1x8x16xf32> to memref<8x16xf32, strided<[16, 1]>>
    memref.copy %subview, %alloca_2 : memref<8x16xf32, strided<[16, 1]>> to memref<8x16xf32>
    %subview_3 = memref.subview %arg1[0, 0, 0] [1, 16, 8] [1, 1, 1] : memref<1x16x8xf32> to memref<16x8xf32, strided<[8, 1]>>
    memref.copy %subview_3, %alloca_1 : memref<16x8xf32, strided<[8, 1]>> to memref<16x8xf32>
    linalg.matmul ins(%alloca_2, %alloca_1 : memref<8x16xf32>, memref<16x8xf32>) outs(%alloca : memref<8x8xf32>)
    memref.copy %alloca, %alloca_0 : memref<8x8xf32> to memref<8x8xf32>
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c8, %c8) step (%c1, %c1) {
      %0 = memref.load %alloca_0[%arg3, %arg4] : memref<8x8xf32>
      memref.store %0, %arg2[%c0, %arg3, %arg4] : memref<1x8x8xf32>
      scf.reduce 
    }
    return
  }
}

