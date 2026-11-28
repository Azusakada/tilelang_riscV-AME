module {
  func.func @tilelang_entry(%arg0: memref<2x8xf32>, %arg1: memref<2x4xf32>, %arg2: memref<2x32xf32>, %arg3: memref<2x32xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<16xf32>
    %alloca_0 = memref.alloca() : memref<4x4xf32>
    %alloca_1 = memref.alloca() : memref<4xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg4 = %c0 to %0 step %c1 {
      %c0_3 = arith.constant 0 : index
      %c2_i32_4 = arith.constant 2 : i32
      %1 = arith.index_cast %c2_i32_4 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg5 = %c0_3 to %1 step %c1_5 {
        %cst = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4xf32>)
        %cst_6 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_6 : f32) outs(%alloca_1 : memref<4xf32>)
        %cst_7 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_7 : f32) outs(%alloca_0 : memref<4x4xf32>)
        %cst_8 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_8 : f32) outs(%alloca : memref<16xf32>)
        %c0_i32 = arith.constant 0 : i32
        %c0_9 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg6 = %c0_9 to %2 step %c1_10 {
          %c0_11 = arith.constant 0 : index
          %c1_i32_12 = arith.constant 1 : i32
          %3 = arith.index_cast %c1_i32_12 : i32 to index
          %c1_13 = arith.constant 1 : index
          scf.for %arg7 = %c0_11 to %3 step %c1_13 {
            %c0_i32_14 = arith.constant 0 : i32
            %4 = arith.index_cast %c0_i32_14 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %5 = arith.index_cast %c4_i32 : i32 to index
            %c1_15 = arith.constant 1 : index
            %6 = arith.addi %4, %5 : index
            scf.parallel (%arg8) = (%4) to (%6) step (%c1_15) {
              %16 = memref.load %arg1[%arg4, %arg8] : memref<2x4xf32>
              memref.store %16, %alloca_2[%arg8] : memref<4xf32>
              scf.reduce 
            }
            %c0_i32_16 = arith.constant 0 : i32
            %7 = arith.index_cast %c0_i32_16 : i32 to index
            %c4_i32_17 = arith.constant 4 : i32
            %8 = arith.index_cast %c4_i32_17 : i32 to index
            %c1_18 = arith.constant 1 : index
            %9 = arith.addi %7, %8 : index
            scf.parallel (%arg8) = (%7) to (%9) step (%c1_18) {
              %16 = arith.index_cast %arg5 : index to i32
              %c4_i32_25 = arith.constant 4 : i32
              %17 = arith.muli %16, %c4_i32_25 : i32
              %18 = arith.index_cast %arg8 : index to i32
              %19 = arith.addi %17, %18 : i32
              %20 = arith.index_cast %19 : i32 to index
              %21 = memref.load %arg0[%arg4, %20] : memref<2x8xf32>
              memref.store %21, %alloca_1[%arg8] : memref<4xf32>
              scf.reduce 
            }
            %c0_i32_19 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_19 : i32 to index
            %c4_i32_20 = arith.constant 4 : i32
            %11 = arith.index_cast %c4_i32_20 : i32 to index
            %c1_21 = arith.constant 1 : index
            %12 = arith.addi %10, %11 : index
            scf.parallel (%arg8) = (%10) to (%12) step (%c1_21) {
              %c0_i32_25 = arith.constant 0 : i32
              %16 = arith.index_cast %c0_i32_25 : i32 to index
              %c4_i32_26 = arith.constant 4 : i32
              %17 = arith.index_cast %c4_i32_26 : i32 to index
              %c1_27 = arith.constant 1 : index
              %18 = arith.addi %16, %17 : index
              scf.parallel (%arg9) = (%16) to (%18) step (%c1_27) {
                %19 = arith.index_cast %arg8 : index to i32
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.muli %19, %c8_i32 : i32
                %21 = arith.index_cast %arg5 : index to i32
                %c4_i32_28 = arith.constant 4 : i32
                %22 = arith.muli %21, %c4_i32_28 : i32
                %23 = arith.addi %20, %22 : i32
                %24 = arith.index_cast %arg9 : index to i32
                %25 = arith.addi %23, %24 : i32
                %26 = arith.index_cast %25 : i32 to index
                %27 = memref.load %arg2[%arg4, %26] : memref<2x32xf32>
                memref.store %27, %alloca_0[%arg8, %arg9] : memref<4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            %c0_i32_22 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_22 : i32 to index
            %c4_i32_23 = arith.constant 4 : i32
            %14 = arith.index_cast %c4_i32_23 : i32 to index
            %c1_24 = arith.constant 1 : index
            %15 = arith.addi %13, %14 : index
            scf.parallel (%arg8) = (%13) to (%15) step (%c1_24) {
              %c0_i32_25 = arith.constant 0 : i32
              %16 = arith.index_cast %c0_i32_25 : i32 to index
              %c4_i32_26 = arith.constant 4 : i32
              %17 = arith.index_cast %c4_i32_26 : i32 to index
              %c1_27 = arith.constant 1 : index
              %18 = arith.addi %16, %17 : index
              scf.parallel (%arg9) = (%16) to (%18) step (%c1_27) {
                %19 = arith.index_cast %arg8 : index to i32
                %c4_i32_28 = arith.constant 4 : i32
                %20 = arith.muli %19, %c4_i32_28 : i32
                %21 = arith.index_cast %arg9 : index to i32
                %22 = arith.addi %20, %21 : i32
                %23 = arith.index_cast %22 : i32 to index
                %24 = memref.load %alloca_2[%arg8] : memref<4xf32>
                %25 = memref.load %alloca_1[%arg9] : memref<4xf32>
                %26 = arith.mulf %24, %25 : f32
                %27 = memref.load %alloca_0[%arg8, %arg9] : memref<4x4xf32>
                %28 = arith.addf %26, %27 : f32
                memref.store %28, %alloca[%23] : memref<16xf32>
                %29 = arith.index_cast %arg8 : index to i32
                %c8_i32 = arith.constant 8 : i32
                %30 = arith.muli %29, %c8_i32 : i32
                %31 = arith.index_cast %arg5 : index to i32
                %c4_i32_29 = arith.constant 4 : i32
                %32 = arith.muli %31, %c4_i32_29 : i32
                %33 = arith.addi %30, %32 : i32
                %34 = arith.index_cast %arg9 : index to i32
                %35 = arith.addi %33, %34 : i32
                %36 = arith.index_cast %35 : i32 to index
                %37 = arith.index_cast %arg8 : index to i32
                %c4_i32_30 = arith.constant 4 : i32
                %38 = arith.muli %37, %c4_i32_30 : i32
                %39 = arith.index_cast %arg9 : index to i32
                %40 = arith.addi %38, %39 : i32
                %41 = arith.index_cast %40 : i32 to index
                %42 = memref.load %alloca[%41] : memref<16xf32>
                memref.store %42, %arg3[%arg4, %36] : memref<2x32xf32>
                scf.reduce 
              }
              scf.reduce 
            }
          }
        }
      }
    }
    return
  }
}
