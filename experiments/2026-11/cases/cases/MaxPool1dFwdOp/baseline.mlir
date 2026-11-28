module {
  func.func @tilelang_entry(%arg0: memref<2x9xf32>, %arg1: memref<2x5xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xi1>
    %alloca_0 = memref.alloca() : memref<128xf32>
    %alloca_1 = memref.alloca() : memref<2x16xf32>
    %c0_i32 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<2x16xf32>)
    %c0_i32_2 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_3 = arith.constant 0 : index
      %c1_i32_4 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_4 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg3 = %c0_3 to %1 step %c1_5 {
        %c0_6 = arith.constant 0 : index
        %c128_i32 = arith.constant 128 : i32
        %2 = arith.index_cast %c128_i32 : i32 to index
        %c1_7 = arith.constant 1 : index
        scf.for %arg4 = %c0_6 to %2 step %c1_7 {
          %cst_22 = arith.constant 0.000000e+00 : f32
          memref.store %cst_22, %alloca_0[%arg4] : memref<128xf32>
        }
        %3 = arith.index_cast %c0_i32_2 : i32 to index
        %subview = memref.subview %alloca_0[%3] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_8 = arith.constant 0 : index
        %c128_i32_9 = arith.constant 128 : i32
        %4 = arith.index_cast %c128_i32_9 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg4 = %c0_8 to %4 step %c1_10 {
          %false = arith.constant false
          memref.store %false, %alloca[%arg4] : memref<128xi1>
        }
        %5 = arith.index_cast %c0_i32_2 : i32 to index
        %subview_11 = memref.subview %alloca[%5] [1] [1] : memref<128xi1> to memref<1xi1, strided<[1], offset: ?>>
        %c0_i32_12 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_12 : i32 to index
        %c2_i32 = arith.constant 2 : i32
        %7 = arith.index_cast %c2_i32 : i32 to index
        %c1_13 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg4) = (%6) to (%8) step (%c1_13) {
          %c0_i32_22 = arith.constant 0 : i32
          %15 = arith.index_cast %c0_i32_22 : i32 to index
          %c1_i32_23 = arith.constant 1 : i32
          %16 = arith.index_cast %c1_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          %17 = arith.addi %15, %16 : index
          scf.parallel (%arg5) = (%15) to (%17) step (%c1_24) {
            %c0_i32_25 = arith.constant 0 : i32
            %18 = arith.index_cast %c0_i32_25 : i32 to index
            %cst_26 = arith.constant 0xFF800000 : f32
            memref.store %cst_26, %alloca_1[%arg4, %18] : memref<2x16xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_i32_14 = arith.constant 0 : i32
        %9 = arith.index_cast %c0_i32_14 : i32 to index
        %c2_i32_15 = arith.constant 2 : i32
        %10 = arith.index_cast %c2_i32_15 : i32 to index
        %c1_16 = arith.constant 1 : index
        %11 = arith.addi %9, %10 : index
        scf.parallel (%arg4) = (%9) to (%11) step (%c1_16) {
          %c0_i32_22 = arith.constant 0 : i32
          %15 = arith.index_cast %c0_i32_22 : i32 to index
          %c2_i32_23 = arith.constant 2 : i32
          %16 = arith.index_cast %c2_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          %17 = arith.addi %15, %16 : index
          scf.parallel (%arg5) = (%15) to (%17) step (%c1_24) {
            %18 = arith.index_cast %arg5 : index to i32
            %c10_i32 = arith.constant 10 : i32
            %19 = arith.addi %18, %c10_i32 : i32
            %20 = arith.index_cast %19 : i32 to index
            %cst_25 = arith.constant 0xFF800000 : f32
            memref.store %cst_25, %alloca_1[%arg4, %20] : memref<2x16xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %subview_17 = memref.subview %arg0[0, 0] [2, 9] [1, 1] : memref<2x9xf32> to memref<2x9xf32, strided<[9, 1]>>
        %subview_18 = memref.subview %alloca_1[0, 1] [2, 9] [1, 1] : memref<2x16xf32> to memref<2x9xf32, strided<[16, 1], offset: 1>>
        memref.copy %subview_17, %subview_18 : memref<2x9xf32, strided<[9, 1]>> to memref<2x9xf32, strided<[16, 1], offset: 1>>
        %c0_i32_19 = arith.constant 0 : i32
        %12 = arith.index_cast %c0_i32_19 : i32 to index
        %c2_i32_20 = arith.constant 2 : i32
        %13 = arith.index_cast %c2_i32_20 : i32 to index
        %c1_21 = arith.constant 1 : index
        %14 = arith.addi %12, %13 : index
        scf.parallel (%arg4) = (%12) to (%14) step (%c1_21) {
          %c0_i32_22 = arith.constant 0 : i32
          %15 = arith.index_cast %c0_i32_22 : i32 to index
          %c5_i32 = arith.constant 5 : i32
          %16 = arith.index_cast %c5_i32 : i32 to index
          %c1_23 = arith.constant 1 : index
          %17 = arith.addi %15, %16 : index
          scf.parallel (%arg5) = (%15) to (%17) step (%c1_23) {
            %c0_i32_24 = arith.constant 0 : i32
            %18 = arith.index_cast %c0_i32_24 : i32 to index
            %cst_25 = arith.constant 0xFF800000 : f32
            memref.store %cst_25, %subview[%18] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_26 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_26 : i32 to index
            %false = arith.constant false
            memref.store %false, %subview_11[%19] : memref<1xi1, strided<[1], offset: ?>>
            %c0_i32_27 = arith.constant 0 : i32
            %20 = arith.index_cast %c0_i32_27 : i32 to index
            %c3_i32 = arith.constant 3 : i32
            %21 = arith.index_cast %c3_i32 : i32 to index
            %c1_28 = arith.constant 1 : index
            %22 = arith.addi %20, %21 : index
            scf.for %arg6 = %20 to %22 step %c1_28 {
              %26 = arith.index_cast %arg5 : index to i32
              %c2_i32_30 = arith.constant 2 : i32
              %27 = arith.muli %26, %c2_i32_30 : i32
              %28 = arith.index_cast %arg6 : index to i32
              %29 = arith.addi %27, %28 : i32
              %30 = arith.index_cast %29 : i32 to index
              %31 = memref.load %alloca_1[%arg4, %30] : memref<2x16xf32>
              %c0_i32_31 = arith.constant 0 : i32
              %32 = arith.index_cast %c0_i32_31 : i32 to index
              %c0_i32_32 = arith.constant 0 : i32
              %33 = arith.index_cast %c0_i32_32 : i32 to index
              %34 = memref.load %subview_11[%33] : memref<1xi1, strided<[1], offset: ?>>
              %35 = arith.cmpf uno, %31, %31 : f32
              %36 = arith.ori %34, %35 : i1
              memref.store %36, %subview_11[%32] : memref<1xi1, strided<[1], offset: ?>>
              %c0_i32_33 = arith.constant 0 : i32
              %37 = arith.index_cast %c0_i32_33 : i32 to index
              %c0_i32_34 = arith.constant 0 : i32
              %38 = arith.index_cast %c0_i32_34 : i32 to index
              %39 = memref.load %subview[%38] : memref<1xf32, strided<[1], offset: ?>>
              %40 = arith.cmpf ogt, %39, %31 : f32
              %41 = arith.select %40, %39, %31 : f32
              memref.store %41, %subview[%37] : memref<1xf32, strided<[1], offset: ?>>
            }
            %c0_i32_29 = arith.constant 0 : i32
            %23 = arith.index_cast %c0_i32_29 : i32 to index
            %24 = memref.load %subview_11[%23] : memref<1xi1, strided<[1], offset: ?>>
            %25 = scf.if %24 -> (f32) {
              %cst_30 = arith.constant 0x7FC00000 : f32
              scf.yield %cst_30 : f32
            } else {
              %c0_i32_30 = arith.constant 0 : i32
              %26 = arith.index_cast %c0_i32_30 : i32 to index
              %27 = memref.load %subview[%26] : memref<1xf32, strided<[1], offset: ?>>
              scf.yield %27 : f32
            }
            memref.store %25, %arg1[%arg4, %arg5] : memref<2x5xf32>
            scf.reduce 
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
