module {
  func.func @tilelang_entry(%arg0: memref<1024xf32>, %arg1: memref<1024xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c512 = arith.constant 512 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 2.000000e+01 : f32
    %cst_0 = arith.constant 1.000000e+00 : f32
    %cst_1 = arith.constant 1.500000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %c512_i32 = arith.constant 512 : i32
    %cst_2 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_3 = memref.alloca() : memref<512xf32>
    scf.for %arg2 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst_2 : f32) outs(%alloca_3 : memref<512xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca : memref<512xf32>)
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c512_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      scf.for %arg3 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg3, %2 : index
        %4 = memref.load %arg0[%3] : memref<1024xf32>
        memref.store %4, %alloca_3[%arg3] : memref<512xf32>
      }
      scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
        %3 = arith.index_cast %arg3 : index to i32
        %4 = arith.muli %3, %c4_i32 : i32
        %5 = arith.index_cast %arg4 : index to i32
        %6 = arith.addi %4, %5 : i32
        %7 = arith.index_cast %6 : i32 to index
        %8 = memref.load %alloca_3[%7] : memref<512xf32>
        %9 = arith.mulf %8, %cst_1 : f32
        %10 = math.exp %9 : f32
        %11 = arith.addf %10, %cst_0 : f32
        %12 = math.log %11 : f32
        %13 = arith.divf %12, %cst_1 : f32
        %14 = arith.cmpf olt, %cst, %9 : f32
        %15 = arith.select %14, %8, %13 : f32
        memref.store %15, %alloca[%7] : memref<512xf32>
        scf.reduce 
      }
      scf.for %arg3 = %c0 to %c512 step %c1 {
        %3 = arith.addi %arg3, %2 : index
        %4 = memref.load %alloca[%arg3] : memref<512xf32>
        memref.store %4, %arg1[%3] : memref<1024xf32>
      }
    }
    return
  }
}

