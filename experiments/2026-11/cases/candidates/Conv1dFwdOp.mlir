module {
  func.func @tilelang_entry(%arg0: memref<1x4x8xf32>, %arg1: memref<4x12xf32>, %arg2: memref<1x4x8xf32>) attributes {llvm.emit_c_interface} {
    %c12 = arith.constant 12 : index
    %c8 = arith.constant 8 : index
    %c4 = arith.constant 4 : index
    %c9_i32 = arith.constant 9 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1 = arith.constant 1 : index
    %c1_i32 = arith.constant 1 : i32
    %c0 = arith.constant 0 : index
    %cst = arith.constant 0.000000e+00 : f32
    %alloca = memref.alloca() : memref<4x8xf32>
    %alloca_0 = memref.alloca() : memref<4x8xf32>
    %alloca_1 = memref.alloca() : memref<12x8xf32>
    %alloca_2 = memref.alloca() : memref<4x12xf32>
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4x12xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<12x8xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<4x8xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca : memref<4x8xf32>)
    scf.for %arg3 = %c0 to %c4 step %c1 {
      scf.for %arg4 = %c0 to %c8 step %c1 {
        memref.store %cst, %alloca[%arg3, %arg4] : memref<4x8xf32>
      }
    }
    memref.copy %arg1, %alloca_2 : memref<4x12xf32> to memref<4x12xf32>
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c12, %c8) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.floordivsi %0, %c4_i32 : i32
      %2 = arith.index_cast %arg4 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.cmpi sge, %3, %c1_i32 : i32
      %5 = arith.cmpi slt, %3, %c9_i32 : i32
      %6 = arith.andi %4, %5 : i1
      %7 = scf.if %6 -> (f32) {
        %8 = arith.muli %1, %c4_i32 : i32
        %9 = arith.subi %0, %8 : i32
        %10 = arith.index_cast %9 : i32 to index
        %11 = arith.subi %3, %c1_i32 : i32
        %12 = arith.index_cast %11 : i32 to index
        %13 = memref.load %arg0[%c0, %10, %12] : memref<1x4x8xf32>
        scf.yield %13 : f32
      } else {
        scf.yield %cst : f32
      }
      memref.store %7, %alloca_1[%arg3, %arg4] : memref<12x8xf32>
      scf.reduce 
    }
    linalg.matmul ins(%alloca_2, %alloca_1 : memref<4x12xf32>, memref<12x8xf32>) outs(%alloca : memref<4x8xf32>)
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c4, %c8) step (%c1, %c1) {
      %0 = memref.load %alloca[%arg3, %arg4] : memref<4x8xf32>
      memref.store %0, %alloca_0[%arg3, %arg4] : memref<4x8xf32>
      scf.reduce 
    }
    %subview = memref.subview %arg2[0, 0, 0] [1, 4, 8] [1, 1, 1] : memref<1x4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
    memref.copy %alloca_0, %subview : memref<4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
    return
  }
}

