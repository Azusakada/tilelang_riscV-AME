module {
  func.func @tilelang_entry(%arg0: memref<1x512xf32>, %arg1: memref<1x256xf32>) attributes {llvm.emit_c_interface} {
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_0 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_2 = arith.constant 0 : index
      %c1_i32_3 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg3 = %c0_2 to %1 step %c1_4 {
        %c0_i32_5 = arith.constant 0 : i32
        %2 = arith.index_cast %c0_i32_5 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %3 = arith.index_cast %c128_i32 : i32 to index
        %c1_6 = arith.constant 1 : index
        %4 = arith.addi %2, %3 : index
        scf.parallel (%arg4) = (%2) to (%4) step (%c1_6) {
          %c0_i32_7 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_7 : i32 to index
          %c2_i32 = arith.constant 2 : i32
          %6 = arith.index_cast %c2_i32 : i32 to index
          %c1_8 = arith.constant 1 : index
          %7 = arith.addi %5, %6 : index
          scf.parallel (%arg5) = (%5) to (%7) step (%c1_8) {
            %c0_i32_9 = arith.constant 0 : i32
            %8 = arith.index_cast %c0_i32_9 : i32 to index
            %9 = arith.index_cast %arg4 : index to i32
            %c2_i32_10 = arith.constant 2 : i32
            %10 = arith.muli %9, %c2_i32_10 : i32
            %11 = arith.index_cast %arg5 : index to i32
            %12 = arith.addi %10, %11 : i32
            %13 = arith.index_cast %12 : i32 to index
            %14 = memref.load %arg0[%8, %13] : memref<1x512xf32>
            %c0_i32_11 = arith.constant 0 : i32
            %15 = arith.index_cast %c0_i32_11 : i32 to index
            %16 = arith.index_cast %arg4 : index to i32
            %c2_i32_12 = arith.constant 2 : i32
            %17 = arith.muli %16, %c2_i32_12 : i32
            %18 = arith.index_cast %arg5 : index to i32
            %19 = arith.addi %17, %18 : i32
            %c256_i32 = arith.constant 256 : i32
            %20 = arith.addi %19, %c256_i32 : i32
            %21 = arith.index_cast %20 : i32 to index
            %22 = memref.load %arg0[%15, %21] : memref<1x512xf32>
            %c0_i32_13 = arith.constant 0 : i32
            %23 = arith.index_cast %c0_i32_13 : i32 to index
            %24 = arith.index_cast %arg4 : index to i32
            %c2_i32_14 = arith.constant 2 : i32
            %25 = arith.muli %24, %c2_i32_14 : i32
            %26 = arith.index_cast %arg5 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %cst = arith.constant 5.000000e-01 : f32
            %29 = arith.mulf %cst, %14 : f32
            %cst_15 = arith.constant 1.000000e+00 : f32
            %cst_16 = arith.constant 0.797884583 : f32
            %cst_17 = arith.constant 4.471500e-02 : f32
            %30 = arith.mulf %cst_17, %14 : f32
            %31 = arith.mulf %30, %14 : f32
            %32 = arith.mulf %31, %14 : f32
            %33 = arith.addf %14, %32 : f32
            %34 = arith.mulf %cst_16, %33 : f32
            %35 = math.tanh %34 : f32
            %36 = arith.addf %cst_15, %35 : f32
            %37 = arith.mulf %29, %36 : f32
            %38 = arith.mulf %37, %22 : f32
            memref.store %38, %arg1[%23, %28] : memref<1x256xf32>
            scf.reduce 
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
