module {
  func.func @tilelang_entry(%arg0: memref<1x3x5x5xf32>, %arg1: memref<4x3x2x2xf32>, %arg2: memref<1x4x4x4xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<4x16xf32>
    %alloca_0 = memref.alloca() : memref<4x16xf32>
    %alloca_1 = memref.alloca() : memref<12x16xf32>
    %alloca_2 = memref.alloca() : memref<4x12xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4x12xf32>)
    %cst_5 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_5 : f32) outs(%alloca_1 : memref<12x16xf32>)
    %cst_6 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_6 : f32) outs(%alloca_0 : memref<4x16xf32>)
    %c0_i32_7 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_8 = arith.constant 0 : index
      %c1_i32_9 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_9 : i32 to index
      %c1_10 = arith.constant 1 : index
      scf.for %arg4 = %c0_8 to %1 step %c1_10 {
        %cst_11 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_11 : f32) outs(%alloca : memref<4x16xf32>)
        %c0_i32_12 = arith.constant 0 : i32
        %c0_13 = arith.constant 0 : index
        %c4_i32 = arith.constant 4 : i32
        %2 = arith.index_cast %c4_i32 : i32 to index
        %c1_14 = arith.constant 1 : index
        scf.for %arg5 = %c0_13 to %2 step %c1_14 {
          %c0_23 = arith.constant 0 : index
          %c16_i32 = arith.constant 16 : i32
          %9 = arith.index_cast %c16_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          scf.for %arg6 = %c0_23 to %9 step %c1_24 {
            %10 = arith.sitofp %c0_i32_12 : i32 to f32
            memref.store %10, %alloca[%arg5, %arg6] : memref<4x16xf32>
          }
        }
        %c0_i32_15 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_15 : i32 to index
        %c1_i32_16 = arith.constant 1 : i32
        %4 = arith.index_cast %c1_i32_16 : i32 to index
        %c1_17 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.for %arg5 = %3 to %5 step %c1_17 {
          %c0_i32_23 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_23 : i32 to index
          %c12_i32 = arith.constant 12 : i32
          %10 = arith.index_cast %c12_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.parallel (%arg6) = (%9) to (%11) step (%c1_24) {
            %c0_i32_32 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_32 : i32 to index
            %c16_i32 = arith.constant 16 : i32
            %13 = arith.index_cast %c16_i32 : i32 to index
            %c1_33 = arith.constant 1 : index
            %14 = arith.addi %12, %13 : index
            scf.parallel (%arg7) = (%12) to (%14) step (%c1_33) {
              %true = arith.constant true
              %true_34 = arith.constant true
              %15 = arith.andi %true, %true_34 : i1
              %true_35 = arith.constant true
              %16 = arith.andi %15, %true_35 : i1
              %true_36 = arith.constant true
              %17 = arith.andi %16, %true_36 : i1
              %true_37 = arith.constant true
              %18 = arith.andi %17, %true_37 : i1
              %true_38 = arith.constant true
              %19 = arith.andi %18, %true_38 : i1
              %20 = scf.if %19 -> (f32) {
                %c0_i32_39 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_39 : i32 to index
                %22 = arith.index_cast %arg6 : index to i32
                %c4_i32_40 = arith.constant 4 : i32
                %23 = arith.floordivsi %22, %c4_i32_40 : i32
                %24 = arith.index_cast %23 : i32 to index
                %25 = arith.index_cast %arg7 : index to i32
                %c4_i32_41 = arith.constant 4 : i32
                %26 = arith.floordivsi %25, %c4_i32_41 : i32
                %27 = arith.index_cast %arg6 : index to i32
                %c4_i32_42 = arith.constant 4 : i32
                %28 = arith.floordivsi %27, %c4_i32_42 : i32
                %29 = arith.muli %28, %c4_i32_42 : i32
                %30 = arith.subi %27, %29 : i32
                %c2_i32 = arith.constant 2 : i32
                %31 = arith.floordivsi %30, %c2_i32 : i32
                %32 = arith.addi %26, %31 : i32
                %33 = arith.index_cast %32 : i32 to index
                %34 = arith.index_cast %arg7 : index to i32
                %c4_i32_43 = arith.constant 4 : i32
                %35 = arith.floordivsi %34, %c4_i32_43 : i32
                %36 = arith.muli %35, %c4_i32_43 : i32
                %37 = arith.subi %34, %36 : i32
                %38 = arith.index_cast %arg6 : index to i32
                %c2_i32_44 = arith.constant 2 : i32
                %39 = arith.floordivsi %38, %c2_i32_44 : i32
                %40 = arith.muli %39, %c2_i32_44 : i32
                %41 = arith.subi %38, %40 : i32
                %42 = arith.addi %37, %41 : i32
                %43 = arith.index_cast %42 : i32 to index
                %44 = memref.load %arg0[%21, %24, %33, %43] : memref<1x3x5x5xf32>
                scf.yield %44 : f32
              } else {
                %cst_39 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_39 : f32
              }
              memref.store %20, %alloca_1[%arg6, %arg7] : memref<12x16xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %reinterpret_cast_25 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [4, 12], strides: [12, 1] : memref<4x3x2x2xf32> to memref<4x12xf32>
          %reinterpret_cast_26 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [4, 12], strides: [12, 1] : memref<4x3x2x2xf32> to memref<4x12xf32>
          %subview_27 = memref.subview %reinterpret_cast_26[0, 0] [4, 12] [1, 1] : memref<4x12xf32> to memref<4x12xf32, strided<[12, 1]>>
          %subview_28 = memref.subview %alloca_2[0, 0] [4, 12] [1, 1] : memref<4x12xf32> to memref<4x12xf32, strided<[12, 1]>>
          memref.copy %subview_27, %subview_28 : memref<4x12xf32, strided<[12, 1]>> to memref<4x12xf32, strided<[12, 1]>>
          %subview_29 = memref.subview %alloca_2[0, 0] [4, 12] [1, 1] : memref<4x12xf32> to memref<4x12xf32, strided<[12, 1]>>
          %subview_30 = memref.subview %alloca_1[0, 0] [12, 16] [1, 1] : memref<12x16xf32> to memref<12x16xf32, strided<[16, 1]>>
          %subview_31 = memref.subview %alloca[0, 0] [4, 16] [1, 1] : memref<4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
          linalg.matmul ins(%subview_29, %subview_30 : memref<4x12xf32, strided<[12, 1]>>, memref<12x16xf32, strided<[16, 1]>>) outs(%subview_31 : memref<4x16xf32, strided<[16, 1]>>)
        }
        %c0_i32_18 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_18 : i32 to index
        %c4_i32_19 = arith.constant 4 : i32
        %7 = arith.index_cast %c4_i32_19 : i32 to index
        %c1_20 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg5) = (%6) to (%8) step (%c1_20) {
          %c0_i32_23 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_23 : i32 to index
          %c16_i32 = arith.constant 16 : i32
          %10 = arith.index_cast %c16_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.parallel (%arg6) = (%9) to (%11) step (%c1_24) {
            %true = arith.constant true
            %true_25 = arith.constant true
            %12 = arith.andi %true, %true_25 : i1
            %13 = scf.if %12 -> (f32) {
              %14 = memref.load %alloca[%arg5, %arg6] : memref<4x16xf32>
              scf.yield %14 : f32
            } else {
              %cst_26 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_26 : f32
            }
            memref.store %13, %alloca_0[%arg5, %arg6] : memref<4x16xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %reinterpret_cast = memref.reinterpret_cast %arg2 to offset: [0], sizes: [1, 4, 16], strides: [64, 16, 1] : memref<1x4x4x4xf32> to memref<1x4x16xf32>
        %subview = memref.subview %alloca_0[0, 0] [4, 16] [1, 1] : memref<4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
        %reinterpret_cast_21 = memref.reinterpret_cast %arg2 to offset: [0], sizes: [1, 4, 16], strides: [64, 16, 1] : memref<1x4x4x4xf32> to memref<1x4x16xf32>
        %subview_22 = memref.subview %reinterpret_cast_21[0, 0, 0] [1, 4, 16] [1, 1, 1] : memref<1x4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
        memref.copy %subview, %subview_22 : memref<4x16xf32, strided<[16, 1]>> to memref<4x16xf32, strided<[16, 1]>>
      }
    }
    return
  }
}
