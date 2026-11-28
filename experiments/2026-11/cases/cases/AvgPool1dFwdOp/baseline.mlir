module {
  func.func @tilelang_entry(%arg0: memref<2x8xf32>, %arg1: memref<2x4xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xf32>
    %alloca_0 = memref.alloca() : memref<8xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<8xf32>)
      %c0_i32_1 = arith.constant 0 : i32
      %c0_2 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg3 = %c0_2 to %1 step %c1_3 {
        %c0_4 = arith.constant 0 : index
        %c1_i32_5 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_5 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg4 = %c0_4 to %2 step %c1_6 {
          %c0_7 = arith.constant 0 : index
          %c128_i32 = arith.constant 128 : i32
          %3 = arith.index_cast %c128_i32 : i32 to index
          %c1_8 = arith.constant 1 : index
          scf.for %arg5 = %c0_7 to %3 step %c1_8 {
            %cst_14 = arith.constant 0.000000e+00 : f32
            memref.store %cst_14, %alloca[%arg5] : memref<128xf32>
          }
          %4 = arith.index_cast %c0_i32_1 : i32 to index
          %subview = memref.subview %alloca[%4] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_9 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_9 : i32 to index
          %c2_i32_10 = arith.constant 2 : i32
          %6 = arith.index_cast %c2_i32_10 : i32 to index
          %c1_11 = arith.constant 1 : index
          %7 = arith.addi %5, %6 : index
          scf.parallel (%arg5) = (%5) to (%7) step (%c1_11) {
            %c0_i32_14 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_14 : i32 to index
            %c4_i32_15 = arith.constant 4 : i32
            %12 = arith.index_cast %c4_i32_15 : i32 to index
            %c1_16 = arith.constant 1 : index
            %13 = arith.addi %11, %12 : index
            scf.for %arg6 = %11 to %13 step %c1_16 {
              %14 = arith.index_cast %arg5 : index to i32
              %c4_i32_17 = arith.constant 4 : i32
              %15 = arith.muli %14, %c4_i32_17 : i32
              %16 = arith.index_cast %arg6 : index to i32
              %17 = arith.addi %15, %16 : i32
              %18 = arith.index_cast %17 : i32 to index
              %19 = arith.index_cast %arg5 : index to i32
              %c4_i32_18 = arith.constant 4 : i32
              %20 = arith.muli %19, %c4_i32_18 : i32
              %21 = arith.index_cast %arg6 : index to i32
              %22 = arith.addi %20, %21 : i32
              %23 = arith.index_cast %22 : i32 to index
              %24 = memref.load %arg0[%arg2, %23] : memref<2x8xf32>
              memref.store %24, %alloca_0[%18] : memref<8xf32>
            }
            scf.reduce 
          }
          %c0_i32_12 = arith.constant 0 : i32
          %8 = arith.index_cast %c0_i32_12 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %9 = arith.index_cast %c4_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %10 = arith.addi %8, %9 : index
          scf.parallel (%arg5) = (%8) to (%10) step (%c1_13) {
            %c0_i32_14 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_14 : i32 to index
            %cst_15 = arith.constant 0.000000e+00 : f32
            memref.store %cst_15, %subview[%11] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_16 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_16 : i32 to index
            %c2_i32_17 = arith.constant 2 : i32
            %13 = arith.index_cast %c2_i32_17 : i32 to index
            %c1_18 = arith.constant 1 : index
            %14 = arith.addi %12, %13 : index
            scf.for %arg6 = %12 to %14 step %c1_18 {
              %c0_i32_21 = arith.constant 0 : i32
              %18 = arith.index_cast %c0_i32_21 : i32 to index
              %c0_i32_22 = arith.constant 0 : i32
              %19 = arith.index_cast %c0_i32_22 : i32 to index
              %20 = memref.load %subview[%19] : memref<1xf32, strided<[1], offset: ?>>
              %21 = arith.index_cast %arg5 : index to i32
              %c2_i32_23 = arith.constant 2 : i32
              %22 = arith.muli %21, %c2_i32_23 : i32
              %23 = arith.index_cast %arg6 : index to i32
              %24 = arith.addi %22, %23 : i32
              %25 = arith.index_cast %24 : i32 to index
              %26 = memref.load %alloca_0[%25] : memref<8xf32>
              %27 = arith.addf %20, %26 : f32
              memref.store %27, %subview[%18] : memref<1xf32, strided<[1], offset: ?>>
            }
            %c0_i32_19 = arith.constant 0 : i32
            %15 = arith.index_cast %c0_i32_19 : i32 to index
            %16 = memref.load %subview[%15] : memref<1xf32, strided<[1], offset: ?>>
            %cst_20 = arith.constant 2.000000e+00 : f32
            %17 = arith.divf %16, %cst_20 : f32
            memref.store %17, %arg1[%arg2, %arg5] : memref<2x4xf32>
            scf.reduce 
          }
        }
      }
    }
    return
  }
}
