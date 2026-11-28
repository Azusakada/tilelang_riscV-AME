module {
  func.func @tilelang_entry(%arg0: memref<1x2x3x3x3xf32>, %arg1: memref<4x2x2x2x2xf32>, %arg2: memref<1x4x2x2x2xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<4x8xf32>
    %alloca_0 = memref.alloca() : memref<4x8xf32>
    %alloca_1 = memref.alloca() : memref<16x8xf32>
    %alloca_2 = memref.alloca() : memref<4x16xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4x16xf32>)
    %cst_5 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_5 : f32) outs(%alloca_1 : memref<16x8xf32>)
    %cst_6 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_6 : f32) outs(%alloca_0 : memref<4x8xf32>)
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
        linalg.fill ins(%cst_11 : f32) outs(%alloca : memref<4x8xf32>)
        %c0_i32_12 = arith.constant 0 : i32
        %c0_13 = arith.constant 0 : index
        %c4_i32 = arith.constant 4 : i32
        %2 = arith.index_cast %c4_i32 : i32 to index
        %c1_14 = arith.constant 1 : index
        scf.for %arg5 = %c0_13 to %2 step %c1_14 {
          %c0_23 = arith.constant 0 : index
          %c8_i32 = arith.constant 8 : i32
          %9 = arith.index_cast %c8_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          scf.for %arg6 = %c0_23 to %9 step %c1_24 {
            %10 = arith.sitofp %c0_i32_12 : i32 to f32
            memref.store %10, %alloca[%arg5, %arg6] : memref<4x8xf32>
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
          %c16_i32 = arith.constant 16 : i32
          %10 = arith.index_cast %c16_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.parallel (%arg6) = (%9) to (%11) step (%c1_24) {
            %c0_i32_32 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_32 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %13 = arith.index_cast %c8_i32 : i32 to index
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
              %true_39 = arith.constant true
              %20 = arith.andi %19, %true_39 : i1
              %true_40 = arith.constant true
              %21 = arith.andi %20, %true_40 : i1
              %22 = scf.if %21 -> (f32) {
                %c0_i32_41 = arith.constant 0 : i32
                %23 = arith.index_cast %c0_i32_41 : i32 to index
                %24 = arith.index_cast %arg6 : index to i32
                %c8_i32_42 = arith.constant 8 : i32
                %25 = arith.floordivsi %24, %c8_i32_42 : i32
                %26 = arith.index_cast %25 : i32 to index
                %27 = arith.index_cast %arg7 : index to i32
                %c4_i32_43 = arith.constant 4 : i32
                %28 = arith.floordivsi %27, %c4_i32_43 : i32
                %29 = arith.index_cast %arg6 : index to i32
                %c8_i32_44 = arith.constant 8 : i32
                %30 = arith.floordivsi %29, %c8_i32_44 : i32
                %31 = arith.muli %30, %c8_i32_44 : i32
                %32 = arith.subi %29, %31 : i32
                %c4_i32_45 = arith.constant 4 : i32
                %33 = arith.floordivsi %32, %c4_i32_45 : i32
                %34 = arith.addi %28, %33 : i32
                %35 = arith.index_cast %34 : i32 to index
                %36 = arith.index_cast %arg7 : index to i32
                %c4_i32_46 = arith.constant 4 : i32
                %37 = arith.floordivsi %36, %c4_i32_46 : i32
                %38 = arith.muli %37, %c4_i32_46 : i32
                %39 = arith.subi %36, %38 : i32
                %c2_i32 = arith.constant 2 : i32
                %40 = arith.floordivsi %39, %c2_i32 : i32
                %41 = arith.index_cast %arg6 : index to i32
                %c4_i32_47 = arith.constant 4 : i32
                %42 = arith.floordivsi %41, %c4_i32_47 : i32
                %43 = arith.muli %42, %c4_i32_47 : i32
                %44 = arith.subi %41, %43 : i32
                %c2_i32_48 = arith.constant 2 : i32
                %45 = arith.floordivsi %44, %c2_i32_48 : i32
                %46 = arith.addi %40, %45 : i32
                %47 = arith.index_cast %46 : i32 to index
                %48 = arith.index_cast %arg7 : index to i32
                %c2_i32_49 = arith.constant 2 : i32
                %49 = arith.floordivsi %48, %c2_i32_49 : i32
                %50 = arith.muli %49, %c2_i32_49 : i32
                %51 = arith.subi %48, %50 : i32
                %52 = arith.index_cast %arg6 : index to i32
                %c2_i32_50 = arith.constant 2 : i32
                %53 = arith.floordivsi %52, %c2_i32_50 : i32
                %54 = arith.muli %53, %c2_i32_50 : i32
                %55 = arith.subi %52, %54 : i32
                %56 = arith.addi %51, %55 : i32
                %57 = arith.index_cast %56 : i32 to index
                %58 = memref.load %arg0[%23, %26, %35, %47, %57] : memref<1x2x3x3x3xf32>
                scf.yield %58 : f32
              } else {
                %cst_41 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_41 : f32
              }
              memref.store %22, %alloca_1[%arg6, %arg7] : memref<16x8xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %reinterpret_cast_25 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [4, 16], strides: [16, 1] : memref<4x2x2x2x2xf32> to memref<4x16xf32>
          %reinterpret_cast_26 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [4, 16], strides: [16, 1] : memref<4x2x2x2x2xf32> to memref<4x16xf32>
          %subview_27 = memref.subview %reinterpret_cast_26[0, 0] [4, 16] [1, 1] : memref<4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
          %subview_28 = memref.subview %alloca_2[0, 0] [4, 16] [1, 1] : memref<4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
          memref.copy %subview_27, %subview_28 : memref<4x16xf32, strided<[16, 1]>> to memref<4x16xf32, strided<[16, 1]>>
          %subview_29 = memref.subview %alloca_2[0, 0] [4, 16] [1, 1] : memref<4x16xf32> to memref<4x16xf32, strided<[16, 1]>>
          %subview_30 = memref.subview %alloca_1[0, 0] [16, 8] [1, 1] : memref<16x8xf32> to memref<16x8xf32, strided<[8, 1]>>
          %subview_31 = memref.subview %alloca[0, 0] [4, 8] [1, 1] : memref<4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
          linalg.matmul ins(%subview_29, %subview_30 : memref<4x16xf32, strided<[16, 1]>>, memref<16x8xf32, strided<[8, 1]>>) outs(%subview_31 : memref<4x8xf32, strided<[8, 1]>>)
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
          %c8_i32 = arith.constant 8 : i32
          %10 = arith.index_cast %c8_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.parallel (%arg6) = (%9) to (%11) step (%c1_24) {
            %true = arith.constant true
            %true_25 = arith.constant true
            %12 = arith.andi %true, %true_25 : i1
            %13 = scf.if %12 -> (f32) {
              %14 = memref.load %alloca[%arg5, %arg6] : memref<4x8xf32>
              scf.yield %14 : f32
            } else {
              %cst_26 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_26 : f32
            }
            memref.store %13, %alloca_0[%arg5, %arg6] : memref<4x8xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %reinterpret_cast = memref.reinterpret_cast %arg2 to offset: [0], sizes: [1, 4, 8], strides: [32, 8, 1] : memref<1x4x2x2x2xf32> to memref<1x4x8xf32>
        %subview = memref.subview %alloca_0[0, 0] [4, 8] [1, 1] : memref<4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
        %reinterpret_cast_21 = memref.reinterpret_cast %arg2 to offset: [0], sizes: [1, 4, 8], strides: [32, 8, 1] : memref<1x4x2x2x2xf32> to memref<1x4x8xf32>
        %subview_22 = memref.subview %reinterpret_cast_21[0, 0, 0] [1, 4, 8] [1, 1, 1] : memref<1x4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
        memref.copy %subview, %subview_22 : memref<4x8xf32, strided<[8, 1]>> to memref<4x8xf32, strided<[8, 1]>>
      }
    }
    return
  }
}
