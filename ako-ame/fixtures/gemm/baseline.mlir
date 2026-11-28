module {
  func.func @_gemm_basic_main(%arg0: memref<5x16xf16>, %arg1: memref<16x7xf16>, %arg2: memref<5x7xf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<8x8xf32>
    %alloca_0 = memref.alloca() : memref<8x8xf16>
    %alloca_1 = memref.alloca() : memref<8x8xf16>
    %alloca_2 = memref.alloca() : memref<8x8xf16>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f16
    linalg.fill ins(%cst : f16) outs(%alloca_2 : memref<8x8xf16>)
    %cst_5 = arith.constant 0.000000e+00 : f16
    linalg.fill ins(%cst_5 : f16) outs(%alloca_1 : memref<8x8xf16>)
    %cst_6 = arith.constant 0.000000e+00 : f16
    linalg.fill ins(%cst_6 : f16) outs(%alloca_0 : memref<8x8xf16>)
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
        linalg.fill ins(%cst_11 : f32) outs(%alloca : memref<8x8xf32>)
        %c0_i32_12 = arith.constant 0 : i32
        %c0_13 = arith.constant 0 : index
        %c8_i32 = arith.constant 8 : i32
        %2 = arith.index_cast %c8_i32 : i32 to index
        %c1_14 = arith.constant 1 : index
        scf.for %arg5 = %c0_13 to %2 step %c1_14 {
          %c0_23 = arith.constant 0 : index
          %c8_i32_24 = arith.constant 8 : i32
          %10 = arith.index_cast %c8_i32_24 : i32 to index
          %c1_25 = arith.constant 1 : index
          scf.for %arg6 = %c0_23 to %10 step %c1_25 {
            %11 = arith.sitofp %c0_i32_12 : i32 to f32
            memref.store %11, %alloca[%arg5, %arg6] : memref<8x8xf32>
          }
        }
        %c0_i32_15 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_15 : i32 to index
        %c2_i32 = arith.constant 2 : i32
        %4 = arith.index_cast %c2_i32 : i32 to index
        %c1_16 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.for %arg5 = %3 to %5 step %c1_16 {
          %c0_23 = arith.constant 0 : index
          %c8_i32_24 = arith.constant 8 : i32
          %10 = arith.index_cast %c8_i32_24 : i32 to index
          %c1_25 = arith.constant 1 : index
          scf.for %arg6 = %c0_23 to %10 step %c1_25 {
            %c0_31 = arith.constant 0 : index
            %c8_i32_32 = arith.constant 8 : i32
            %14 = arith.index_cast %c8_i32_32 : i32 to index
            %c1_33 = arith.constant 1 : index
            scf.for %arg7 = %c0_31 to %14 step %c1_33 {
              %15 = arith.index_cast %arg5 : index to i32
              %c8_i32_34 = arith.constant 8 : i32
              %16 = arith.muli %15, %c8_i32_34 : i32
              %17 = arith.index_cast %16 : i32 to index
              %18 = arith.addi %arg7, %17 : index
              %true = arith.constant true
              %c8_i32_35 = arith.constant 8 : i32
              %19 = arith.index_cast %c8_i32_35 : i32 to index
              %c0_36 = arith.constant 0 : index
              %20 = arith.cmpi sge, %arg6, %c0_36 : index
              %21 = arith.andi %true, %20 : i1
              %22 = arith.cmpi slt, %arg6, %19 : index
              %23 = arith.andi %21, %22 : i1
              %c8_i32_37 = arith.constant 8 : i32
              %24 = arith.index_cast %c8_i32_37 : i32 to index
              %c0_38 = arith.constant 0 : index
              %25 = arith.cmpi sge, %arg7, %c0_38 : index
              %26 = arith.andi %23, %25 : i1
              %27 = arith.cmpi slt, %arg7, %24 : index
              %28 = arith.andi %26, %27 : i1
              scf.if %28 {
                %true_39 = arith.constant true
                %c5_i32 = arith.constant 5 : i32
                %29 = arith.index_cast %c5_i32 : i32 to index
                %c0_40 = arith.constant 0 : index
                %30 = arith.cmpi sge, %arg6, %c0_40 : index
                %31 = arith.andi %true_39, %30 : i1
                %32 = arith.cmpi slt, %arg6, %29 : index
                %33 = arith.andi %31, %32 : i1
                %c16_i32 = arith.constant 16 : i32
                %34 = arith.index_cast %c16_i32 : i32 to index
                %c0_41 = arith.constant 0 : index
                %35 = arith.cmpi sge, %18, %c0_41 : index
                %36 = arith.andi %33, %35 : i1
                %37 = arith.cmpi slt, %18, %34 : index
                %38 = arith.andi %36, %37 : i1
                %39 = scf.if %38 -> (f16) {
                  %40 = memref.load %arg0[%arg6, %18] : memref<5x16xf16>
                  scf.yield %40 : f16
                } else {
                  %cst_42 = arith.constant 0.000000e+00 : f16
                  scf.yield %cst_42 : f16
                }
                memref.store %39, %alloca_2[%arg6, %arg7] : memref<8x8xf16>
              }
            }
          }
          %c0_i32_26 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_26 : i32 to index
          %c8_i32_27 = arith.constant 8 : i32
          %12 = arith.index_cast %c8_i32_27 : i32 to index
          %c1_28 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg6) = (%11) to (%13) step (%c1_28) {
            %c0_i32_31 = arith.constant 0 : i32
            %14 = arith.index_cast %c0_i32_31 : i32 to index
            %c8_i32_32 = arith.constant 8 : i32
            %15 = arith.index_cast %c8_i32_32 : i32 to index
            %c1_33 = arith.constant 1 : index
            %16 = arith.addi %14, %15 : index
            scf.parallel (%arg7) = (%14) to (%16) step (%c1_33) {
              %17 = arith.index_cast %arg7 : index to i32
              %c7_i32 = arith.constant 7 : i32
              %18 = arith.cmpi slt, %17, %c7_i32 : i32
              %19 = scf.if %18 -> (f16) {
                %20 = arith.index_cast %arg5 : index to i32
                %c8_i32_34 = arith.constant 8 : i32
                %21 = arith.muli %20, %c8_i32_34 : i32
                %22 = arith.index_cast %arg6 : index to i32
                %23 = arith.addi %21, %22 : i32
                %24 = arith.index_cast %23 : i32 to index
                %25 = memref.load %arg1[%24, %arg7] : memref<16x7xf16>
                scf.yield %25 : f16
              } else {
                %cst_34 = arith.constant 0.000000e+00 : f16
                scf.yield %cst_34 : f16
              }
              memref.store %19, %alloca_1[%arg6, %arg7] : memref<8x8xf16>
              scf.reduce 
            }
            scf.reduce 
          }
          %subview = memref.subview %alloca_2[0, 0] [8, 8] [1, 1] : memref<8x8xf16> to memref<8x8xf16, strided<[8, 1]>>
          %subview_29 = memref.subview %alloca_1[0, 0] [8, 8] [1, 1] : memref<8x8xf16> to memref<8x8xf16, strided<[8, 1]>>
          %subview_30 = memref.subview %alloca[0, 0] [8, 8] [1, 1] : memref<8x8xf32> to memref<8x8xf32, strided<[8, 1]>>
          linalg.matmul ins(%subview, %subview_29 : memref<8x8xf16, strided<[8, 1]>>, memref<8x8xf16, strided<[8, 1]>>) outs(%subview_30 : memref<8x8xf32, strided<[8, 1]>>)
        }
        %c0_17 = arith.constant 0 : index
        %c8_i32_18 = arith.constant 8 : i32
        %6 = arith.index_cast %c8_i32_18 : i32 to index
        %c1_19 = arith.constant 1 : index
        scf.for %arg5 = %c0_17 to %6 step %c1_19 {
          %c0_23 = arith.constant 0 : index
          %c8_i32_24 = arith.constant 8 : i32
          %10 = arith.index_cast %c8_i32_24 : i32 to index
          %c1_25 = arith.constant 1 : index
          scf.for %arg6 = %c0_23 to %10 step %c1_25 {
            %true = arith.constant true
            %c8_i32_26 = arith.constant 8 : i32
            %11 = arith.index_cast %c8_i32_26 : i32 to index
            %c0_27 = arith.constant 0 : index
            %12 = arith.cmpi sge, %arg5, %c0_27 : index
            %13 = arith.andi %true, %12 : i1
            %14 = arith.cmpi slt, %arg5, %11 : index
            %15 = arith.andi %13, %14 : i1
            %c8_i32_28 = arith.constant 8 : i32
            %16 = arith.index_cast %c8_i32_28 : i32 to index
            %c0_29 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg6, %c0_29 : index
            %18 = arith.andi %15, %17 : i1
            %19 = arith.cmpi slt, %arg6, %16 : index
            %20 = arith.andi %18, %19 : i1
            scf.if %20 {
              %true_30 = arith.constant true
              %c8_i32_31 = arith.constant 8 : i32
              %21 = arith.index_cast %c8_i32_31 : i32 to index
              %c0_32 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg5, %c0_32 : index
              %23 = arith.andi %true_30, %22 : i1
              %24 = arith.cmpi slt, %arg5, %21 : index
              %25 = arith.andi %23, %24 : i1
              %c8_i32_33 = arith.constant 8 : i32
              %26 = arith.index_cast %c8_i32_33 : i32 to index
              %c0_34 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg6, %c0_34 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %arg6, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f16) {
                %32 = memref.load %alloca[%arg5, %arg6] : memref<8x8xf32>
                %33 = arith.truncf %32 : f32 to f16
                scf.yield %33 : f16
              } else {
                %cst_35 = arith.constant 0.000000e+00 : f16
                scf.yield %cst_35 : f16
              }
              memref.store %31, %alloca_0[%arg5, %arg6] : memref<8x8xf16>
            }
          }
        }
        %c0_i32_20 = arith.constant 0 : i32
        %7 = arith.index_cast %c0_i32_20 : i32 to index
        %c8_i32_21 = arith.constant 8 : i32
        %8 = arith.index_cast %c8_i32_21 : i32 to index
        %c1_22 = arith.constant 1 : index
        %9 = arith.addi %7, %8 : index
        scf.parallel (%arg5) = (%7) to (%9) step (%c1_22) {
          %c0_i32_23 = arith.constant 0 : i32
          %10 = arith.index_cast %c0_i32_23 : i32 to index
          %c8_i32_24 = arith.constant 8 : i32
          %11 = arith.index_cast %c8_i32_24 : i32 to index
          %c1_25 = arith.constant 1 : index
          %12 = arith.addi %10, %11 : index
          scf.parallel (%arg6) = (%10) to (%12) step (%c1_25) {
            %13 = arith.index_cast %arg5 : index to i32
            %c5_i32 = arith.constant 5 : i32
            %14 = arith.cmpi slt, %13, %c5_i32 : i32
            %15 = arith.index_cast %arg6 : index to i32
            %c7_i32 = arith.constant 7 : i32
            %16 = arith.cmpi slt, %15, %c7_i32 : i32
            %17 = arith.andi %14, %16 : i1
            scf.if %17 {
              %18 = memref.load %alloca_0[%arg5, %arg6] : memref<8x8xf16>
              memref.store %18, %arg2[%arg5, %arg6] : memref<5x7xf16>
            }
            scf.reduce 
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
