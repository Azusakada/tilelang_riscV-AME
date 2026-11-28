module {
  func.func @tilelang_entry(%arg0: memref<2x8xf32>, %arg1: memref<2x4xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 2.000000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c2_i32 = arith.constant 2 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<128xf32>
    %alloca_1 = memref.alloca() : memref<8xf32>
    %subview = memref.subview %alloca[0] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg2 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_1 : memref<8xf32>)
      scf.for %arg3 = %c0 to %c128 step %c1 {
        memref.store %cst_0, %alloca[%arg3] : memref<128xf32>
      }
      scf.parallel (%arg3) = (%c0) to (%c2) step (%c1) {
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.muli %0, %c4_i32 : i32
        scf.for %arg4 = %c0 to %c4 step %c1 {
          %2 = arith.index_cast %arg4 : index to i32
          %3 = arith.addi %1, %2 : i32
          %4 = arith.index_cast %3 : i32 to index
          %5 = memref.load %arg0[%arg2, %4] : memref<2x8xf32>
          memref.store %5, %alloca_1[%4] : memref<8xf32>
        }
        scf.reduce 
      }
      scf.parallel (%arg3) = (%c0) to (%c4) step (%c1) {
        memref.store %cst_0, %subview[%c0] : memref<1xf32, strided<[1]>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.muli %0, %c2_i32 : i32
        scf.for %arg4 = %c0 to %c2 step %c1 {
          %4 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
          %5 = arith.index_cast %arg4 : index to i32
          %6 = arith.addi %1, %5 : i32
          %7 = arith.index_cast %6 : i32 to index
          %8 = memref.load %alloca_1[%7] : memref<8xf32>
          %9 = arith.addf %4, %8 : f32
          memref.store %9, %subview[%c0] : memref<1xf32, strided<[1]>>
        }
        %2 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        %3 = arith.divf %2, %cst : f32
        memref.store %3, %arg1[%arg2, %arg3] : memref<2x4xf32>
        scf.reduce 
      }
    }
    return
  }
}

