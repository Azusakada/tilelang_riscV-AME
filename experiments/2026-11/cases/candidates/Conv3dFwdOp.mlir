module {
  func.func @tilelang_entry(%arg0: memref<1x2x3x3x3xf32>, %arg1: memref<4x2x2x2x2xf32>, %arg2: memref<1x4x2x2x2xf32>) attributes {llvm.emit_c_interface} {
    %c16 = arith.constant 16 : index
    %c8 = arith.constant 8 : index
    %c4 = arith.constant 4 : index
    %c2_i32 = arith.constant 2 : i32
    %c8_i32 = arith.constant 8 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 0.000000e+00 : f32
    %alloca = memref.alloca() : memref<4x8xf32>
    %alloca_0 = memref.alloca() : memref<4x8xf32>
    %alloca_1 = memref.alloca() : memref<16x8xf32>
    %alloca_2 = memref.alloca() : memref<4x16xf32>
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4x16xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<16x8xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<4x8xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca : memref<4x8xf32>)
    scf.for %arg3 = %c0 to %c4 step %c1 {
      scf.for %arg4 = %c0 to %c8 step %c1 {
        memref.store %cst, %alloca[%arg3, %arg4] : memref<4x8xf32>
      }
    }
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c16, %c8) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.floordivsi %0, %c8_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      %3 = arith.index_cast %arg4 : index to i32
      %4 = arith.floordivsi %3, %c4_i32 : i32
      %5 = arith.muli %1, %c8_i32 : i32
      %6 = arith.subi %0, %5 : i32
      %7 = arith.floordivsi %6, %c4_i32 : i32
      %8 = arith.addi %4, %7 : i32
      %9 = arith.index_cast %8 : i32 to index
      %10 = arith.muli %4, %c4_i32 : i32
      %11 = arith.subi %3, %10 : i32
      %12 = arith.floordivsi %11, %c2_i32 : i32
      %13 = arith.floordivsi %0, %c4_i32 : i32
      %14 = arith.muli %13, %c4_i32 : i32
      %15 = arith.subi %0, %14 : i32
      %16 = arith.floordivsi %15, %c2_i32 : i32
      %17 = arith.addi %12, %16 : i32
      %18 = arith.index_cast %17 : i32 to index
      %19 = arith.floordivsi %3, %c2_i32 : i32
      %20 = arith.muli %19, %c2_i32 : i32
      %21 = arith.subi %3, %20 : i32
      %22 = arith.floordivsi %0, %c2_i32 : i32
      %23 = arith.muli %22, %c2_i32 : i32
      %24 = arith.subi %0, %23 : i32
      %25 = arith.addi %21, %24 : i32
      %26 = arith.index_cast %25 : i32 to index
      %27 = memref.load %arg0[%c0, %2, %9, %18, %26] : memref<1x2x3x3x3xf32>
      memref.store %27, %alloca_1[%arg3, %arg4] : memref<16x8xf32>
      scf.reduce 
    }
    %reinterpret_cast = memref.reinterpret_cast %arg1 to offset: [0], sizes: [4, 16], strides: [16, 1] : memref<4x2x2x2x2xf32> to memref<4x16xf32>
    memref.copy %reinterpret_cast, %alloca_2 : memref<4x16xf32> to memref<4x16xf32>
    linalg.matmul ins(%alloca_2, %alloca_1 : memref<4x16xf32>, memref<16x8xf32>) outs(%alloca : memref<4x8xf32>)
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c4, %c8) step (%c1, %c1) {
      %0 = memref.load %alloca[%arg3, %arg4] : memref<4x8xf32>
      memref.store %0, %alloca_0[%arg3, %arg4] : memref<4x8xf32>
      scf.reduce 
    }
    %reinterpret_cast_3 = memref.reinterpret_cast %arg2 to offset: [0], sizes: [1, 4, 8], strides: [32, 8, 1] : memref<1x4x2x2x2xf32> to memref<1x4x8xf32>
    %subview = memref.subview %reinterpret_cast_3[0, 0, 0] [1, 4, 8] [1, 1, 1] : memref<1x4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
    memref.copy %alloca_0, %subview : memref<4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
    return
  }
}

