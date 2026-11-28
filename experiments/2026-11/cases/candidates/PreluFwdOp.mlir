module {
  func.func @tilelang_entry(%arg0: memref<1024xf32>, %arg1: memref<4xf32>, %arg2: memref<1024xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c512 = arith.constant 512 : index
    %c2 = arith.constant 2 : index
    %c16_i32 = arith.constant 16 : i32
    %c64_i32 = arith.constant 64 : i32
    %c4_i32 = arith.constant 4 : i32
    %c512_i32 = arith.constant 512 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    scf.for %arg3 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<512xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca : memref<512xf32>)
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.muli %0, %c512_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      scf.for %arg4 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg4, %2 : index
        %4 = memref.load %arg0[%3] : memref<1024xf32>
        memref.store %4, %alloca_0[%arg4] : memref<512xf32>
      }
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
        %3 = arith.index_cast %arg4 : index to i32
        %4 = arith.muli %3, %c4_i32 : i32
        %5 = arith.index_cast %arg5 : index to i32
        %6 = arith.addi %4, %5 : i32
        %7 = arith.index_cast %6 : i32 to index
        %8 = memref.load %alloca_0[%7] : memref<512xf32>
        %9 = arith.floordivsi %3, %c64_i32 : i32
        %10 = arith.muli %9, %c64_i32 : i32
        %11 = arith.subi %3, %10 : i32
        %12 = arith.floordivsi %11, %c16_i32 : i32
        %13 = arith.index_cast %12 : i32 to index
        %14 = memref.load %arg1[%13] : memref<4xf32>
        %15 = arith.cmpf olt, %cst, %8 : f32
        %16 = scf.if %15 -> (f32) {
          scf.yield %8 : f32
        } else {
          %17 = arith.mulf %14, %8 : f32
          scf.yield %17 : f32
        }
        memref.store %16, %alloca[%7] : memref<512xf32>
        scf.reduce 
      }
      scf.for %arg4 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg4, %2 : index
        %4 = memref.load %alloca[%arg4] : memref<512xf32>
        memref.store %4, %arg2[%3] : memref<1024xf32>
      }
    }
    return
  }
}

