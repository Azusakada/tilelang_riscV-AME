module {
  func.func @tilelang_entry(%arg0: memref<1x3x5x5xf32>, %arg1: memref<4x3x2x2xf32>, %arg2: memref<1x4x4x4xf32>) attributes {llvm.emit_c_interface} {
    %c12 = arith.constant 12 : index
    %c16 = arith.constant 16 : index
    %c4 = arith.constant 4 : index
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 0.000000e+00 : f32
    %alloca = memref.alloca() : memref<4x16xf32>
    %alloca_0 = memref.alloca() : memref<4x16xf32>
    %alloca_1 = memref.alloca() : memref<12x16xf32>
    %alloca_2 = memref.alloca() : memref<4x12xf32>
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4x12xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<12x16xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<4x16xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca : memref<4x16xf32>)
    scf.for %arg3 = %c0 to %c4 step %c1 {
      scf.for %arg4 = %c0 to %c16 step %c1 {
        memref.store %cst, %alloca[%arg3, %arg4] : memref<4x16xf32>
      }
    }
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c12, %c16) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.floordivsi %0, %c4_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      %3 = arith.index_cast %arg4 : index to i32
      %4 = arith.floordivsi %3, %c4_i32 : i32
      %5 = arith.muli %1, %c4_i32 : i32
      %6 = arith.subi %0, %5 : i32
      %7 = arith.floordivsi %6, %c2_i32 : i32
      %8 = arith.addi %4, %7 : i32
      %9 = arith.index_cast %8 : i32 to index
      %10 = arith.muli %4, %c4_i32 : i32
      %11 = arith.subi %3, %10 : i32
      %12 = arith.floordivsi %0, %c2_i32 : i32
      %13 = arith.muli %12, %c2_i32 : i32
      %14 = arith.subi %0, %13 : i32
      %15 = arith.addi %11, %14 : i32
      %16 = arith.index_cast %15 : i32 to index
      %17 = memref.load %arg0[%c0, %2, %9, %16] : memref<1x3x5x5xf32>
      memref.store %17, %alloca_1[%arg3, %arg4] : memref<12x16xf32>
      scf.reduce 
    }
    %reinterpret_cast = memref.reinterpret_cast %arg1 to offset: [0], sizes: [4, 12], strides: [12, 1] : memref<4x3x2x2xf32> to memref<4x12xf32>
    memref.copy %reinterpret_cast, %alloca_2 : memref<4x12xf32> to memref<4x12xf32>
    linalg.matmul ins(%alloca_2, %alloca_1 : memref<4x12xf32>, memref<12x16xf32>) outs(%alloca : memref<4x16xf32>)
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c4, %c16) step (%c1, %c1) {
      %0 = memref.load %alloca[%arg3, %arg4] : memref<4x16xf32>
      memref.store %0, %alloca_0[%arg3, %arg4] : memref<4x16xf32>
      scf.reduce 
    }
    %reinterpret_cast_3 = memref.reinterpret_cast %arg2 to offset: [0], sizes: [1, 4, 16], strides: [64, 16, 1] : memref<1x4x4x4xf32> to memref<1x4x16xf32>
    %subview = memref.subview %reinterpret_cast_3[0, 0, 0] [1, 4, 16] [1, 1, 1] : memref<1x4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
    memref.copy %alloca_0, %subview : memref<4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
    return
  }
}

