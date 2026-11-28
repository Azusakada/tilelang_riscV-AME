module {
  func.func @tilelang_entry(%arg0: memref<1x4x8xf32>, %arg1: memref<4x12xf32>, %arg2: memref<1x4x8xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<4x8xf32>
    %alloca_0 = memref.alloca() : memref<4x8xf32>
    %alloca_1 = memref.alloca() : memref<12x8xf32>
    %alloca_2 = memref.alloca() : memref<4x12xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4x12xf32>)
    %cst_5 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_5 : f32) outs(%alloca_1 : memref<12x8xf32>)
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
          %11 = arith.index_cast %c8_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          scf.for %arg6 = %c0_23 to %11 step %c1_24 {
            %12 = arith.sitofp %c0_i32_12 : i32 to f32
            memref.store %12, %alloca[%arg5, %arg6] : memref<4x8xf32>
          }
        }
        %true = arith.constant true
        %false = arith.constant false
        %3 = arith.andi %true, %false : i1
        %false_15 = arith.constant false
        %4 = arith.andi %3, %false_15 : i1
        %c0_i32_16 = arith.constant 0 : i32
        %5 = arith.index_cast %c0_i32_16 : i32 to index
        %c1_i32_17 = arith.constant 1 : i32
        %6 = arith.index_cast %c1_i32_17 : i32 to index
        %c1_18 = arith.constant 1 : index
        %7 = arith.addi %5, %6 : index
        scf.for %arg5 = %5 to %7 step %c1_18 {
          %subview_23 = memref.subview %arg1[0, 0] [4, 12] [1, 1] : memref<4x12xf32> to memref<4x12xf32, strided<[12, 1]>>
          %subview_24 = memref.subview %alloca_2[0, 0] [4, 12] [1, 1] : memref<4x12xf32> to memref<4x12xf32, strided<[12, 1]>>
          memref.copy %subview_23, %subview_24 : memref<4x12xf32, strided<[12, 1]>> to memref<4x12xf32, strided<[12, 1]>>
          %c0_i32_25 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_25 : i32 to index
          %c12_i32 = arith.constant 12 : i32
          %12 = arith.index_cast %c12_i32 : i32 to index
          %c1_26 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg6) = (%11) to (%13) step (%c1_26) {
            %c0_i32_30 = arith.constant 0 : i32
            %14 = arith.index_cast %c0_i32_30 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %15 = arith.index_cast %c8_i32 : i32 to index
            %c1_31 = arith.constant 1 : index
            %16 = arith.addi %14, %15 : index
            scf.parallel (%arg7) = (%14) to (%16) step (%c1_31) {
              %true_32 = arith.constant true
              %17 = arith.andi %4, %true_32 : i1
              scf.if %17 {
                %c0_i32_33 = arith.constant 0 : i32
                %18 = arith.index_cast %c0_i32_33 : i32 to index
                %19 = arith.index_cast %arg6 : index to i32
                %c4_i32_34 = arith.constant 4 : i32
                %20 = arith.floordivsi %19, %c4_i32_34 : i32
                %21 = arith.muli %20, %c4_i32_34 : i32
                %22 = arith.subi %19, %21 : i32
                %23 = arith.index_cast %22 : i32 to index
                %24 = arith.index_cast %arg6 : index to i32
                %c4_i32_35 = arith.constant 4 : i32
                %25 = arith.floordivsi %24, %c4_i32_35 : i32
                %26 = arith.index_cast %arg7 : index to i32
                %27 = arith.addi %25, %26 : i32
                %c1_i32_36 = arith.constant 1 : i32
                %28 = arith.subi %27, %c1_i32_36 : i32
                %29 = arith.index_cast %28 : i32 to index
                %30 = memref.load %arg0[%18, %23, %29] : memref<1x4x8xf32>
                memref.store %30, %alloca_1[%arg6, %arg7] : memref<12x8xf32>
              } else {
                %true_33 = arith.constant true
                %true_34 = arith.constant true
                %18 = arith.andi %true_33, %true_34 : i1
                %c1_i32_35 = arith.constant 1 : i32
                %19 = arith.index_cast %arg6 : index to i32
                %c4_i32_36 = arith.constant 4 : i32
                %20 = arith.floordivsi %19, %c4_i32_36 : i32
                %21 = arith.index_cast %arg7 : index to i32
                %22 = arith.addi %20, %21 : i32
                %23 = arith.cmpi sle, %c1_i32_35, %22 : i32
                %24 = arith.andi %18, %23 : i1
                %25 = arith.index_cast %arg6 : index to i32
                %c4_i32_37 = arith.constant 4 : i32
                %26 = arith.floordivsi %25, %c4_i32_37 : i32
                %27 = arith.index_cast %arg7 : index to i32
                %28 = arith.addi %26, %27 : i32
                %c9_i32 = arith.constant 9 : i32
                %29 = arith.cmpi slt, %28, %c9_i32 : i32
                %30 = arith.andi %24, %29 : i1
                %31 = scf.if %30 -> (f32) {
                  %c0_i32_38 = arith.constant 0 : i32
                  %32 = arith.index_cast %c0_i32_38 : i32 to index
                  %33 = arith.index_cast %arg6 : index to i32
                  %c4_i32_39 = arith.constant 4 : i32
                  %34 = arith.floordivsi %33, %c4_i32_39 : i32
                  %35 = arith.muli %34, %c4_i32_39 : i32
                  %36 = arith.subi %33, %35 : i32
                  %37 = arith.index_cast %36 : i32 to index
                  %38 = arith.index_cast %arg6 : index to i32
                  %c4_i32_40 = arith.constant 4 : i32
                  %39 = arith.floordivsi %38, %c4_i32_40 : i32
                  %40 = arith.index_cast %arg7 : index to i32
                  %41 = arith.addi %39, %40 : i32
                  %c1_i32_41 = arith.constant 1 : i32
                  %42 = arith.subi %41, %c1_i32_41 : i32
                  %43 = arith.index_cast %42 : i32 to index
                  %44 = memref.load %arg0[%32, %37, %43] : memref<1x4x8xf32>
                  scf.yield %44 : f32
                } else {
                  %cst_38 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_38 : f32
                }
                memref.store %31, %alloca_1[%arg6, %arg7] : memref<12x8xf32>
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %subview_27 = memref.subview %alloca_2[0, 0] [4, 12] [1, 1] : memref<4x12xf32> to memref<4x12xf32, strided<[12, 1]>>
          %subview_28 = memref.subview %alloca_1[0, 0] [12, 8] [1, 1] : memref<12x8xf32> to memref<12x8xf32, strided<[8, 1]>>
          %subview_29 = memref.subview %alloca[0, 0] [4, 8] [1, 1] : memref<4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
          linalg.matmul ins(%subview_27, %subview_28 : memref<4x12xf32, strided<[12, 1]>>, memref<12x8xf32, strided<[8, 1]>>) outs(%subview_29 : memref<4x8xf32, strided<[8, 1]>>)
        }
        %c0_i32_19 = arith.constant 0 : i32
        %8 = arith.index_cast %c0_i32_19 : i32 to index
        %c4_i32_20 = arith.constant 4 : i32
        %9 = arith.index_cast %c4_i32_20 : i32 to index
        %c1_21 = arith.constant 1 : index
        %10 = arith.addi %8, %9 : index
        scf.parallel (%arg5) = (%8) to (%10) step (%c1_21) {
          %c0_i32_23 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_23 : i32 to index
          %c8_i32 = arith.constant 8 : i32
          %12 = arith.index_cast %c8_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg6) = (%11) to (%13) step (%c1_24) {
            %true_25 = arith.constant true
            %true_26 = arith.constant true
            %14 = arith.andi %true_25, %true_26 : i1
            %15 = scf.if %14 -> (f32) {
              %16 = memref.load %alloca[%arg5, %arg6] : memref<4x8xf32>
              scf.yield %16 : f32
            } else {
              %cst_27 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_27 : f32
            }
            memref.store %15, %alloca_0[%arg5, %arg6] : memref<4x8xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %subview = memref.subview %alloca_0[0, 0] [4, 8] [1, 1] : memref<4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
        %subview_22 = memref.subview %arg2[0, 0, 0] [1, 4, 8] [1, 1, 1] : memref<1x4x8xf32> to memref<4x8xf32, strided<[8, 1]>>
        memref.copy %subview, %subview_22 : memref<4x8xf32, strided<[8, 1]>> to memref<4x8xf32, strided<[8, 1]>>
      }
    }
    return
  }
}
