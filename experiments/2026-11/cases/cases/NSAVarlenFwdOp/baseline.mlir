module {
  func.func @tilelang_entry(%arg0: memref<4x2x16xf32>, %arg1: memref<4x1x16xf32>, %arg2: memref<4x1x16xf32>, %arg3: memref<4x2x16xf32>, %arg4: memref<4x1x2xi32>, %arg5: memref<4x1xi32>, %arg6: memref<2xi32>, %arg7: memref<4x2xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_0 = memref.alloca() : memref<2xf32>
    %alloca_1 = memref.alloca() : memref<2xf32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<2xf32>
    %alloca_4 = memref.alloca() : memref<2x16xf32>
    %alloca_5 = memref.alloca() : memref<2x2xf32>
    %alloca_6 = memref.alloca() : memref<2x2xf32>
    %alloca_7 = memref.alloca() : memref<2x16xf32>
    %alloca_8 = memref.alloca() : memref<2x16xf32>
    %alloca_9 = memref.alloca() : memref<2x16xf32>
    %alloca_10 = memref.alloca() : memref<2x16xf32>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg8 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_11 = arith.constant 0 : i32
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_10 : memref<2x16xf32>)
      %cst_12 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_12 : f32) outs(%alloca_9 : memref<2x16xf32>)
      %cst_13 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_13 : f32) outs(%alloca_8 : memref<2x16xf32>)
      %cst_14 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_14 : f32) outs(%alloca_7 : memref<2x16xf32>)
      %c0_i32_15 = arith.constant 0 : i32
      %c0_16 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_17 = arith.constant 1 : index
      scf.for %arg9 = %c0_16 to %1 step %c1_17 {
        %c0_18 = arith.constant 0 : index
        %c1_i32_19 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_19 : i32 to index
        %c1_20 = arith.constant 1 : index
        scf.for %arg10 = %c0_18 to %2 step %c1_20 {
          %cst_21 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_21 : f32) outs(%alloca_6 : memref<2x2xf32>)
          %cst_22 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_22 : f32) outs(%alloca_5 : memref<2x2xf32>)
          %cst_23 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_23 : f32) outs(%alloca_4 : memref<2x16xf32>)
          %cst_24 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_24 : f32) outs(%alloca_3 : memref<2xf32>)
          %cst_25 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_25 : f32) outs(%alloca_2 : memref<2xf32>)
          %cst_26 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_26 : f32) outs(%alloca_1 : memref<2xf32>)
          %cst_27 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_27 : f32) outs(%alloca_0 : memref<2xf32>)
          %cst_28 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_28 : f32) outs(%alloca : memref<2xf32>)
          %c0_i32_29 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_29 : i32 to index
          %4 = memref.load %arg7[%arg8, %3] : memref<4x2xi32>
          %c1_i32_30 = arith.constant 1 : i32
          %5 = arith.index_cast %c1_i32_30 : i32 to index
          %6 = memref.load %arg7[%arg8, %5] : memref<4x2xi32>
          %c0_i32_31 = arith.constant 0 : i32
          %7 = arith.cmpi sle, %c0_i32_31, %4 : i32
          %c2_i32 = arith.constant 2 : i32
          %8 = arith.cmpi slt, %4, %c2_i32 : i32
          %9 = arith.andi %7, %8 : i1
          %10 = scf.if %9 -> (i32) {
            %29 = arith.index_cast %4 : i32 to index
            %30 = memref.load %arg6[%29] : memref<2xi32>
            scf.yield %30 : i32
          } else {
            %c0_i32_59 = arith.constant 0 : i32
            scf.yield %c0_i32_59 : i32
          }
          %c0_i32_32 = arith.constant 0 : i32
          %11 = arith.addi %10, %6 : i32
          %12 = arith.cmpi sle, %c0_i32_32, %11 : i32
          %13 = arith.addi %10, %6 : i32
          %c4_i32_33 = arith.constant 4 : i32
          %14 = arith.cmpi slt, %13, %c4_i32_33 : i32
          %15 = arith.andi %12, %14 : i1
          %16 = scf.if %15 -> (i32) {
            %29 = arith.addi %10, %6 : i32
            %30 = arith.index_cast %29 : i32 to index
            %c0_i32_59 = arith.constant 0 : i32
            %31 = arith.index_cast %c0_i32_59 : i32 to index
            %32 = memref.load %arg5[%30, %31] : memref<4x1xi32>
            scf.yield %32 : i32
          } else {
            %c0_i32_59 = arith.constant 0 : i32
            scf.yield %c0_i32_59 : i32
          }
          %c0_34 = arith.constant 0 : index
          %c2_i32_35 = arith.constant 2 : i32
          %17 = arith.index_cast %c2_i32_35 : i32 to index
          %c1_36 = arith.constant 1 : index
          scf.for %arg11 = %c0_34 to %17 step %c1_36 {
            %c0_59 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %29 = arith.index_cast %c16_i32 : i32 to index
            %c1_60 = arith.constant 1 : index
            scf.for %arg12 = %c0_59 to %29 step %c1_60 {
              %30 = arith.addi %10, %6 : i32
              %31 = arith.index_cast %30 : i32 to index
              %true = arith.constant true
              %c2_i32_61 = arith.constant 2 : i32
              %32 = arith.index_cast %c2_i32_61 : i32 to index
              %c0_62 = arith.constant 0 : index
              %33 = arith.cmpi sge, %arg11, %c0_62 : index
              %34 = arith.andi %true, %33 : i1
              %35 = arith.cmpi slt, %arg11, %32 : index
              %36 = arith.andi %34, %35 : i1
              %c16_i32_63 = arith.constant 16 : i32
              %37 = arith.index_cast %c16_i32_63 : i32 to index
              %c0_64 = arith.constant 0 : index
              %38 = arith.cmpi sge, %arg12, %c0_64 : index
              %39 = arith.andi %36, %38 : i1
              %40 = arith.cmpi slt, %arg12, %37 : index
              %41 = arith.andi %39, %40 : i1
              scf.if %41 {
                %true_65 = arith.constant true
                %c4_i32_66 = arith.constant 4 : i32
                %42 = arith.index_cast %c4_i32_66 : i32 to index
                %c0_67 = arith.constant 0 : index
                %43 = arith.cmpi sge, %31, %c0_67 : index
                %44 = arith.andi %true_65, %43 : i1
                %45 = arith.cmpi slt, %31, %42 : index
                %46 = arith.andi %44, %45 : i1
                %c2_i32_68 = arith.constant 2 : i32
                %47 = arith.index_cast %c2_i32_68 : i32 to index
                %c0_69 = arith.constant 0 : index
                %48 = arith.cmpi sge, %arg11, %c0_69 : index
                %49 = arith.andi %46, %48 : i1
                %50 = arith.cmpi slt, %arg11, %47 : index
                %51 = arith.andi %49, %50 : i1
                %c16_i32_70 = arith.constant 16 : i32
                %52 = arith.index_cast %c16_i32_70 : i32 to index
                %c0_71 = arith.constant 0 : index
                %53 = arith.cmpi sge, %arg12, %c0_71 : index
                %54 = arith.andi %51, %53 : i1
                %55 = arith.cmpi slt, %arg12, %52 : index
                %56 = arith.andi %54, %55 : i1
                %57 = scf.if %56 -> (f32) {
                  %58 = memref.load %arg0[%31, %arg11, %arg12] : memref<4x2x16xf32>
                  scf.yield %58 : f32
                } else {
                  %cst_72 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_72 : f32
                }
                memref.store %57, %alloca_10[%arg11, %arg12] : memref<2x16xf32>
              }
            }
          }
          %c0_i32_37 = arith.constant 0 : i32
          %c0_38 = arith.constant 0 : index
          %c2_i32_39 = arith.constant 2 : i32
          %18 = arith.index_cast %c2_i32_39 : i32 to index
          %c1_40 = arith.constant 1 : index
          scf.for %arg11 = %c0_38 to %18 step %c1_40 {
            %c0_59 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %29 = arith.index_cast %c16_i32 : i32 to index
            %c1_60 = arith.constant 1 : index
            scf.for %arg12 = %c0_59 to %29 step %c1_60 {
              %30 = arith.sitofp %c0_i32_37 : i32 to f32
              memref.store %30, %alloca_4[%arg11, %arg12] : memref<2x16xf32>
            }
          }
          %c0_i32_41 = arith.constant 0 : i32
          %c0_42 = arith.constant 0 : index
          %c2_i32_43 = arith.constant 2 : i32
          %19 = arith.index_cast %c2_i32_43 : i32 to index
          %c1_44 = arith.constant 1 : index
          scf.for %arg11 = %c0_42 to %19 step %c1_44 {
            %29 = arith.sitofp %c0_i32_41 : i32 to f32
            memref.store %29, %alloca[%arg11] : memref<2xf32>
          }
          %cst_45 = arith.constant 0x7F800000 : f32
          %cst_46 = arith.constant -1.000000e+00 : f32
          %20 = arith.mulf %cst_45, %cst_46 : f32
          %c0_47 = arith.constant 0 : index
          %c2_i32_48 = arith.constant 2 : i32
          %21 = arith.index_cast %c2_i32_48 : i32 to index
          %c1_49 = arith.constant 1 : index
          scf.for %arg11 = %c0_47 to %21 step %c1_49 {
            memref.store %20, %alloca_3[%arg11] : memref<2xf32>
          }
          %c0_i32_50 = arith.constant 0 : i32
          %22 = arith.index_cast %c0_i32_50 : i32 to index
          %23 = arith.index_cast %16 : i32 to index
          %c1_51 = arith.constant 1 : index
          %24 = arith.addi %22, %23 : index
          scf.for %arg11 = %22 to %24 step %c1_51 {
            %29 = arith.index_cast %arg11 : index to i32
            %c2_i32_59 = arith.constant 2 : i32
            %30 = arith.cmpi slt, %29, %c2_i32_59 : i32
            %c0_i32_60 = arith.constant 0 : i32
            %31 = arith.addi %10, %6 : i32
            %32 = arith.cmpi sle, %c0_i32_60, %31 : i32
            %33 = arith.andi %30, %32 : i1
            %34 = arith.addi %10, %6 : i32
            %c4_i32_61 = arith.constant 4 : i32
            %35 = arith.cmpi slt, %34, %c4_i32_61 : i32
            %36 = arith.andi %33, %35 : i1
            %37 = scf.if %36 -> (i32) {
              %42 = arith.addi %10, %6 : i32
              %43 = arith.index_cast %42 : i32 to index
              %c0_i32_64 = arith.constant 0 : i32
              %44 = arith.index_cast %c0_i32_64 : i32 to index
              %45 = memref.load %arg4[%43, %44, %arg11] : memref<4x1x2xi32>
              scf.yield %45 : i32
            } else {
              %c0_i32_64 = arith.constant 0 : i32
              scf.yield %c0_i32_64 : i32
            }
            %c2_i32_62 = arith.constant 2 : i32
            %38 = arith.muli %37, %c2_i32_62 : i32
            %39 = arith.cmpi sle, %38, %6 : i32
            %c0_i32_63 = arith.constant 0 : i32
            %40 = arith.cmpi sle, %c0_i32_63, %38 : i32
            %41 = arith.andi %39, %40 : i1
            scf.if %41 {
              %42 = arith.cmpi slt, %38, %6 : i32
              scf.if %42 {
                %c0_114 = arith.constant 0 : index
                %c2_i32_115 = arith.constant 2 : i32
                %106 = arith.index_cast %c2_i32_115 : i32 to index
                %c1_116 = arith.constant 1 : index
                scf.for %arg12 = %c0_114 to %106 step %c1_116 {
                  %c0_120 = arith.constant 0 : index
                  %c16_i32 = arith.constant 16 : i32
                  %108 = arith.index_cast %c16_i32 : i32 to index
                  %c1_121 = arith.constant 1 : index
                  scf.for %arg13 = %c0_120 to %108 step %c1_121 {
                    %109 = arith.addi %10, %38 : i32
                    %110 = arith.index_cast %109 : i32 to index
                    %111 = arith.addi %arg12, %110 : index
                    %c0_i32_122 = arith.constant 0 : i32
                    %112 = arith.index_cast %c0_i32_122 : i32 to index
                    %true = arith.constant true
                    %c2_i32_123 = arith.constant 2 : i32
                    %113 = arith.index_cast %c2_i32_123 : i32 to index
                    %c0_124 = arith.constant 0 : index
                    %114 = arith.cmpi sge, %arg12, %c0_124 : index
                    %115 = arith.andi %true, %114 : i1
                    %116 = arith.cmpi slt, %arg12, %113 : index
                    %117 = arith.andi %115, %116 : i1
                    %c16_i32_125 = arith.constant 16 : i32
                    %118 = arith.index_cast %c16_i32_125 : i32 to index
                    %c0_126 = arith.constant 0 : index
                    %119 = arith.cmpi sge, %arg13, %c0_126 : index
                    %120 = arith.andi %117, %119 : i1
                    %121 = arith.cmpi slt, %arg13, %118 : index
                    %122 = arith.andi %120, %121 : i1
                    scf.if %122 {
                      %true_127 = arith.constant true
                      %c4_i32_128 = arith.constant 4 : i32
                      %123 = arith.index_cast %c4_i32_128 : i32 to index
                      %c0_129 = arith.constant 0 : index
                      %124 = arith.cmpi sge, %111, %c0_129 : index
                      %125 = arith.andi %true_127, %124 : i1
                      %126 = arith.cmpi slt, %111, %123 : index
                      %127 = arith.andi %125, %126 : i1
                      %c1_i32_130 = arith.constant 1 : i32
                      %128 = arith.index_cast %c1_i32_130 : i32 to index
                      %c0_131 = arith.constant 0 : index
                      %129 = arith.cmpi sge, %112, %c0_131 : index
                      %130 = arith.andi %127, %129 : i1
                      %131 = arith.cmpi slt, %112, %128 : index
                      %132 = arith.andi %130, %131 : i1
                      %c16_i32_132 = arith.constant 16 : i32
                      %133 = arith.index_cast %c16_i32_132 : i32 to index
                      %c0_133 = arith.constant 0 : index
                      %134 = arith.cmpi sge, %arg13, %c0_133 : index
                      %135 = arith.andi %132, %134 : i1
                      %136 = arith.cmpi slt, %arg13, %133 : index
                      %137 = arith.andi %135, %136 : i1
                      %138 = scf.if %137 -> (f32) {
                        %139 = memref.load %arg1[%111, %112, %arg13] : memref<4x1x16xf32>
                        scf.yield %139 : f32
                      } else {
                        %cst_134 = arith.constant 0.000000e+00 : f32
                        scf.yield %cst_134 : f32
                      }
                      memref.store %138, %alloca_9[%arg12, %arg13] : memref<2x16xf32>
                    }
                  }
                }
                %c0_117 = arith.constant 0 : index
                %c2_i32_118 = arith.constant 2 : i32
                %107 = arith.index_cast %c2_i32_118 : i32 to index
                %c1_119 = arith.constant 1 : index
                scf.for %arg12 = %c0_117 to %107 step %c1_119 {
                  %c0_120 = arith.constant 0 : index
                  %c16_i32 = arith.constant 16 : i32
                  %108 = arith.index_cast %c16_i32 : i32 to index
                  %c1_121 = arith.constant 1 : index
                  scf.for %arg13 = %c0_120 to %108 step %c1_121 {
                    %109 = arith.addi %10, %38 : i32
                    %110 = arith.index_cast %109 : i32 to index
                    %111 = arith.addi %arg12, %110 : index
                    %c0_i32_122 = arith.constant 0 : i32
                    %112 = arith.index_cast %c0_i32_122 : i32 to index
                    %true = arith.constant true
                    %c2_i32_123 = arith.constant 2 : i32
                    %113 = arith.index_cast %c2_i32_123 : i32 to index
                    %c0_124 = arith.constant 0 : index
                    %114 = arith.cmpi sge, %arg12, %c0_124 : index
                    %115 = arith.andi %true, %114 : i1
                    %116 = arith.cmpi slt, %arg12, %113 : index
                    %117 = arith.andi %115, %116 : i1
                    %c16_i32_125 = arith.constant 16 : i32
                    %118 = arith.index_cast %c16_i32_125 : i32 to index
                    %c0_126 = arith.constant 0 : index
                    %119 = arith.cmpi sge, %arg13, %c0_126 : index
                    %120 = arith.andi %117, %119 : i1
                    %121 = arith.cmpi slt, %arg13, %118 : index
                    %122 = arith.andi %120, %121 : i1
                    scf.if %122 {
                      %true_127 = arith.constant true
                      %c4_i32_128 = arith.constant 4 : i32
                      %123 = arith.index_cast %c4_i32_128 : i32 to index
                      %c0_129 = arith.constant 0 : index
                      %124 = arith.cmpi sge, %111, %c0_129 : index
                      %125 = arith.andi %true_127, %124 : i1
                      %126 = arith.cmpi slt, %111, %123 : index
                      %127 = arith.andi %125, %126 : i1
                      %c1_i32_130 = arith.constant 1 : i32
                      %128 = arith.index_cast %c1_i32_130 : i32 to index
                      %c0_131 = arith.constant 0 : index
                      %129 = arith.cmpi sge, %112, %c0_131 : index
                      %130 = arith.andi %127, %129 : i1
                      %131 = arith.cmpi slt, %112, %128 : index
                      %132 = arith.andi %130, %131 : i1
                      %c16_i32_132 = arith.constant 16 : i32
                      %133 = arith.index_cast %c16_i32_132 : i32 to index
                      %c0_133 = arith.constant 0 : index
                      %134 = arith.cmpi sge, %arg13, %c0_133 : index
                      %135 = arith.andi %132, %134 : i1
                      %136 = arith.cmpi slt, %arg13, %133 : index
                      %137 = arith.andi %135, %136 : i1
                      %138 = scf.if %137 -> (f32) {
                        %139 = memref.load %arg2[%111, %112, %arg13] : memref<4x1x16xf32>
                        scf.yield %139 : f32
                      } else {
                        %cst_134 = arith.constant 0.000000e+00 : f32
                        scf.yield %cst_134 : f32
                      }
                      memref.store %138, %alloca_8[%arg12, %arg13] : memref<2x16xf32>
                    }
                  }
                }
              } else {
                %c0_i32_114 = arith.constant 0 : i32
                %106 = arith.index_cast %c0_i32_114 : i32 to index
                %c2_i32_115 = arith.constant 2 : i32
                %107 = arith.index_cast %c2_i32_115 : i32 to index
                %c1_116 = arith.constant 1 : index
                %108 = arith.addi %106, %107 : index
                scf.parallel (%arg12) = (%106) to (%108) step (%c1_116) {
                  %c0_i32_117 = arith.constant 0 : i32
                  %109 = arith.index_cast %c0_i32_117 : i32 to index
                  %c16_i32 = arith.constant 16 : i32
                  %110 = arith.index_cast %c16_i32 : i32 to index
                  %c1_118 = arith.constant 1 : index
                  %111 = arith.addi %109, %110 : index
                  scf.parallel (%arg13) = (%109) to (%111) step (%c1_118) {
                    %112 = arith.index_cast %arg12 : index to i32
                    %113 = arith.addi %38, %112 : i32
                    %114 = arith.cmpi sle, %113, %6 : i32
                    %true = arith.constant true
                    %115 = arith.andi %114, %true : i1
                    scf.if %115 {
                      %c0_i32_119 = arith.constant 0 : i32
                      %116 = arith.addi %10, %38 : i32
                      %117 = arith.index_cast %arg12 : index to i32
                      %118 = arith.addi %116, %117 : i32
                      %119 = arith.cmpi sle, %c0_i32_119, %118 : i32
                      %120 = arith.addi %10, %38 : i32
                      %121 = arith.index_cast %arg12 : index to i32
                      %122 = arith.addi %120, %121 : i32
                      %c4_i32_120 = arith.constant 4 : i32
                      %123 = arith.cmpi slt, %122, %c4_i32_120 : i32
                      %124 = arith.andi %119, %123 : i1
                      %125 = scf.if %124 -> (f32) {
                        %136 = arith.addi %10, %38 : i32
                        %137 = arith.index_cast %arg12 : index to i32
                        %138 = arith.addi %136, %137 : i32
                        %139 = arith.index_cast %138 : i32 to index
                        %c0_i32_123 = arith.constant 0 : i32
                        %140 = arith.index_cast %c0_i32_123 : i32 to index
                        %141 = memref.load %arg1[%139, %140, %arg13] : memref<4x1x16xf32>
                        scf.yield %141 : f32
                      } else {
                        %cst_123 = arith.constant 0.000000e+00 : f32
                        scf.yield %cst_123 : f32
                      }
                      memref.store %125, %alloca_9[%arg12, %arg13] : memref<2x16xf32>
                      %c0_i32_121 = arith.constant 0 : i32
                      %126 = arith.addi %10, %38 : i32
                      %127 = arith.index_cast %arg12 : index to i32
                      %128 = arith.addi %126, %127 : i32
                      %129 = arith.cmpi sle, %c0_i32_121, %128 : i32
                      %130 = arith.addi %10, %38 : i32
                      %131 = arith.index_cast %arg12 : index to i32
                      %132 = arith.addi %130, %131 : i32
                      %c4_i32_122 = arith.constant 4 : i32
                      %133 = arith.cmpi slt, %132, %c4_i32_122 : i32
                      %134 = arith.andi %129, %133 : i1
                      %135 = scf.if %134 -> (f32) {
                        %136 = arith.addi %10, %38 : i32
                        %137 = arith.index_cast %arg12 : index to i32
                        %138 = arith.addi %136, %137 : i32
                        %139 = arith.index_cast %138 : i32 to index
                        %c0_i32_123 = arith.constant 0 : i32
                        %140 = arith.index_cast %c0_i32_123 : i32 to index
                        %141 = memref.load %arg2[%139, %140, %arg13] : memref<4x1x16xf32>
                        scf.yield %141 : f32
                      } else {
                        %cst_123 = arith.constant 0.000000e+00 : f32
                        scf.yield %cst_123 : f32
                      }
                      memref.store %135, %alloca_8[%arg12, %arg13] : memref<2x16xf32>
                    } else {
                      %cst_119 = arith.constant 0.000000e+00 : f32
                      memref.store %cst_119, %alloca_9[%arg12, %arg13] : memref<2x16xf32>
                      %cst_120 = arith.constant 0.000000e+00 : f32
                      memref.store %cst_120, %alloca_8[%arg12, %arg13] : memref<2x16xf32>
                    }
                    scf.reduce 
                  }
                  scf.reduce 
                }
              }
              %c0_i32_64 = arith.constant 0 : i32
              %43 = arith.index_cast %c0_i32_64 : i32 to index
              %c2_i32_65 = arith.constant 2 : i32
              %44 = arith.index_cast %c2_i32_65 : i32 to index
              %c1_66 = arith.constant 1 : index
              %45 = arith.addi %43, %44 : index
              scf.parallel (%arg12) = (%43) to (%45) step (%c1_66) {
                %c0_i32_114 = arith.constant 0 : i32
                %106 = arith.index_cast %c0_i32_114 : i32 to index
                %c2_i32_115 = arith.constant 2 : i32
                %107 = arith.index_cast %c2_i32_115 : i32 to index
                %c1_116 = arith.constant 1 : index
                %108 = arith.addi %106, %107 : index
                scf.parallel (%arg13) = (%106) to (%108) step (%c1_116) {
                  %109 = arith.index_cast %arg13 : index to i32
                  %110 = arith.addi %38, %109 : i32
                  %111 = arith.cmpi sle, %110, %6 : i32
                  %112 = scf.if %111 -> (f32) {
                    %cst_117 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_117 : f32
                  } else {
                    %cst_117 = arith.constant 0x7F800000 : f32
                    %cst_118 = arith.constant -1.000000e+00 : f32
                    %113 = arith.mulf %cst_117, %cst_118 : f32
                    scf.yield %113 : f32
                  }
                  memref.store %112, %alloca_6[%arg12, %arg13] : memref<2x2xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %subview_67 = memref.subview %alloca_10[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
              %subview_68 = memref.subview %alloca_9[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
              %subview_69 = memref.subview %alloca_6[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
              linalg.matmul_transpose_b ins(%subview_67, %subview_68 : memref<2x16xf32, strided<[16, 1]>>, memref<2x16xf32, strided<[16, 1]>>) outs(%subview_69 : memref<2x2xf32, strided<[2, 1]>>)
              %subview_70 = memref.subview %alloca_3[0] [2] [1] : memref<2xf32> to memref<2xf32, strided<[1]>>
              %subview_71 = memref.subview %alloca_2[0] [2] [1] : memref<2xf32> to memref<2xf32, strided<[1]>>
              memref.copy %subview_70, %subview_71 : memref<2xf32, strided<[1]>> to memref<2xf32, strided<[1]>>
              %cst_72 = arith.constant 0x7F800000 : f32
              %cst_73 = arith.constant -1.000000e+00 : f32
              %46 = arith.mulf %cst_72, %cst_73 : f32
              %c0_74 = arith.constant 0 : index
              %c2_i32_75 = arith.constant 2 : i32
              %47 = arith.index_cast %c2_i32_75 : i32 to index
              %c1_76 = arith.constant 1 : index
              scf.for %arg12 = %c0_74 to %47 step %c1_76 {
                memref.store %46, %alloca_3[%arg12] : memref<2xf32>
              }
              %c0_i32_77 = arith.constant 0 : i32
              %48 = arith.index_cast %c0_i32_77 : i32 to index
              %c1_i32_78 = arith.constant 1 : i32
              %49 = arith.index_cast %c1_i32_78 : i32 to index
              %c1_79 = arith.constant 1 : index
              %50 = arith.muli %c1_79, %49 : index
              %51 = arith.addi %48, %50 : index
              %c0_i32_80 = arith.constant 0 : i32
              %52 = arith.index_cast %c0_i32_80 : i32 to index
              %c1_i32_81 = arith.constant 1 : i32
              %53 = arith.index_cast %c1_i32_81 : i32 to index
              %c1_82 = arith.constant 1 : index
              %54 = arith.muli %c1_82, %53 : index
              %55 = arith.addi %52, %54 : index
              %c0_i32_83 = arith.constant 0 : i32
              %56 = arith.index_cast %c0_i32_83 : i32 to index
              %c1_i32_84 = arith.constant 1 : i32
              %57 = arith.index_cast %c1_i32_84 : i32 to index
              %c1_85 = arith.constant 1 : index
              %58 = arith.muli %c1_85, %57 : index
              %59 = arith.addi %56, %58 : index
              %60 = memref.load %alloca_3[%56] : memref<2xf32>
              %61 = memref.load %alloca_6[%48, %52] : memref<2x2xf32>
              %62 = arith.cmpf ogt, %60, %61 : f32
              %63 = arith.select %62, %60, %61 : f32
              %64 = memref.load %alloca_6[%48, %55] : memref<2x2xf32>
              %65 = arith.cmpf ogt, %63, %64 : f32
              %66 = arith.select %65, %63, %64 : f32
              memref.store %66, %alloca_3[%56] : memref<2xf32>
              %67 = memref.load %alloca_3[%59] : memref<2xf32>
              %68 = memref.load %alloca_6[%51, %52] : memref<2x2xf32>
              %69 = arith.cmpf ogt, %67, %68 : f32
              %70 = arith.select %69, %67, %68 : f32
              %71 = memref.load %alloca_6[%51, %55] : memref<2x2xf32>
              %72 = arith.cmpf ogt, %70, %71 : f32
              %73 = arith.select %72, %70, %71 : f32
              memref.store %73, %alloca_3[%59] : memref<2xf32>
              %c0_i32_86 = arith.constant 0 : i32
              %74 = arith.index_cast %c0_i32_86 : i32 to index
              %c2_i32_87 = arith.constant 2 : i32
              %75 = arith.index_cast %c2_i32_87 : i32 to index
              %c1_88 = arith.constant 1 : index
              %76 = arith.addi %74, %75 : index
              scf.parallel (%arg12) = (%74) to (%76) step (%c1_88) {
                %106 = memref.load %alloca_2[%arg12] : memref<2xf32>
                %cst_114 = arith.constant 0.360673755 : f32
                %107 = arith.mulf %106, %cst_114 : f32
                %108 = memref.load %alloca_3[%arg12] : memref<2xf32>
                %cst_115 = arith.constant 0.360673755 : f32
                %109 = arith.mulf %108, %cst_115 : f32
                %110 = arith.subf %107, %109 : f32
                %111 = math.exp2 %110 : f32
                memref.store %111, %alloca_1[%arg12] : memref<2xf32>
                scf.reduce 
              }
              %c0_i32_89 = arith.constant 0 : i32
              %77 = arith.index_cast %c0_i32_89 : i32 to index
              %c2_i32_90 = arith.constant 2 : i32
              %78 = arith.index_cast %c2_i32_90 : i32 to index
              %c1_91 = arith.constant 1 : index
              %79 = arith.addi %77, %78 : index
              scf.parallel (%arg12) = (%77) to (%79) step (%c1_91) {
                %c0_i32_114 = arith.constant 0 : i32
                %106 = arith.index_cast %c0_i32_114 : i32 to index
                %c2_i32_115 = arith.constant 2 : i32
                %107 = arith.index_cast %c2_i32_115 : i32 to index
                %c1_116 = arith.constant 1 : index
                %108 = arith.addi %106, %107 : index
                scf.parallel (%arg13) = (%106) to (%108) step (%c1_116) {
                  %109 = memref.load %alloca_6[%arg12, %arg13] : memref<2x2xf32>
                  %cst_117 = arith.constant 0.360673755 : f32
                  %110 = arith.mulf %109, %cst_117 : f32
                  %111 = memref.load %alloca_3[%arg12] : memref<2xf32>
                  %cst_118 = arith.constant 0.360673755 : f32
                  %112 = arith.mulf %111, %cst_118 : f32
                  %113 = arith.subf %110, %112 : f32
                  %114 = math.exp2 %113 : f32
                  memref.store %114, %alloca_6[%arg12, %arg13] : memref<2x2xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %c0_i32_92 = arith.constant 0 : i32
              %80 = arith.index_cast %c0_i32_92 : i32 to index
              %c1_i32_93 = arith.constant 1 : i32
              %81 = arith.index_cast %c1_i32_93 : i32 to index
              %c1_94 = arith.constant 1 : index
              %82 = arith.muli %c1_94, %81 : index
              %83 = arith.addi %80, %82 : index
              %c0_i32_95 = arith.constant 0 : i32
              %84 = arith.index_cast %c0_i32_95 : i32 to index
              %c1_i32_96 = arith.constant 1 : i32
              %85 = arith.index_cast %c1_i32_96 : i32 to index
              %c1_97 = arith.constant 1 : index
              %86 = arith.muli %c1_97, %85 : index
              %87 = arith.addi %84, %86 : index
              %c0_i32_98 = arith.constant 0 : i32
              %88 = arith.index_cast %c0_i32_98 : i32 to index
              %c1_i32_99 = arith.constant 1 : i32
              %89 = arith.index_cast %c1_i32_99 : i32 to index
              %c1_100 = arith.constant 1 : index
              %90 = arith.muli %c1_100, %89 : index
              %91 = arith.addi %88, %90 : index
              %cst_101 = arith.constant 0.000000e+00 : f32
              %92 = memref.load %alloca_6[%80, %84] : memref<2x2xf32>
              %93 = arith.addf %cst_101, %92 : f32
              %94 = memref.load %alloca_6[%80, %87] : memref<2x2xf32>
              %95 = arith.addf %93, %94 : f32
              memref.store %95, %alloca_0[%88] : memref<2xf32>
              %cst_102 = arith.constant 0.000000e+00 : f32
              %96 = memref.load %alloca_6[%83, %84] : memref<2x2xf32>
              %97 = arith.addf %cst_102, %96 : f32
              %98 = memref.load %alloca_6[%83, %87] : memref<2x2xf32>
              %99 = arith.addf %97, %98 : f32
              memref.store %99, %alloca_0[%91] : memref<2xf32>
              %c0_i32_103 = arith.constant 0 : i32
              %100 = arith.index_cast %c0_i32_103 : i32 to index
              %c2_i32_104 = arith.constant 2 : i32
              %101 = arith.index_cast %c2_i32_104 : i32 to index
              %c1_105 = arith.constant 1 : index
              %102 = arith.addi %100, %101 : index
              scf.parallel (%arg12) = (%100) to (%102) step (%c1_105) {
                %106 = memref.load %alloca[%arg12] : memref<2xf32>
                %107 = memref.load %alloca_1[%arg12] : memref<2xf32>
                %108 = arith.mulf %106, %107 : f32
                %109 = memref.load %alloca_0[%arg12] : memref<2xf32>
                %110 = arith.addf %108, %109 : f32
                memref.store %110, %alloca[%arg12] : memref<2xf32>
                scf.reduce 
              }
              %subview_106 = memref.subview %alloca_6[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
              %subview_107 = memref.subview %alloca_5[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
              memref.copy %subview_106, %subview_107 : memref<2x2xf32, strided<[2, 1]>> to memref<2x2xf32, strided<[2, 1]>>
              %c0_i32_108 = arith.constant 0 : i32
              %103 = arith.index_cast %c0_i32_108 : i32 to index
              %c2_i32_109 = arith.constant 2 : i32
              %104 = arith.index_cast %c2_i32_109 : i32 to index
              %c1_110 = arith.constant 1 : index
              %105 = arith.addi %103, %104 : index
              scf.parallel (%arg12) = (%103) to (%105) step (%c1_110) {
                %c0_i32_114 = arith.constant 0 : i32
                %106 = arith.index_cast %c0_i32_114 : i32 to index
                %c16_i32 = arith.constant 16 : i32
                %107 = arith.index_cast %c16_i32 : i32 to index
                %c1_115 = arith.constant 1 : index
                %108 = arith.addi %106, %107 : index
                scf.parallel (%arg13) = (%106) to (%108) step (%c1_115) {
                  %109 = memref.load %alloca_4[%arg12, %arg13] : memref<2x16xf32>
                  %110 = memref.load %alloca_1[%arg12] : memref<2xf32>
                  %111 = arith.mulf %109, %110 : f32
                  memref.store %111, %alloca_4[%arg12, %arg13] : memref<2x16xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %subview_111 = memref.subview %alloca_5[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
              %subview_112 = memref.subview %alloca_8[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
              %subview_113 = memref.subview %alloca_4[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
              linalg.matmul ins(%subview_111, %subview_112 : memref<2x2xf32, strided<[2, 1]>>, memref<2x16xf32, strided<[16, 1]>>) outs(%subview_113 : memref<2x16xf32, strided<[16, 1]>>)
            }
          }
          %c0_i32_52 = arith.constant 0 : i32
          %25 = arith.index_cast %c0_i32_52 : i32 to index
          %c2_i32_53 = arith.constant 2 : i32
          %26 = arith.index_cast %c2_i32_53 : i32 to index
          %c1_54 = arith.constant 1 : index
          %27 = arith.addi %25, %26 : index
          scf.parallel (%arg11) = (%25) to (%27) step (%c1_54) {
            %c0_i32_59 = arith.constant 0 : i32
            %29 = arith.index_cast %c0_i32_59 : i32 to index
            %c16_i32 = arith.constant 16 : i32
            %30 = arith.index_cast %c16_i32 : i32 to index
            %c1_60 = arith.constant 1 : index
            %31 = arith.addi %29, %30 : index
            scf.parallel (%arg12) = (%29) to (%31) step (%c1_60) {
              %32 = memref.load %alloca[%arg11] : memref<2xf32>
              %cst_61 = arith.constant 0.000000e+00 : f32
              %33 = arith.cmpf oeq, %32, %cst_61 : f32
              %34 = scf.if %33 -> (f32) {
                %cst_62 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_62 : f32
              } else {
                %35 = memref.load %alloca_4[%arg11, %arg12] : memref<2x16xf32>
                %36 = memref.load %alloca[%arg11] : memref<2xf32>
                %37 = arith.divf %35, %36 : f32
                scf.yield %37 : f32
              }
              memref.store %34, %alloca_4[%arg11, %arg12] : memref<2x16xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %subview = memref.subview %alloca_4[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
          %subview_55 = memref.subview %alloca_7[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
          memref.copy %subview, %subview_55 : memref<2x16xf32, strided<[16, 1]>> to memref<2x16xf32, strided<[16, 1]>>
          %c0_56 = arith.constant 0 : index
          %c2_i32_57 = arith.constant 2 : i32
          %28 = arith.index_cast %c2_i32_57 : i32 to index
          %c1_58 = arith.constant 1 : index
          scf.for %arg11 = %c0_56 to %28 step %c1_58 {
            %c0_59 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %29 = arith.index_cast %c16_i32 : i32 to index
            %c1_60 = arith.constant 1 : index
            scf.for %arg12 = %c0_59 to %29 step %c1_60 {
              %30 = arith.addi %10, %6 : i32
              %31 = arith.index_cast %30 : i32 to index
              %true = arith.constant true
              %c4_i32_61 = arith.constant 4 : i32
              %32 = arith.index_cast %c4_i32_61 : i32 to index
              %c0_62 = arith.constant 0 : index
              %33 = arith.cmpi sge, %31, %c0_62 : index
              %34 = arith.andi %true, %33 : i1
              %35 = arith.cmpi slt, %31, %32 : index
              %36 = arith.andi %34, %35 : i1
              %c2_i32_63 = arith.constant 2 : i32
              %37 = arith.index_cast %c2_i32_63 : i32 to index
              %c0_64 = arith.constant 0 : index
              %38 = arith.cmpi sge, %arg11, %c0_64 : index
              %39 = arith.andi %36, %38 : i1
              %40 = arith.cmpi slt, %arg11, %37 : index
              %41 = arith.andi %39, %40 : i1
              %c16_i32_65 = arith.constant 16 : i32
              %42 = arith.index_cast %c16_i32_65 : i32 to index
              %c0_66 = arith.constant 0 : index
              %43 = arith.cmpi sge, %arg12, %c0_66 : index
              %44 = arith.andi %41, %43 : i1
              %45 = arith.cmpi slt, %arg12, %42 : index
              %46 = arith.andi %44, %45 : i1
              scf.if %46 {
                %true_67 = arith.constant true
                %c2_i32_68 = arith.constant 2 : i32
                %47 = arith.index_cast %c2_i32_68 : i32 to index
                %c0_69 = arith.constant 0 : index
                %48 = arith.cmpi sge, %arg11, %c0_69 : index
                %49 = arith.andi %true_67, %48 : i1
                %50 = arith.cmpi slt, %arg11, %47 : index
                %51 = arith.andi %49, %50 : i1
                %c16_i32_70 = arith.constant 16 : i32
                %52 = arith.index_cast %c16_i32_70 : i32 to index
                %c0_71 = arith.constant 0 : index
                %53 = arith.cmpi sge, %arg12, %c0_71 : index
                %54 = arith.andi %51, %53 : i1
                %55 = arith.cmpi slt, %arg12, %52 : index
                %56 = arith.andi %54, %55 : i1
                %57 = scf.if %56 -> (f32) {
                  %58 = memref.load %alloca_7[%arg11, %arg12] : memref<2x16xf32>
                  scf.yield %58 : f32
                } else {
                  %cst_72 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_72 : f32
                }
                memref.store %57, %arg3[%31, %arg11, %arg12] : memref<4x2x16xf32>
              }
            }
          }
        }
      }
    }
    return
  }
}
