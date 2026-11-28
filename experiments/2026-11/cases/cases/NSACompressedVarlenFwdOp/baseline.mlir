module {
  func.func @tilelang_entry(%arg0: memref<4x2x16xf32>, %arg1: memref<2x1x16xf32>, %arg2: memref<2x1x16xf32>, %arg3: memref<2xi32>, %arg4: memref<2xi32>, %arg5: memref<4x2xi32>, %arg6: memref<4x2x16xf32>, %arg7: memref<4x2xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_0 = memref.alloca() : memref<2xf32>
    %alloca_1 = memref.alloca() : memref<2xf32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<2xf32>
    %alloca_4 = memref.alloca() : memref<2x2xf32>
    %alloca_5 = memref.alloca() : memref<2x2xf32>
    %alloca_6 = memref.alloca() : memref<2xf32>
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
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_10 : memref<2x16xf32>)
      %cst_11 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_11 : f32) outs(%alloca_9 : memref<2x16xf32>)
      %cst_12 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_12 : f32) outs(%alloca_8 : memref<2x16xf32>)
      %c0_i32_13 = arith.constant 0 : i32
      %c0_14 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_15 = arith.constant 1 : index
      scf.for %arg9 = %c0_14 to %1 step %c1_15 {
        %c0_16 = arith.constant 0 : index
        %c1_i32_17 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_17 : i32 to index
        %c1_18 = arith.constant 1 : index
        scf.for %arg10 = %c0_16 to %2 step %c1_18 {
          %cst_19 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_19 : f32) outs(%alloca_7 : memref<2x16xf32>)
          %cst_20 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_20 : f32) outs(%alloca_6 : memref<2xf32>)
          %cst_21 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_21 : f32) outs(%alloca_5 : memref<2x2xf32>)
          %cst_22 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_22 : f32) outs(%alloca_4 : memref<2x2xf32>)
          %cst_23 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_23 : f32) outs(%alloca_3 : memref<2xf32>)
          %cst_24 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_24 : f32) outs(%alloca_2 : memref<2xf32>)
          %cst_25 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_25 : f32) outs(%alloca_1 : memref<2xf32>)
          %cst_26 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_26 : f32) outs(%alloca_0 : memref<2xf32>)
          %cst_27 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_27 : f32) outs(%alloca : memref<2xf32>)
          %c0_i32_28 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_28 : i32 to index
          %4 = memref.load %arg5[%arg8, %3] : memref<4x2xi32>
          %c1_i32_29 = arith.constant 1 : i32
          %5 = arith.index_cast %c1_i32_29 : i32 to index
          %6 = memref.load %arg5[%arg8, %5] : memref<4x2xi32>
          %c0_i32_30 = arith.constant 0 : i32
          %7 = arith.cmpi sle, %c0_i32_30, %4 : i32
          %c2_i32 = arith.constant 2 : i32
          %8 = arith.cmpi slt, %4, %c2_i32 : i32
          %9 = arith.andi %7, %8 : i1
          %10 = scf.if %9 -> (i32) {
            %33 = arith.index_cast %4 : i32 to index
            %34 = memref.load %arg3[%33] : memref<2xi32>
            scf.yield %34 : i32
          } else {
            %c0_i32_64 = arith.constant 0 : i32
            scf.yield %c0_i32_64 : i32
          }
          %c0_i32_31 = arith.constant 0 : i32
          %11 = arith.cmpi sle, %c0_i32_31, %4 : i32
          %c2_i32_32 = arith.constant 2 : i32
          %12 = arith.cmpi slt, %4, %c2_i32_32 : i32
          %13 = arith.andi %11, %12 : i1
          %14 = scf.if %13 -> (i32) {
            %33 = arith.index_cast %4 : i32 to index
            %34 = memref.load %arg4[%33] : memref<2xi32>
            scf.yield %34 : i32
          } else {
            %c0_i32_64 = arith.constant 0 : i32
            scf.yield %c0_i32_64 : i32
          }
          %c0_33 = arith.constant 0 : index
          %c2_i32_34 = arith.constant 2 : i32
          %15 = arith.index_cast %c2_i32_34 : i32 to index
          %c1_35 = arith.constant 1 : index
          scf.for %arg11 = %c0_33 to %15 step %c1_35 {
            %c0_64 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %33 = arith.index_cast %c16_i32 : i32 to index
            %c1_65 = arith.constant 1 : index
            scf.for %arg12 = %c0_64 to %33 step %c1_65 {
              %34 = arith.addi %10, %6 : i32
              %35 = arith.index_cast %34 : i32 to index
              %true = arith.constant true
              %c2_i32_66 = arith.constant 2 : i32
              %36 = arith.index_cast %c2_i32_66 : i32 to index
              %c0_67 = arith.constant 0 : index
              %37 = arith.cmpi sge, %arg11, %c0_67 : index
              %38 = arith.andi %true, %37 : i1
              %39 = arith.cmpi slt, %arg11, %36 : index
              %40 = arith.andi %38, %39 : i1
              %c16_i32_68 = arith.constant 16 : i32
              %41 = arith.index_cast %c16_i32_68 : i32 to index
              %c0_69 = arith.constant 0 : index
              %42 = arith.cmpi sge, %arg12, %c0_69 : index
              %43 = arith.andi %40, %42 : i1
              %44 = arith.cmpi slt, %arg12, %41 : index
              %45 = arith.andi %43, %44 : i1
              scf.if %45 {
                %true_70 = arith.constant true
                %c4_i32_71 = arith.constant 4 : i32
                %46 = arith.index_cast %c4_i32_71 : i32 to index
                %c0_72 = arith.constant 0 : index
                %47 = arith.cmpi sge, %35, %c0_72 : index
                %48 = arith.andi %true_70, %47 : i1
                %49 = arith.cmpi slt, %35, %46 : index
                %50 = arith.andi %48, %49 : i1
                %c2_i32_73 = arith.constant 2 : i32
                %51 = arith.index_cast %c2_i32_73 : i32 to index
                %c0_74 = arith.constant 0 : index
                %52 = arith.cmpi sge, %arg11, %c0_74 : index
                %53 = arith.andi %50, %52 : i1
                %54 = arith.cmpi slt, %arg11, %51 : index
                %55 = arith.andi %53, %54 : i1
                %c16_i32_75 = arith.constant 16 : i32
                %56 = arith.index_cast %c16_i32_75 : i32 to index
                %c0_76 = arith.constant 0 : index
                %57 = arith.cmpi sge, %arg12, %c0_76 : index
                %58 = arith.andi %55, %57 : i1
                %59 = arith.cmpi slt, %arg12, %56 : index
                %60 = arith.andi %58, %59 : i1
                %61 = scf.if %60 -> (f32) {
                  %62 = memref.load %arg0[%35, %arg11, %arg12] : memref<4x2x16xf32>
                  scf.yield %62 : f32
                } else {
                  %cst_77 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_77 : f32
                }
                memref.store %61, %alloca_10[%arg11, %arg12] : memref<2x16xf32>
              }
            }
          }
          %cst_36 = arith.constant 0.000000e+00 : f32
          %c0_37 = arith.constant 0 : index
          %c2_i32_38 = arith.constant 2 : i32
          %16 = arith.index_cast %c2_i32_38 : i32 to index
          %c1_39 = arith.constant 1 : index
          scf.for %arg11 = %c0_37 to %16 step %c1_39 {
            %c0_64 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %33 = arith.index_cast %c16_i32 : i32 to index
            %c1_65 = arith.constant 1 : index
            scf.for %arg12 = %c0_64 to %33 step %c1_65 {
              memref.store %cst_36, %alloca_7[%arg11, %arg12] : memref<2x16xf32>
            }
          }
          %cst_40 = arith.constant 0x7F800000 : f32
          %cst_41 = arith.constant -1.000000e+00 : f32
          %17 = arith.mulf %cst_40, %cst_41 : f32
          %c0_42 = arith.constant 0 : index
          %c2_i32_43 = arith.constant 2 : i32
          %18 = arith.index_cast %c2_i32_43 : i32 to index
          %c1_44 = arith.constant 1 : index
          scf.for %arg11 = %c0_42 to %18 step %c1_44 {
            memref.store %17, %alloca_3[%arg11] : memref<2xf32>
          }
          %cst_45 = arith.constant 0.000000e+00 : f32
          %c0_46 = arith.constant 0 : index
          %c2_i32_47 = arith.constant 2 : i32
          %19 = arith.index_cast %c2_i32_47 : i32 to index
          %c1_48 = arith.constant 1 : index
          scf.for %arg11 = %c0_46 to %19 step %c1_48 {
            memref.store %cst_45, %alloca[%arg11] : memref<2xf32>
          }
          %c0_i32_49 = arith.constant 0 : i32
          %20 = arith.index_cast %c0_i32_49 : i32 to index
          %c3_i32 = arith.constant 3 : i32
          %21 = arith.addi %6, %c3_i32 : i32
          %c4_i32_50 = arith.constant 4 : i32
          %22 = arith.floordivsi %21, %c4_i32_50 : i32
          %23 = arith.index_cast %22 : i32 to index
          %c1_51 = arith.constant 1 : index
          %24 = arith.addi %20, %23 : index
          scf.for %arg11 = %20 to %24 step %c1_51 {
            %cst_64 = arith.constant 0.000000e+00 : f32
            %c0_65 = arith.constant 0 : index
            %c2_i32_66 = arith.constant 2 : i32
            %33 = arith.index_cast %c2_i32_66 : i32 to index
            %c1_67 = arith.constant 1 : index
            scf.for %arg12 = %c0_65 to %33 step %c1_67 {
              %c0_133 = arith.constant 0 : index
              %c16_i32 = arith.constant 16 : i32
              %108 = arith.index_cast %c16_i32 : i32 to index
              %c1_134 = arith.constant 1 : index
              scf.for %arg13 = %c0_133 to %108 step %c1_134 {
                memref.store %cst_64, %alloca_9[%arg12, %arg13] : memref<2x16xf32>
              }
            }
            %cst_68 = arith.constant 0.000000e+00 : f32
            %c0_69 = arith.constant 0 : index
            %c2_i32_70 = arith.constant 2 : i32
            %34 = arith.index_cast %c2_i32_70 : i32 to index
            %c1_71 = arith.constant 1 : index
            scf.for %arg12 = %c0_69 to %34 step %c1_71 {
              %c0_133 = arith.constant 0 : index
              %c16_i32 = arith.constant 16 : i32
              %108 = arith.index_cast %c16_i32 : i32 to index
              %c1_134 = arith.constant 1 : index
              scf.for %arg13 = %c0_133 to %108 step %c1_134 {
                memref.store %cst_68, %alloca_8[%arg12, %arg13] : memref<2x16xf32>
              }
            }
            %c0_72 = arith.constant 0 : index
            %c2_i32_73 = arith.constant 2 : i32
            %c1_i32_74 = arith.constant 1 : i32
            %35 = arith.addi %6, %c1_i32_74 : i32
            %c2_i32_75 = arith.constant 2 : i32
            %36 = arith.floordivsi %35, %c2_i32_75 : i32
            %37 = arith.index_cast %arg11 : index to i32
            %c2_i32_76 = arith.constant 2 : i32
            %38 = arith.muli %37, %c2_i32_76 : i32
            %39 = arith.subi %36, %38 : i32
            %40 = arith.cmpi slt, %c2_i32_73, %39 : i32
            %41 = arith.select %40, %c2_i32_73, %39 : i32
            %42 = arith.index_cast %41 : i32 to index
            %c1_77 = arith.constant 1 : index
            scf.for %arg12 = %c0_72 to %42 step %c1_77 {
              %c0_133 = arith.constant 0 : index
              %c16_i32 = arith.constant 16 : i32
              %108 = arith.index_cast %c16_i32 : i32 to index
              %c1_134 = arith.constant 1 : index
              scf.for %arg13 = %c0_133 to %108 step %c1_134 {
                %109 = arith.index_cast %arg11 : index to i32
                %c2_i32_135 = arith.constant 2 : i32
                %110 = arith.muli %109, %c2_i32_135 : i32
                %111 = arith.addi %110, %14 : i32
                %112 = arith.index_cast %111 : i32 to index
                %113 = arith.addi %arg12, %112 : index
                %c0_i32_136 = arith.constant 0 : i32
                %114 = arith.index_cast %c0_i32_136 : i32 to index
                %true = arith.constant true
                %c2_i32_137 = arith.constant 2 : i32
                %115 = arith.index_cast %c2_i32_137 : i32 to index
                %c0_138 = arith.constant 0 : index
                %116 = arith.cmpi sge, %arg12, %c0_138 : index
                %117 = arith.andi %true, %116 : i1
                %118 = arith.cmpi slt, %arg12, %115 : index
                %119 = arith.andi %117, %118 : i1
                %c16_i32_139 = arith.constant 16 : i32
                %120 = arith.index_cast %c16_i32_139 : i32 to index
                %c0_140 = arith.constant 0 : index
                %121 = arith.cmpi sge, %arg13, %c0_140 : index
                %122 = arith.andi %119, %121 : i1
                %123 = arith.cmpi slt, %arg13, %120 : index
                %124 = arith.andi %122, %123 : i1
                scf.if %124 {
                  %true_141 = arith.constant true
                  %c2_i32_142 = arith.constant 2 : i32
                  %125 = arith.index_cast %c2_i32_142 : i32 to index
                  %c0_143 = arith.constant 0 : index
                  %126 = arith.cmpi sge, %113, %c0_143 : index
                  %127 = arith.andi %true_141, %126 : i1
                  %128 = arith.cmpi slt, %113, %125 : index
                  %129 = arith.andi %127, %128 : i1
                  %c1_i32_144 = arith.constant 1 : i32
                  %130 = arith.index_cast %c1_i32_144 : i32 to index
                  %c0_145 = arith.constant 0 : index
                  %131 = arith.cmpi sge, %114, %c0_145 : index
                  %132 = arith.andi %129, %131 : i1
                  %133 = arith.cmpi slt, %114, %130 : index
                  %134 = arith.andi %132, %133 : i1
                  %c16_i32_146 = arith.constant 16 : i32
                  %135 = arith.index_cast %c16_i32_146 : i32 to index
                  %c0_147 = arith.constant 0 : index
                  %136 = arith.cmpi sge, %arg13, %c0_147 : index
                  %137 = arith.andi %134, %136 : i1
                  %138 = arith.cmpi slt, %arg13, %135 : index
                  %139 = arith.andi %137, %138 : i1
                  %140 = scf.if %139 -> (f32) {
                    %141 = memref.load %arg1[%113, %114, %arg13] : memref<2x1x16xf32>
                    scf.yield %141 : f32
                  } else {
                    %cst_148 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_148 : f32
                  }
                  memref.store %140, %alloca_9[%arg12, %arg13] : memref<2x16xf32>
                }
              }
            }
            %c0_78 = arith.constant 0 : index
            %c2_i32_79 = arith.constant 2 : i32
            %c1_i32_80 = arith.constant 1 : i32
            %43 = arith.addi %6, %c1_i32_80 : i32
            %c2_i32_81 = arith.constant 2 : i32
            %44 = arith.floordivsi %43, %c2_i32_81 : i32
            %45 = arith.index_cast %arg11 : index to i32
            %c2_i32_82 = arith.constant 2 : i32
            %46 = arith.muli %45, %c2_i32_82 : i32
            %47 = arith.subi %44, %46 : i32
            %48 = arith.cmpi slt, %c2_i32_79, %47 : i32
            %49 = arith.select %48, %c2_i32_79, %47 : i32
            %50 = arith.index_cast %49 : i32 to index
            %c1_83 = arith.constant 1 : index
            scf.for %arg12 = %c0_78 to %50 step %c1_83 {
              %c0_133 = arith.constant 0 : index
              %c16_i32 = arith.constant 16 : i32
              %108 = arith.index_cast %c16_i32 : i32 to index
              %c1_134 = arith.constant 1 : index
              scf.for %arg13 = %c0_133 to %108 step %c1_134 {
                %109 = arith.index_cast %arg11 : index to i32
                %c2_i32_135 = arith.constant 2 : i32
                %110 = arith.muli %109, %c2_i32_135 : i32
                %111 = arith.addi %110, %14 : i32
                %112 = arith.index_cast %111 : i32 to index
                %113 = arith.addi %arg12, %112 : index
                %c0_i32_136 = arith.constant 0 : i32
                %114 = arith.index_cast %c0_i32_136 : i32 to index
                %true = arith.constant true
                %c2_i32_137 = arith.constant 2 : i32
                %115 = arith.index_cast %c2_i32_137 : i32 to index
                %c0_138 = arith.constant 0 : index
                %116 = arith.cmpi sge, %arg12, %c0_138 : index
                %117 = arith.andi %true, %116 : i1
                %118 = arith.cmpi slt, %arg12, %115 : index
                %119 = arith.andi %117, %118 : i1
                %c16_i32_139 = arith.constant 16 : i32
                %120 = arith.index_cast %c16_i32_139 : i32 to index
                %c0_140 = arith.constant 0 : index
                %121 = arith.cmpi sge, %arg13, %c0_140 : index
                %122 = arith.andi %119, %121 : i1
                %123 = arith.cmpi slt, %arg13, %120 : index
                %124 = arith.andi %122, %123 : i1
                scf.if %124 {
                  %true_141 = arith.constant true
                  %c2_i32_142 = arith.constant 2 : i32
                  %125 = arith.index_cast %c2_i32_142 : i32 to index
                  %c0_143 = arith.constant 0 : index
                  %126 = arith.cmpi sge, %113, %c0_143 : index
                  %127 = arith.andi %true_141, %126 : i1
                  %128 = arith.cmpi slt, %113, %125 : index
                  %129 = arith.andi %127, %128 : i1
                  %c1_i32_144 = arith.constant 1 : i32
                  %130 = arith.index_cast %c1_i32_144 : i32 to index
                  %c0_145 = arith.constant 0 : index
                  %131 = arith.cmpi sge, %114, %c0_145 : index
                  %132 = arith.andi %129, %131 : i1
                  %133 = arith.cmpi slt, %114, %130 : index
                  %134 = arith.andi %132, %133 : i1
                  %c16_i32_146 = arith.constant 16 : i32
                  %135 = arith.index_cast %c16_i32_146 : i32 to index
                  %c0_147 = arith.constant 0 : index
                  %136 = arith.cmpi sge, %arg13, %c0_147 : index
                  %137 = arith.andi %134, %136 : i1
                  %138 = arith.cmpi slt, %arg13, %135 : index
                  %139 = arith.andi %137, %138 : i1
                  %140 = scf.if %139 -> (f32) {
                    %141 = memref.load %arg2[%113, %114, %arg13] : memref<2x1x16xf32>
                    scf.yield %141 : f32
                  } else {
                    %cst_148 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_148 : f32
                  }
                  memref.store %140, %alloca_8[%arg12, %arg13] : memref<2x16xf32>
                }
              }
            }
            %c0_i32_84 = arith.constant 0 : i32
            %51 = arith.index_cast %c0_i32_84 : i32 to index
            %c2_i32_85 = arith.constant 2 : i32
            %52 = arith.index_cast %c2_i32_85 : i32 to index
            %c1_86 = arith.constant 1 : index
            %53 = arith.addi %51, %52 : index
            scf.parallel (%arg12) = (%51) to (%53) step (%c1_86) {
              %c0_i32_133 = arith.constant 0 : i32
              %108 = arith.index_cast %c0_i32_133 : i32 to index
              %c2_i32_134 = arith.constant 2 : i32
              %109 = arith.index_cast %c2_i32_134 : i32 to index
              %c1_135 = arith.constant 1 : index
              %110 = arith.addi %108, %109 : index
              scf.parallel (%arg13) = (%108) to (%110) step (%c1_135) {
                %111 = arith.index_cast %arg13 : index to i32
                %c1_i32_136 = arith.constant 1 : i32
                %112 = arith.addi %6, %c1_i32_136 : i32
                %c2_i32_137 = arith.constant 2 : i32
                %113 = arith.floordivsi %112, %c2_i32_137 : i32
                %114 = arith.index_cast %arg11 : index to i32
                %c2_i32_138 = arith.constant 2 : i32
                %115 = arith.muli %114, %c2_i32_138 : i32
                %116 = arith.subi %113, %115 : i32
                %117 = arith.cmpi slt, %111, %116 : i32
                %118 = scf.if %117 -> (f32) {
                  %cst_139 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_139 : f32
                } else {
                  %cst_139 = arith.constant 0x7F800000 : f32
                  %cst_140 = arith.constant -1.000000e+00 : f32
                  %119 = arith.mulf %cst_139, %cst_140 : f32
                  scf.yield %119 : f32
                }
                memref.store %118, %alloca_5[%arg12, %arg13] : memref<2x2xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            %subview = memref.subview %alloca_10[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
            %subview_87 = memref.subview %alloca_9[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
            %subview_88 = memref.subview %alloca_5[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
            linalg.matmul_transpose_b ins(%subview, %subview_87 : memref<2x16xf32, strided<[16, 1]>>, memref<2x16xf32, strided<[16, 1]>>) outs(%subview_88 : memref<2x2xf32, strided<[2, 1]>>)
            %subview_89 = memref.subview %alloca_3[0] [2] [1] : memref<2xf32> to memref<2xf32, strided<[1]>>
            %subview_90 = memref.subview %alloca_2[0] [2] [1] : memref<2xf32> to memref<2xf32, strided<[1]>>
            memref.copy %subview_89, %subview_90 : memref<2xf32, strided<[1]>> to memref<2xf32, strided<[1]>>
            %cst_91 = arith.constant 0x7F800000 : f32
            %cst_92 = arith.constant -1.000000e+00 : f32
            %54 = arith.mulf %cst_91, %cst_92 : f32
            %c0_93 = arith.constant 0 : index
            %c2_i32_94 = arith.constant 2 : i32
            %55 = arith.index_cast %c2_i32_94 : i32 to index
            %c1_95 = arith.constant 1 : index
            scf.for %arg12 = %c0_93 to %55 step %c1_95 {
              memref.store %54, %alloca_3[%arg12] : memref<2xf32>
            }
            %c0_i32_96 = arith.constant 0 : i32
            %56 = arith.index_cast %c0_i32_96 : i32 to index
            %c1_i32_97 = arith.constant 1 : i32
            %57 = arith.index_cast %c1_i32_97 : i32 to index
            %c1_98 = arith.constant 1 : index
            %58 = arith.muli %c1_98, %57 : index
            %59 = arith.addi %56, %58 : index
            %c0_i32_99 = arith.constant 0 : i32
            %60 = arith.index_cast %c0_i32_99 : i32 to index
            %c1_i32_100 = arith.constant 1 : i32
            %61 = arith.index_cast %c1_i32_100 : i32 to index
            %c1_101 = arith.constant 1 : index
            %62 = arith.muli %c1_101, %61 : index
            %63 = arith.addi %60, %62 : index
            %c0_i32_102 = arith.constant 0 : i32
            %64 = arith.index_cast %c0_i32_102 : i32 to index
            %c1_i32_103 = arith.constant 1 : i32
            %65 = arith.index_cast %c1_i32_103 : i32 to index
            %c1_104 = arith.constant 1 : index
            %66 = arith.muli %c1_104, %65 : index
            %67 = arith.addi %64, %66 : index
            %68 = memref.load %alloca_5[%56, %60] : memref<2x2xf32>
            %69 = memref.load %alloca_5[%56, %63] : memref<2x2xf32>
            %70 = arith.cmpf ogt, %68, %69 : f32
            %71 = arith.select %70, %68, %69 : f32
            memref.store %71, %alloca_3[%64] : memref<2xf32>
            %72 = memref.load %alloca_5[%59, %60] : memref<2x2xf32>
            %73 = memref.load %alloca_5[%59, %63] : memref<2x2xf32>
            %74 = arith.cmpf ogt, %72, %73 : f32
            %75 = arith.select %74, %72, %73 : f32
            memref.store %75, %alloca_3[%67] : memref<2xf32>
            %c0_i32_105 = arith.constant 0 : i32
            %76 = arith.index_cast %c0_i32_105 : i32 to index
            %c2_i32_106 = arith.constant 2 : i32
            %77 = arith.index_cast %c2_i32_106 : i32 to index
            %c1_107 = arith.constant 1 : index
            %78 = arith.addi %76, %77 : index
            scf.parallel (%arg12) = (%76) to (%78) step (%c1_107) {
              %cst_133 = arith.constant 0x7F800000 : f32
              %cst_134 = arith.constant -1.000000e+00 : f32
              %108 = arith.mulf %cst_133, %cst_134 : f32
              %109 = memref.load %alloca_3[%arg12] : memref<2xf32>
              %110 = arith.cmpf olt, %108, %109 : f32
              %111 = scf.if %110 -> (f32) {
                %112 = memref.load %alloca_2[%arg12] : memref<2xf32>
                %cst_135 = arith.constant 0.360673755 : f32
                %113 = arith.mulf %112, %cst_135 : f32
                %114 = memref.load %alloca_3[%arg12] : memref<2xf32>
                %cst_136 = arith.constant 0.360673755 : f32
                %115 = arith.mulf %114, %cst_136 : f32
                %116 = arith.subf %113, %115 : f32
                %117 = math.exp2 %116 : f32
                scf.yield %117 : f32
              } else {
                %cst_135 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_135 : f32
              }
              memref.store %111, %alloca_1[%arg12] : memref<2xf32>
              scf.reduce 
            }
            %c0_i32_108 = arith.constant 0 : i32
            %79 = arith.index_cast %c0_i32_108 : i32 to index
            %c2_i32_109 = arith.constant 2 : i32
            %80 = arith.index_cast %c2_i32_109 : i32 to index
            %c1_110 = arith.constant 1 : index
            %81 = arith.addi %79, %80 : index
            scf.parallel (%arg12) = (%79) to (%81) step (%c1_110) {
              %c0_i32_133 = arith.constant 0 : i32
              %108 = arith.index_cast %c0_i32_133 : i32 to index
              %c2_i32_134 = arith.constant 2 : i32
              %109 = arith.index_cast %c2_i32_134 : i32 to index
              %c1_135 = arith.constant 1 : index
              %110 = arith.addi %108, %109 : index
              scf.parallel (%arg13) = (%108) to (%110) step (%c1_135) {
                %cst_136 = arith.constant 0x7F800000 : f32
                %cst_137 = arith.constant -1.000000e+00 : f32
                %111 = arith.mulf %cst_136, %cst_137 : f32
                %112 = memref.load %alloca_5[%arg12, %arg13] : memref<2x2xf32>
                %113 = arith.cmpf olt, %111, %112 : f32
                %114 = scf.if %113 -> (f32) {
                  %115 = memref.load %alloca_5[%arg12, %arg13] : memref<2x2xf32>
                  %cst_138 = arith.constant 0.360673755 : f32
                  %116 = arith.mulf %115, %cst_138 : f32
                  %117 = memref.load %alloca_3[%arg12] : memref<2xf32>
                  %cst_139 = arith.constant 0.360673755 : f32
                  %118 = arith.mulf %117, %cst_139 : f32
                  %119 = arith.subf %116, %118 : f32
                  %120 = math.exp2 %119 : f32
                  scf.yield %120 : f32
                } else {
                  %cst_138 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_138 : f32
                }
                memref.store %114, %alloca_5[%arg12, %arg13] : memref<2x2xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            %c0_i32_111 = arith.constant 0 : i32
            %82 = arith.index_cast %c0_i32_111 : i32 to index
            %c2_i32_112 = arith.constant 2 : i32
            %83 = arith.index_cast %c2_i32_112 : i32 to index
            %c1_113 = arith.constant 1 : index
            %84 = arith.addi %82, %83 : index
            scf.parallel (%arg12) = (%82) to (%84) step (%c1_113) {
              %c0_i32_133 = arith.constant 0 : i32
              %108 = arith.index_cast %c0_i32_133 : i32 to index
              %c16_i32 = arith.constant 16 : i32
              %109 = arith.index_cast %c16_i32 : i32 to index
              %c1_134 = arith.constant 1 : index
              %110 = arith.addi %108, %109 : index
              scf.parallel (%arg13) = (%108) to (%110) step (%c1_134) {
                %111 = memref.load %alloca_7[%arg12, %arg13] : memref<2x16xf32>
                %112 = memref.load %alloca_1[%arg12] : memref<2xf32>
                %113 = arith.mulf %111, %112 : f32
                memref.store %113, %alloca_7[%arg12, %arg13] : memref<2x16xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            %subview_114 = memref.subview %alloca_5[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
            %subview_115 = memref.subview %alloca_4[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
            memref.copy %subview_114, %subview_115 : memref<2x2xf32, strided<[2, 1]>> to memref<2x2xf32, strided<[2, 1]>>
            %subview_116 = memref.subview %alloca_4[0, 0] [2, 2] [1, 1] : memref<2x2xf32> to memref<2x2xf32, strided<[2, 1]>>
            %subview_117 = memref.subview %alloca_8[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
            %subview_118 = memref.subview %alloca_7[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
            linalg.matmul ins(%subview_116, %subview_117 : memref<2x2xf32, strided<[2, 1]>>, memref<2x16xf32, strided<[16, 1]>>) outs(%subview_118 : memref<2x16xf32, strided<[16, 1]>>)
            %c0_i32_119 = arith.constant 0 : i32
            %85 = arith.index_cast %c0_i32_119 : i32 to index
            %c1_i32_120 = arith.constant 1 : i32
            %86 = arith.index_cast %c1_i32_120 : i32 to index
            %c1_121 = arith.constant 1 : index
            %87 = arith.muli %c1_121, %86 : index
            %88 = arith.addi %85, %87 : index
            %c0_i32_122 = arith.constant 0 : i32
            %89 = arith.index_cast %c0_i32_122 : i32 to index
            %c1_i32_123 = arith.constant 1 : i32
            %90 = arith.index_cast %c1_i32_123 : i32 to index
            %c1_124 = arith.constant 1 : index
            %91 = arith.muli %c1_124, %90 : index
            %92 = arith.addi %89, %91 : index
            %c0_i32_125 = arith.constant 0 : i32
            %93 = arith.index_cast %c0_i32_125 : i32 to index
            %c1_i32_126 = arith.constant 1 : i32
            %94 = arith.index_cast %c1_i32_126 : i32 to index
            %c1_127 = arith.constant 1 : index
            %95 = arith.muli %c1_127, %94 : index
            %96 = arith.addi %93, %95 : index
            %cst_128 = arith.constant 0.000000e+00 : f32
            %97 = memref.load %alloca_5[%85, %89] : memref<2x2xf32>
            %98 = arith.addf %cst_128, %97 : f32
            %99 = memref.load %alloca_5[%85, %92] : memref<2x2xf32>
            %100 = arith.addf %98, %99 : f32
            memref.store %100, %alloca_0[%93] : memref<2xf32>
            %cst_129 = arith.constant 0.000000e+00 : f32
            %101 = memref.load %alloca_5[%88, %89] : memref<2x2xf32>
            %102 = arith.addf %cst_129, %101 : f32
            %103 = memref.load %alloca_5[%88, %92] : memref<2x2xf32>
            %104 = arith.addf %102, %103 : f32
            memref.store %104, %alloca_0[%96] : memref<2xf32>
            %c0_i32_130 = arith.constant 0 : i32
            %105 = arith.index_cast %c0_i32_130 : i32 to index
            %c2_i32_131 = arith.constant 2 : i32
            %106 = arith.index_cast %c2_i32_131 : i32 to index
            %c1_132 = arith.constant 1 : index
            %107 = arith.addi %105, %106 : index
            scf.parallel (%arg12) = (%105) to (%107) step (%c1_132) {
              %108 = memref.load %alloca[%arg12] : memref<2xf32>
              %109 = memref.load %alloca_1[%arg12] : memref<2xf32>
              %110 = arith.mulf %108, %109 : f32
              %111 = memref.load %alloca_0[%arg12] : memref<2xf32>
              %112 = arith.addf %110, %111 : f32
              memref.store %112, %alloca[%arg12] : memref<2xf32>
              scf.reduce 
            }
          }
          %c0_i32_52 = arith.constant 0 : i32
          %25 = arith.index_cast %c0_i32_52 : i32 to index
          %c2_i32_53 = arith.constant 2 : i32
          %26 = arith.index_cast %c2_i32_53 : i32 to index
          %c1_54 = arith.constant 1 : index
          %27 = arith.addi %25, %26 : index
          scf.parallel (%arg11) = (%25) to (%27) step (%c1_54) {
            %c0_i32_64 = arith.constant 0 : i32
            %33 = arith.index_cast %c0_i32_64 : i32 to index
            %c16_i32 = arith.constant 16 : i32
            %34 = arith.index_cast %c16_i32 : i32 to index
            %c1_65 = arith.constant 1 : index
            %35 = arith.addi %33, %34 : index
            scf.parallel (%arg12) = (%33) to (%35) step (%c1_65) {
              %c0_i32_66 = arith.constant 0 : i32
              %36 = arith.cmpi slt, %c0_i32_66, %6 : i32
              %cst_67 = arith.constant 0.000000e+00 : f32
              %37 = memref.load %alloca[%arg11] : memref<2xf32>
              %38 = arith.cmpf olt, %cst_67, %37 : f32
              %39 = arith.andi %36, %38 : i1
              scf.if %39 {
                %40 = memref.load %alloca_7[%arg11, %arg12] : memref<2x16xf32>
                %41 = memref.load %alloca[%arg11] : memref<2xf32>
                %42 = arith.divf %40, %41 : f32
                memref.store %42, %alloca_7[%arg11, %arg12] : memref<2x16xf32>
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_55 = arith.constant 0 : i32
          %28 = arith.index_cast %c0_i32_55 : i32 to index
          %c2_i32_56 = arith.constant 2 : i32
          %29 = arith.index_cast %c2_i32_56 : i32 to index
          %c1_57 = arith.constant 1 : index
          %30 = arith.addi %28, %29 : index
          scf.parallel (%arg11) = (%28) to (%30) step (%c1_57) {
            %c1_i32_64 = arith.constant 1 : i32
            %33 = arith.addi %6, %c1_i32_64 : i32
            %c2_i32_65 = arith.constant 2 : i32
            %34 = arith.floordivsi %33, %c2_i32_65 : i32
            %c0_i32_66 = arith.constant 0 : i32
            %35 = arith.cmpi eq, %34, %c0_i32_66 : i32
            %36 = memref.load %alloca[%arg11] : memref<2xf32>
            %cst_67 = arith.constant 0.000000e+00 : f32
            %37 = arith.cmpf ole, %36, %cst_67 : f32
            %38 = arith.ori %35, %37 : i1
            scf.if %38 {
              %cst_68 = arith.constant 0.000000e+00 : f32
              memref.store %cst_68, %alloca_6[%arg11] : memref<2xf32>
            } else {
              %39 = memref.load %alloca_3[%arg11] : memref<2xf32>
              %cst_68 = arith.constant 0.360673755 : f32
              %40 = arith.mulf %39, %cst_68 : f32
              %41 = memref.load %alloca[%arg11] : memref<2xf32>
              %42 = math.log2 %41 : f32
              %43 = arith.addf %40, %42 : f32
              %cst_69 = arith.constant 1.44269502 : f32
              %44 = arith.divf %43, %cst_69 : f32
              memref.store %44, %alloca_6[%arg11] : memref<2xf32>
            }
            scf.reduce 
          }
          %c0_58 = arith.constant 0 : index
          %c2_i32_59 = arith.constant 2 : i32
          %31 = arith.index_cast %c2_i32_59 : i32 to index
          %c1_60 = arith.constant 1 : index
          scf.for %arg11 = %c0_58 to %31 step %c1_60 {
            %c0_64 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %33 = arith.index_cast %c16_i32 : i32 to index
            %c1_65 = arith.constant 1 : index
            scf.for %arg12 = %c0_64 to %33 step %c1_65 {
              %34 = arith.addi %10, %6 : i32
              %35 = arith.index_cast %34 : i32 to index
              %true = arith.constant true
              %c4_i32_66 = arith.constant 4 : i32
              %36 = arith.index_cast %c4_i32_66 : i32 to index
              %c0_67 = arith.constant 0 : index
              %37 = arith.cmpi sge, %35, %c0_67 : index
              %38 = arith.andi %true, %37 : i1
              %39 = arith.cmpi slt, %35, %36 : index
              %40 = arith.andi %38, %39 : i1
              %c2_i32_68 = arith.constant 2 : i32
              %41 = arith.index_cast %c2_i32_68 : i32 to index
              %c0_69 = arith.constant 0 : index
              %42 = arith.cmpi sge, %arg11, %c0_69 : index
              %43 = arith.andi %40, %42 : i1
              %44 = arith.cmpi slt, %arg11, %41 : index
              %45 = arith.andi %43, %44 : i1
              %c16_i32_70 = arith.constant 16 : i32
              %46 = arith.index_cast %c16_i32_70 : i32 to index
              %c0_71 = arith.constant 0 : index
              %47 = arith.cmpi sge, %arg12, %c0_71 : index
              %48 = arith.andi %45, %47 : i1
              %49 = arith.cmpi slt, %arg12, %46 : index
              %50 = arith.andi %48, %49 : i1
              scf.if %50 {
                %true_72 = arith.constant true
                %c2_i32_73 = arith.constant 2 : i32
                %51 = arith.index_cast %c2_i32_73 : i32 to index
                %c0_74 = arith.constant 0 : index
                %52 = arith.cmpi sge, %arg11, %c0_74 : index
                %53 = arith.andi %true_72, %52 : i1
                %54 = arith.cmpi slt, %arg11, %51 : index
                %55 = arith.andi %53, %54 : i1
                %c16_i32_75 = arith.constant 16 : i32
                %56 = arith.index_cast %c16_i32_75 : i32 to index
                %c0_76 = arith.constant 0 : index
                %57 = arith.cmpi sge, %arg12, %c0_76 : index
                %58 = arith.andi %55, %57 : i1
                %59 = arith.cmpi slt, %arg12, %56 : index
                %60 = arith.andi %58, %59 : i1
                %61 = scf.if %60 -> (f32) {
                  %62 = memref.load %alloca_7[%arg11, %arg12] : memref<2x16xf32>
                  scf.yield %62 : f32
                } else {
                  %cst_77 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_77 : f32
                }
                memref.store %61, %arg6[%35, %arg11, %arg12] : memref<4x2x16xf32>
              }
            }
          }
          %c0_61 = arith.constant 0 : index
          %c2_i32_62 = arith.constant 2 : i32
          %32 = arith.index_cast %c2_i32_62 : i32 to index
          %c1_63 = arith.constant 1 : index
          scf.for %arg11 = %c0_61 to %32 step %c1_63 {
            %33 = arith.addi %10, %6 : i32
            %34 = arith.index_cast %33 : i32 to index
            %true = arith.constant true
            %c4_i32_64 = arith.constant 4 : i32
            %35 = arith.index_cast %c4_i32_64 : i32 to index
            %c0_65 = arith.constant 0 : index
            %36 = arith.cmpi sge, %34, %c0_65 : index
            %37 = arith.andi %true, %36 : i1
            %38 = arith.cmpi slt, %34, %35 : index
            %39 = arith.andi %37, %38 : i1
            %c2_i32_66 = arith.constant 2 : i32
            %40 = arith.index_cast %c2_i32_66 : i32 to index
            %c0_67 = arith.constant 0 : index
            %41 = arith.cmpi sge, %arg11, %c0_67 : index
            %42 = arith.andi %39, %41 : i1
            %43 = arith.cmpi slt, %arg11, %40 : index
            %44 = arith.andi %42, %43 : i1
            scf.if %44 {
              %true_68 = arith.constant true
              %c2_i32_69 = arith.constant 2 : i32
              %45 = arith.index_cast %c2_i32_69 : i32 to index
              %c0_70 = arith.constant 0 : index
              %46 = arith.cmpi sge, %arg11, %c0_70 : index
              %47 = arith.andi %true_68, %46 : i1
              %48 = arith.cmpi slt, %arg11, %45 : index
              %49 = arith.andi %47, %48 : i1
              %50 = scf.if %49 -> (f32) {
                %51 = memref.load %alloca_6[%arg11] : memref<2xf32>
                scf.yield %51 : f32
              } else {
                %cst_71 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_71 : f32
              }
              memref.store %50, %arg7[%34, %arg11] : memref<4x2xf32>
            }
          }
        }
      }
    }
    return
  }
}
