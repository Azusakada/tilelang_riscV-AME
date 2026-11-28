module {
  func.func @tilelang_entry(%arg0: memref<2048xf32>, %arg1: memref<2048xf32>, %arg2: memref<2048xf32>, %arg3: memref<2048xf32>) attributes {llvm.emit_c_interface} {
    %c128 = arith.constant 128 : index
    %c512 = arith.constant 512 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0x7FC00000 : f32
    %c512_i32 = arith.constant 512 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c4_i32 = arith.constant 4 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_1 = memref.alloca() : memref<512xf32>
    %alloca_2 = memref.alloca() : memref<512xf32>
    scf.for %arg4 = %c0 to %c4 step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_2 : memref<512xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_1 : memref<512xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca : memref<512xf32>)
      %0 = arith.index_cast %arg4 : index to i32
      %1 = arith.muli %0, %c512_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg5, %2 : index
        %4 = memref.load %arg0[%3] : memref<2048xf32>
        memref.store %4, %alloca_2[%arg5] : memref<512xf32>
      }
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg5, %2 : index
        %4 = memref.load %arg1[%3] : memref<2048xf32>
        memref.store %4, %alloca_1[%arg5] : memref<512xf32>
      }
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg5, %2 : index
        %4 = memref.load %arg2[%3] : memref<2048xf32>
        memref.store %4, %alloca[%arg5] : memref<512xf32>
      }
      scf.parallel (%arg5, %arg6) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
        %3 = arith.index_cast %arg5 : index to i32
        %4 = arith.muli %3, %c4_i32 : i32
        %5 = arith.index_cast %arg6 : index to i32
        %6 = arith.addi %4, %5 : i32
        %7 = arith.index_cast %6 : i32 to index
        %8 = memref.load %alloca_2[%7] : memref<512xf32>
        %9 = memref.load %alloca_1[%7] : memref<512xf32>
        %10 = memref.load %alloca[%7] : memref<512xf32>
        %11 = arith.cmpf uno, %8, %8 : f32
        %12 = arith.cmpf uno, %9, %9 : f32
        %13 = arith.ori %11, %12 : i1
        %14 = scf.if %13 -> (f32) {
          scf.yield %cst : f32
        } else {
          %19 = arith.cmpf ogt, %8, %9 : f32
          %20 = arith.select %19, %8, %9 : f32
          scf.yield %20 : f32
        }
        %15 = arith.cmpf uno, %14, %14 : f32
        %16 = arith.cmpf uno, %10, %10 : f32
        %17 = arith.ori %15, %16 : i1
        %18 = scf.if %17 -> (f32) {
          scf.yield %cst : f32
        } else {
          %19 = arith.cmpf olt, %14, %10 : f32
          %20 = arith.select %19, %14, %10 : f32
          scf.yield %20 : f32
        }
        memref.store %18, %alloca_2[%7] : memref<512xf32>
        scf.reduce 
      }
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg5, %2 : index
        %4 = memref.load %alloca_2[%arg5] : memref<512xf32>
        memref.store %4, %arg3[%3] : memref<2048xf32>
      }
    }
    return
  }
}

