module {
  func.func @tilelang_entry(%arg0: memref<2x8xf32>, %arg1: memref<2x4xf32>, %arg2: memref<2x32xf32>, %arg3: memref<2x32xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c2 = arith.constant 2 : index
    %c8_i32 = arith.constant 8 : i32
    %c4_i32 = arith.constant 4 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<16xf32>
    %alloca_0 = memref.alloca() : memref<4x4xf32>
    %alloca_1 = memref.alloca() : memref<4xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    scf.for %arg4 = %c0 to %c2 step %c1 {
      scf.for %arg5 = %c0 to %c2 step %c1 {
        linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4xf32>)
        linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<4xf32>)
        linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<4x4xf32>)
        linalg.fill ins(%cst : f32) outs(%alloca : memref<16xf32>)
        scf.parallel (%arg6) = (%c0) to (%c4) step (%c1) {
          %2 = memref.load %arg1[%arg4, %arg6] : memref<2x4xf32>
          memref.store %2, %alloca_2[%arg6] : memref<4xf32>
          scf.reduce 
        }
        %0 = arith.index_cast %arg5 : index to i32
        %1 = arith.muli %0, %c4_i32 : i32
        scf.parallel (%arg6) = (%c0) to (%c4) step (%c1) {
          %2 = arith.index_cast %arg6 : index to i32
          %3 = arith.addi %1, %2 : i32
          %4 = arith.index_cast %3 : i32 to index
          %5 = memref.load %arg0[%arg4, %4] : memref<2x8xf32>
          memref.store %5, %alloca_1[%arg6] : memref<4xf32>
          scf.reduce 
        }
        scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
          %2 = arith.index_cast %arg6 : index to i32
          %3 = arith.muli %2, %c8_i32 : i32
          %4 = arith.addi %3, %1 : i32
          %5 = arith.index_cast %arg7 : index to i32
          %6 = arith.addi %4, %5 : i32
          %7 = arith.index_cast %6 : i32 to index
          %8 = memref.load %arg2[%arg4, %7] : memref<2x32xf32>
          memref.store %8, %alloca_0[%arg6, %arg7] : memref<4x4xf32>
          scf.reduce 
        }
        scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
          %2 = arith.index_cast %arg6 : index to i32
          %3 = arith.muli %2, %c4_i32 : i32
          %4 = arith.index_cast %arg7 : index to i32
          %5 = arith.addi %3, %4 : i32
          %6 = arith.index_cast %5 : i32 to index
          %7 = memref.load %alloca_2[%arg6] : memref<4xf32>
          %8 = memref.load %alloca_1[%arg7] : memref<4xf32>
          %9 = arith.mulf %7, %8 : f32
          %10 = memref.load %alloca_0[%arg6, %arg7] : memref<4x4xf32>
          %11 = arith.addf %9, %10 : f32
          memref.store %11, %alloca[%6] : memref<16xf32>
          %12 = arith.muli %2, %c8_i32 : i32
          %13 = arith.addi %12, %1 : i32
          %14 = arith.addi %13, %4 : i32
          %15 = arith.index_cast %14 : i32 to index
          %16 = memref.load %alloca[%6] : memref<16xf32>
          memref.store %16, %arg3[%arg4, %15] : memref<2x32xf32>
          scf.reduce 
        }
      }
    }
    return
  }
}

