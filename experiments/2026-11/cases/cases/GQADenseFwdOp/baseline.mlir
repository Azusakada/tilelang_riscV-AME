module {
  func.func @tilelang_entry(%arg0: memref<1x2x16xf32>, %arg1: memref<1x?x1x16xf32>, %arg2: memref<1x?x1x16xf32>, %arg3: memref<1x2x16xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_0 = memref.alloca() : memref<2xf32>
    %alloca_1 = memref.alloca() : memref<2xf32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<2xf32>
    %alloca_4 = memref.alloca() : memref<2x16xf32>
    %alloca_5 = memref.alloca() : memref<2x8xf32>
    %alloca_6 = memref.alloca() : memref<2x8xf32>
    %alloca_7 = memref.alloca() : memref<2x16xf32>
    %alloca_8 = memref.alloca() : memref<8x16xf32>
    %alloca_9 = memref.alloca() : memref<8x16xf32>
    %alloca_10 = memref.alloca() : memref<2x16xf32>
    %c1 = arith.constant 1 : index
    %dim = memref.dim %arg1, %c1 : memref<1x?x1x16xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_11 = arith.constant 0 : i32
    %c0_i32_12 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst : f32) outs(%alloca_10 : memref<2x16xf32>)
    %cst_13 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_13 : f32) outs(%alloca_9 : memref<8x16xf32>)
    %cst_14 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_14 : f32) outs(%alloca_8 : memref<8x16xf32>)
    %cst_15 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_15 : f32) outs(%alloca_7 : memref<2x16xf32>)
    %c0_i32_16 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1_17 = arith.constant 1 : index
    scf.for %arg4 = %c0 to %0 step %c1_17 {
      %c0_18 = arith.constant 0 : index
      %c1_i32_19 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_19 : i32 to index
      %c1_20 = arith.constant 1 : index
      scf.for %arg5 = %c0_18 to %1 step %c1_20 {
        %cst_21 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_21 : f32) outs(%alloca_6 : memref<2x8xf32>)
        %cst_22 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_22 : f32) outs(%alloca_5 : memref<2x8xf32>)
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
        %subview = memref.subview %arg0[0, 0, 0] [1, 2, 16] [1, 1, 1] : memref<1x2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
        %subview_29 = memref.subview %alloca_10[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
        memref.copy %subview, %subview_29 : memref<2x16xf32, strided<[16, 1]>> to memref<2x16xf32, strided<[16, 1]>>
        %c0_i32_30 = arith.constant 0 : i32
        %c0_31 = arith.constant 0 : index
        %c2_i32 = arith.constant 2 : i32
        %2 = arith.index_cast %c2_i32 : i32 to index
        %c1_32 = arith.constant 1 : index
        scf.for %arg6 = %c0_31 to %2 step %c1_32 {
          %c0_54 = arith.constant 0 : index
          %c16_i32 = arith.constant 16 : i32
          %18 = arith.index_cast %c16_i32 : i32 to index
          %c1_55 = arith.constant 1 : index
          scf.for %arg7 = %c0_54 to %18 step %c1_55 {
            %19 = arith.sitofp %c0_i32_30 : i32 to f32
            memref.store %19, %alloca_4[%arg6, %arg7] : memref<2x16xf32>
          }
        }
        %c0_i32_33 = arith.constant 0 : i32
        %c0_34 = arith.constant 0 : index
        %c2_i32_35 = arith.constant 2 : i32
        %3 = arith.index_cast %c2_i32_35 : i32 to index
        %c1_36 = arith.constant 1 : index
        scf.for %arg6 = %c0_34 to %3 step %c1_36 {
          %18 = arith.sitofp %c0_i32_33 : i32 to f32
          memref.store %18, %alloca[%arg6] : memref<2xf32>
        }
        %cst_37 = arith.constant 0x7F800000 : f32
        %cst_38 = arith.constant -1.000000e+00 : f32
        %4 = arith.mulf %cst_37, %cst_38 : f32
        %c0_39 = arith.constant 0 : index
        %c2_i32_40 = arith.constant 2 : i32
        %5 = arith.index_cast %c2_i32_40 : i32 to index
        %c1_41 = arith.constant 1 : index
        scf.for %arg6 = %c0_39 to %5 step %c1_41 {
          memref.store %4, %alloca_3[%arg6] : memref<2xf32>
        }
        %c0_i32_42 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_42 : i32 to index
        %7 = arith.index_cast %dim : index to i32
        %c7_i32 = arith.constant 7 : i32
        %8 = arith.addi %7, %c7_i32 : i32
        %c8_i32 = arith.constant 8 : i32
        %9 = arith.floordivsi %8, %c8_i32 : i32
        %10 = arith.index_cast %9 : i32 to index
        %c1_43 = arith.constant 1 : index
        %11 = arith.addi %6, %10 : index
        scf.for %arg6 = %6 to %11 step %c1_43 {
          %c0_54 = arith.constant 0 : index
          %c8_i32_55 = arith.constant 8 : i32
          %18 = arith.index_cast %c8_i32_55 : i32 to index
          %c1_56 = arith.constant 1 : index
          scf.for %arg7 = %c0_54 to %18 step %c1_56 {
            %c0_120 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %168 = arith.index_cast %c16_i32 : i32 to index
            %c1_121 = arith.constant 1 : index
            scf.for %arg8 = %c0_120 to %168 step %c1_121 {
              %c0_i32_122 = arith.constant 0 : i32
              %169 = arith.index_cast %c0_i32_122 : i32 to index
              %170 = arith.index_cast %arg6 : index to i32
              %c8_i32_123 = arith.constant 8 : i32
              %171 = arith.muli %170, %c8_i32_123 : i32
              %172 = arith.index_cast %171 : i32 to index
              %173 = arith.addi %arg7, %172 : index
              %c0_i32_124 = arith.constant 0 : i32
              %174 = arith.index_cast %c0_i32_124 : i32 to index
              %true = arith.constant true
              %c8_i32_125 = arith.constant 8 : i32
              %175 = arith.index_cast %c8_i32_125 : i32 to index
              %c0_126 = arith.constant 0 : index
              %176 = arith.cmpi sge, %arg7, %c0_126 : index
              %177 = arith.andi %true, %176 : i1
              %178 = arith.cmpi slt, %arg7, %175 : index
              %179 = arith.andi %177, %178 : i1
              %c16_i32_127 = arith.constant 16 : i32
              %180 = arith.index_cast %c16_i32_127 : i32 to index
              %c0_128 = arith.constant 0 : index
              %181 = arith.cmpi sge, %arg8, %c0_128 : index
              %182 = arith.andi %179, %181 : i1
              %183 = arith.cmpi slt, %arg8, %180 : index
              %184 = arith.andi %182, %183 : i1
              scf.if %184 {
                %true_129 = arith.constant true
                %c1_i32_130 = arith.constant 1 : i32
                %185 = arith.index_cast %c1_i32_130 : i32 to index
                %c0_131 = arith.constant 0 : index
                %186 = arith.cmpi sge, %169, %c0_131 : index
                %187 = arith.andi %true_129, %186 : i1
                %188 = arith.cmpi slt, %169, %185 : index
                %189 = arith.andi %187, %188 : i1
                %c0_132 = arith.constant 0 : index
                %190 = arith.cmpi sge, %173, %c0_132 : index
                %191 = arith.andi %189, %190 : i1
                %192 = arith.cmpi slt, %173, %dim : index
                %193 = arith.andi %191, %192 : i1
                %c1_i32_133 = arith.constant 1 : i32
                %194 = arith.index_cast %c1_i32_133 : i32 to index
                %c0_134 = arith.constant 0 : index
                %195 = arith.cmpi sge, %174, %c0_134 : index
                %196 = arith.andi %193, %195 : i1
                %197 = arith.cmpi slt, %174, %194 : index
                %198 = arith.andi %196, %197 : i1
                %c16_i32_135 = arith.constant 16 : i32
                %199 = arith.index_cast %c16_i32_135 : i32 to index
                %c0_136 = arith.constant 0 : index
                %200 = arith.cmpi sge, %arg8, %c0_136 : index
                %201 = arith.andi %198, %200 : i1
                %202 = arith.cmpi slt, %arg8, %199 : index
                %203 = arith.andi %201, %202 : i1
                %204 = scf.if %203 -> (f32) {
                  %205 = memref.load %arg1[%169, %173, %174, %arg8] : memref<1x?x1x16xf32>
                  scf.yield %205 : f32
                } else {
                  %cst_137 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_137 : f32
                }
                memref.store %204, %alloca_9[%arg7, %arg8] : memref<8x16xf32>
              }
            }
          }
          %c0_i32_57 = arith.constant 0 : i32
          %c0_58 = arith.constant 0 : index
          %c2_i32_59 = arith.constant 2 : i32
          %19 = arith.index_cast %c2_i32_59 : i32 to index
          %c1_60 = arith.constant 1 : index
          scf.for %arg7 = %c0_58 to %19 step %c1_60 {
            %c0_120 = arith.constant 0 : index
            %c8_i32_121 = arith.constant 8 : i32
            %168 = arith.index_cast %c8_i32_121 : i32 to index
            %c1_122 = arith.constant 1 : index
            scf.for %arg8 = %c0_120 to %168 step %c1_122 {
              %169 = arith.sitofp %c0_i32_57 : i32 to f32
              memref.store %169, %alloca_6[%arg7, %arg8] : memref<2x8xf32>
            }
          }
          %subview_61 = memref.subview %alloca_10[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
          %subview_62 = memref.subview %alloca_9[0, 0] [8, 16] [1, 1] : memref<8x16xf32> to memref<8x16xf32, strided<[16, 1]>>
          %subview_63 = memref.subview %alloca_6[0, 0] [2, 8] [1, 1] : memref<2x8xf32> to memref<2x8xf32, strided<[8, 1]>>
          linalg.matmul_transpose_b ins(%subview_61, %subview_62 : memref<2x16xf32, strided<[16, 1]>>, memref<8x16xf32, strided<[16, 1]>>) outs(%subview_63 : memref<2x8xf32, strided<[8, 1]>>)
          %c0_i32_64 = arith.constant 0 : i32
          %20 = arith.index_cast %c0_i32_64 : i32 to index
          %c2_i32_65 = arith.constant 2 : i32
          %21 = arith.index_cast %c2_i32_65 : i32 to index
          %c1_66 = arith.constant 1 : index
          %22 = arith.addi %20, %21 : index
          scf.parallel (%arg7) = (%20) to (%22) step (%c1_66) {
            %c0_i32_120 = arith.constant 0 : i32
            %168 = arith.index_cast %c0_i32_120 : i32 to index
            %c8_i32_121 = arith.constant 8 : i32
            %169 = arith.index_cast %c8_i32_121 : i32 to index
            %c1_122 = arith.constant 1 : index
            %170 = arith.addi %168, %169 : index
            scf.parallel (%arg8) = (%168) to (%170) step (%c1_122) {
              %171 = arith.index_cast %arg6 : index to i32
              %c8_i32_123 = arith.constant 8 : i32
              %172 = arith.muli %171, %c8_i32_123 : i32
              %173 = arith.index_cast %arg8 : index to i32
              %174 = arith.addi %172, %173 : i32
              %175 = arith.index_cast %dim : index to i32
              %176 = arith.cmpi slt, %174, %175 : i32
              %177 = scf.if %176 -> (f32) {
                %178 = memref.load %alloca_6[%arg7, %arg8] : memref<2x8xf32>
                scf.yield %178 : f32
              } else {
                %cst_124 = arith.constant 0x7F800000 : f32
                %cst_125 = arith.constant -1.000000e+00 : f32
                %178 = arith.mulf %cst_124, %cst_125 : f32
                scf.yield %178 : f32
              }
              memref.store %177, %alloca_6[%arg7, %arg8] : memref<2x8xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %subview_67 = memref.subview %alloca_3[0] [2] [1] : memref<2xf32> to memref<2xf32, strided<[1]>>
          %subview_68 = memref.subview %alloca_2[0] [2] [1] : memref<2xf32> to memref<2xf32, strided<[1]>>
          memref.copy %subview_67, %subview_68 : memref<2xf32, strided<[1]>> to memref<2xf32, strided<[1]>>
          %cst_69 = arith.constant 0x7F800000 : f32
          %cst_70 = arith.constant -1.000000e+00 : f32
          %23 = arith.mulf %cst_69, %cst_70 : f32
          %c0_71 = arith.constant 0 : index
          %c2_i32_72 = arith.constant 2 : i32
          %24 = arith.index_cast %c2_i32_72 : i32 to index
          %c1_73 = arith.constant 1 : index
          scf.for %arg7 = %c0_71 to %24 step %c1_73 {
            memref.store %23, %alloca_3[%arg7] : memref<2xf32>
          }
          %c0_i32_74 = arith.constant 0 : i32
          %25 = arith.index_cast %c0_i32_74 : i32 to index
          %c1_i32_75 = arith.constant 1 : i32
          %26 = arith.index_cast %c1_i32_75 : i32 to index
          %c1_76 = arith.constant 1 : index
          %27 = arith.muli %c1_76, %26 : index
          %28 = arith.addi %25, %27 : index
          %c0_i32_77 = arith.constant 0 : i32
          %29 = arith.index_cast %c0_i32_77 : i32 to index
          %c1_i32_78 = arith.constant 1 : i32
          %30 = arith.index_cast %c1_i32_78 : i32 to index
          %c1_79 = arith.constant 1 : index
          %31 = arith.muli %c1_79, %30 : index
          %32 = arith.addi %29, %31 : index
          %c2 = arith.constant 2 : index
          %33 = arith.muli %c2, %30 : index
          %34 = arith.addi %29, %33 : index
          %c3 = arith.constant 3 : index
          %35 = arith.muli %c3, %30 : index
          %36 = arith.addi %29, %35 : index
          %c4 = arith.constant 4 : index
          %37 = arith.muli %c4, %30 : index
          %38 = arith.addi %29, %37 : index
          %c5 = arith.constant 5 : index
          %39 = arith.muli %c5, %30 : index
          %40 = arith.addi %29, %39 : index
          %c6 = arith.constant 6 : index
          %41 = arith.muli %c6, %30 : index
          %42 = arith.addi %29, %41 : index
          %c7 = arith.constant 7 : index
          %43 = arith.muli %c7, %30 : index
          %44 = arith.addi %29, %43 : index
          %c0_i32_80 = arith.constant 0 : i32
          %45 = arith.index_cast %c0_i32_80 : i32 to index
          %c1_i32_81 = arith.constant 1 : i32
          %46 = arith.index_cast %c1_i32_81 : i32 to index
          %c1_82 = arith.constant 1 : index
          %47 = arith.muli %c1_82, %46 : index
          %48 = arith.addi %45, %47 : index
          %49 = memref.load %alloca_3[%45] : memref<2xf32>
          %50 = memref.load %alloca_6[%25, %29] : memref<2x8xf32>
          %51 = arith.cmpf ogt, %49, %50 : f32
          %52 = arith.select %51, %49, %50 : f32
          %53 = memref.load %alloca_6[%25, %32] : memref<2x8xf32>
          %54 = arith.cmpf ogt, %52, %53 : f32
          %55 = arith.select %54, %52, %53 : f32
          %56 = memref.load %alloca_6[%25, %34] : memref<2x8xf32>
          %57 = arith.cmpf ogt, %55, %56 : f32
          %58 = arith.select %57, %55, %56 : f32
          %59 = memref.load %alloca_6[%25, %36] : memref<2x8xf32>
          %60 = arith.cmpf ogt, %58, %59 : f32
          %61 = arith.select %60, %58, %59 : f32
          %62 = memref.load %alloca_6[%25, %38] : memref<2x8xf32>
          %63 = arith.cmpf ogt, %61, %62 : f32
          %64 = arith.select %63, %61, %62 : f32
          %65 = memref.load %alloca_6[%25, %40] : memref<2x8xf32>
          %66 = arith.cmpf ogt, %64, %65 : f32
          %67 = arith.select %66, %64, %65 : f32
          %68 = memref.load %alloca_6[%25, %42] : memref<2x8xf32>
          %69 = arith.cmpf ogt, %67, %68 : f32
          %70 = arith.select %69, %67, %68 : f32
          %71 = memref.load %alloca_6[%25, %44] : memref<2x8xf32>
          %72 = arith.cmpf ogt, %70, %71 : f32
          %73 = arith.select %72, %70, %71 : f32
          memref.store %73, %alloca_3[%45] : memref<2xf32>
          %74 = memref.load %alloca_3[%48] : memref<2xf32>
          %75 = memref.load %alloca_6[%28, %29] : memref<2x8xf32>
          %76 = arith.cmpf ogt, %74, %75 : f32
          %77 = arith.select %76, %74, %75 : f32
          %78 = memref.load %alloca_6[%28, %32] : memref<2x8xf32>
          %79 = arith.cmpf ogt, %77, %78 : f32
          %80 = arith.select %79, %77, %78 : f32
          %81 = memref.load %alloca_6[%28, %34] : memref<2x8xf32>
          %82 = arith.cmpf ogt, %80, %81 : f32
          %83 = arith.select %82, %80, %81 : f32
          %84 = memref.load %alloca_6[%28, %36] : memref<2x8xf32>
          %85 = arith.cmpf ogt, %83, %84 : f32
          %86 = arith.select %85, %83, %84 : f32
          %87 = memref.load %alloca_6[%28, %38] : memref<2x8xf32>
          %88 = arith.cmpf ogt, %86, %87 : f32
          %89 = arith.select %88, %86, %87 : f32
          %90 = memref.load %alloca_6[%28, %40] : memref<2x8xf32>
          %91 = arith.cmpf ogt, %89, %90 : f32
          %92 = arith.select %91, %89, %90 : f32
          %93 = memref.load %alloca_6[%28, %42] : memref<2x8xf32>
          %94 = arith.cmpf ogt, %92, %93 : f32
          %95 = arith.select %94, %92, %93 : f32
          %96 = memref.load %alloca_6[%28, %44] : memref<2x8xf32>
          %97 = arith.cmpf ogt, %95, %96 : f32
          %98 = arith.select %97, %95, %96 : f32
          memref.store %98, %alloca_3[%48] : memref<2xf32>
          %c0_i32_83 = arith.constant 0 : i32
          %99 = arith.index_cast %c0_i32_83 : i32 to index
          %c2_i32_84 = arith.constant 2 : i32
          %100 = arith.index_cast %c2_i32_84 : i32 to index
          %c1_85 = arith.constant 1 : index
          %101 = arith.addi %99, %100 : index
          scf.parallel (%arg7) = (%99) to (%101) step (%c1_85) {
            %168 = memref.load %alloca_2[%arg7] : memref<2xf32>
            %cst_120 = arith.constant 0.360673755 : f32
            %169 = arith.mulf %168, %cst_120 : f32
            %170 = memref.load %alloca_3[%arg7] : memref<2xf32>
            %cst_121 = arith.constant 0.360673755 : f32
            %171 = arith.mulf %170, %cst_121 : f32
            %172 = arith.subf %169, %171 : f32
            %173 = math.exp2 %172 : f32
            memref.store %173, %alloca_1[%arg7] : memref<2xf32>
            scf.reduce 
          }
          %c0_i32_86 = arith.constant 0 : i32
          %102 = arith.index_cast %c0_i32_86 : i32 to index
          %c2_i32_87 = arith.constant 2 : i32
          %103 = arith.index_cast %c2_i32_87 : i32 to index
          %c1_88 = arith.constant 1 : index
          %104 = arith.addi %102, %103 : index
          scf.parallel (%arg7) = (%102) to (%104) step (%c1_88) {
            %c0_i32_120 = arith.constant 0 : i32
            %168 = arith.index_cast %c0_i32_120 : i32 to index
            %c8_i32_121 = arith.constant 8 : i32
            %169 = arith.index_cast %c8_i32_121 : i32 to index
            %c1_122 = arith.constant 1 : index
            %170 = arith.addi %168, %169 : index
            scf.parallel (%arg8) = (%168) to (%170) step (%c1_122) {
              %171 = memref.load %alloca_6[%arg7, %arg8] : memref<2x8xf32>
              %cst_123 = arith.constant 0.360673755 : f32
              %172 = arith.mulf %171, %cst_123 : f32
              %173 = memref.load %alloca_3[%arg7] : memref<2xf32>
              %cst_124 = arith.constant 0.360673755 : f32
              %174 = arith.mulf %173, %cst_124 : f32
              %175 = arith.subf %172, %174 : f32
              %176 = math.exp2 %175 : f32
              memref.store %176, %alloca_6[%arg7, %arg8] : memref<2x8xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_89 = arith.constant 0 : i32
          %105 = arith.index_cast %c0_i32_89 : i32 to index
          %c1_i32_90 = arith.constant 1 : i32
          %106 = arith.index_cast %c1_i32_90 : i32 to index
          %c1_91 = arith.constant 1 : index
          %107 = arith.muli %c1_91, %106 : index
          %108 = arith.addi %105, %107 : index
          %c0_i32_92 = arith.constant 0 : i32
          %109 = arith.index_cast %c0_i32_92 : i32 to index
          %c1_i32_93 = arith.constant 1 : i32
          %110 = arith.index_cast %c1_i32_93 : i32 to index
          %c1_94 = arith.constant 1 : index
          %111 = arith.muli %c1_94, %110 : index
          %112 = arith.addi %109, %111 : index
          %c2_95 = arith.constant 2 : index
          %113 = arith.muli %c2_95, %110 : index
          %114 = arith.addi %109, %113 : index
          %c3_96 = arith.constant 3 : index
          %115 = arith.muli %c3_96, %110 : index
          %116 = arith.addi %109, %115 : index
          %c4_97 = arith.constant 4 : index
          %117 = arith.muli %c4_97, %110 : index
          %118 = arith.addi %109, %117 : index
          %c5_98 = arith.constant 5 : index
          %119 = arith.muli %c5_98, %110 : index
          %120 = arith.addi %109, %119 : index
          %c6_99 = arith.constant 6 : index
          %121 = arith.muli %c6_99, %110 : index
          %122 = arith.addi %109, %121 : index
          %c7_100 = arith.constant 7 : index
          %123 = arith.muli %c7_100, %110 : index
          %124 = arith.addi %109, %123 : index
          %c0_i32_101 = arith.constant 0 : i32
          %125 = arith.index_cast %c0_i32_101 : i32 to index
          %c1_i32_102 = arith.constant 1 : i32
          %126 = arith.index_cast %c1_i32_102 : i32 to index
          %c1_103 = arith.constant 1 : index
          %127 = arith.muli %c1_103, %126 : index
          %128 = arith.addi %125, %127 : index
          %cst_104 = arith.constant 0.000000e+00 : f32
          %129 = memref.load %alloca_6[%105, %109] : memref<2x8xf32>
          %130 = arith.addf %cst_104, %129 : f32
          %131 = memref.load %alloca_6[%105, %112] : memref<2x8xf32>
          %132 = arith.addf %130, %131 : f32
          %133 = memref.load %alloca_6[%105, %114] : memref<2x8xf32>
          %134 = arith.addf %132, %133 : f32
          %135 = memref.load %alloca_6[%105, %116] : memref<2x8xf32>
          %136 = arith.addf %134, %135 : f32
          %137 = memref.load %alloca_6[%105, %118] : memref<2x8xf32>
          %138 = arith.addf %136, %137 : f32
          %139 = memref.load %alloca_6[%105, %120] : memref<2x8xf32>
          %140 = arith.addf %138, %139 : f32
          %141 = memref.load %alloca_6[%105, %122] : memref<2x8xf32>
          %142 = arith.addf %140, %141 : f32
          %143 = memref.load %alloca_6[%105, %124] : memref<2x8xf32>
          %144 = arith.addf %142, %143 : f32
          memref.store %144, %alloca_0[%125] : memref<2xf32>
          %cst_105 = arith.constant 0.000000e+00 : f32
          %145 = memref.load %alloca_6[%108, %109] : memref<2x8xf32>
          %146 = arith.addf %cst_105, %145 : f32
          %147 = memref.load %alloca_6[%108, %112] : memref<2x8xf32>
          %148 = arith.addf %146, %147 : f32
          %149 = memref.load %alloca_6[%108, %114] : memref<2x8xf32>
          %150 = arith.addf %148, %149 : f32
          %151 = memref.load %alloca_6[%108, %116] : memref<2x8xf32>
          %152 = arith.addf %150, %151 : f32
          %153 = memref.load %alloca_6[%108, %118] : memref<2x8xf32>
          %154 = arith.addf %152, %153 : f32
          %155 = memref.load %alloca_6[%108, %120] : memref<2x8xf32>
          %156 = arith.addf %154, %155 : f32
          %157 = memref.load %alloca_6[%108, %122] : memref<2x8xf32>
          %158 = arith.addf %156, %157 : f32
          %159 = memref.load %alloca_6[%108, %124] : memref<2x8xf32>
          %160 = arith.addf %158, %159 : f32
          memref.store %160, %alloca_0[%128] : memref<2xf32>
          %c0_i32_106 = arith.constant 0 : i32
          %161 = arith.index_cast %c0_i32_106 : i32 to index
          %c2_i32_107 = arith.constant 2 : i32
          %162 = arith.index_cast %c2_i32_107 : i32 to index
          %c1_108 = arith.constant 1 : index
          %163 = arith.addi %161, %162 : index
          scf.parallel (%arg7) = (%161) to (%163) step (%c1_108) {
            %168 = memref.load %alloca[%arg7] : memref<2xf32>
            %169 = memref.load %alloca_1[%arg7] : memref<2xf32>
            %170 = arith.mulf %168, %169 : f32
            %171 = memref.load %alloca_0[%arg7] : memref<2xf32>
            %172 = arith.addf %170, %171 : f32
            memref.store %172, %alloca[%arg7] : memref<2xf32>
            scf.reduce 
          }
          %subview_109 = memref.subview %alloca_6[0, 0] [2, 8] [1, 1] : memref<2x8xf32> to memref<2x8xf32, strided<[8, 1]>>
          %subview_110 = memref.subview %alloca_5[0, 0] [2, 8] [1, 1] : memref<2x8xf32> to memref<2x8xf32, strided<[8, 1]>>
          memref.copy %subview_109, %subview_110 : memref<2x8xf32, strided<[8, 1]>> to memref<2x8xf32, strided<[8, 1]>>
          %c0_i32_111 = arith.constant 0 : i32
          %164 = arith.index_cast %c0_i32_111 : i32 to index
          %c2_i32_112 = arith.constant 2 : i32
          %165 = arith.index_cast %c2_i32_112 : i32 to index
          %c1_113 = arith.constant 1 : index
          %166 = arith.addi %164, %165 : index
          scf.parallel (%arg7) = (%164) to (%166) step (%c1_113) {
            %c0_i32_120 = arith.constant 0 : i32
            %168 = arith.index_cast %c0_i32_120 : i32 to index
            %c16_i32 = arith.constant 16 : i32
            %169 = arith.index_cast %c16_i32 : i32 to index
            %c1_121 = arith.constant 1 : index
            %170 = arith.addi %168, %169 : index
            scf.parallel (%arg8) = (%168) to (%170) step (%c1_121) {
              %171 = memref.load %alloca_4[%arg7, %arg8] : memref<2x16xf32>
              %172 = memref.load %alloca_1[%arg7] : memref<2xf32>
              %173 = arith.mulf %171, %172 : f32
              memref.store %173, %alloca_4[%arg7, %arg8] : memref<2x16xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_114 = arith.constant 0 : index
          %c8_i32_115 = arith.constant 8 : i32
          %167 = arith.index_cast %c8_i32_115 : i32 to index
          %c1_116 = arith.constant 1 : index
          scf.for %arg7 = %c0_114 to %167 step %c1_116 {
            %c0_120 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %168 = arith.index_cast %c16_i32 : i32 to index
            %c1_121 = arith.constant 1 : index
            scf.for %arg8 = %c0_120 to %168 step %c1_121 {
              %c0_i32_122 = arith.constant 0 : i32
              %169 = arith.index_cast %c0_i32_122 : i32 to index
              %170 = arith.index_cast %arg6 : index to i32
              %c8_i32_123 = arith.constant 8 : i32
              %171 = arith.muli %170, %c8_i32_123 : i32
              %172 = arith.index_cast %171 : i32 to index
              %173 = arith.addi %arg7, %172 : index
              %c0_i32_124 = arith.constant 0 : i32
              %174 = arith.index_cast %c0_i32_124 : i32 to index
              %true = arith.constant true
              %c8_i32_125 = arith.constant 8 : i32
              %175 = arith.index_cast %c8_i32_125 : i32 to index
              %c0_126 = arith.constant 0 : index
              %176 = arith.cmpi sge, %arg7, %c0_126 : index
              %177 = arith.andi %true, %176 : i1
              %178 = arith.cmpi slt, %arg7, %175 : index
              %179 = arith.andi %177, %178 : i1
              %c16_i32_127 = arith.constant 16 : i32
              %180 = arith.index_cast %c16_i32_127 : i32 to index
              %c0_128 = arith.constant 0 : index
              %181 = arith.cmpi sge, %arg8, %c0_128 : index
              %182 = arith.andi %179, %181 : i1
              %183 = arith.cmpi slt, %arg8, %180 : index
              %184 = arith.andi %182, %183 : i1
              scf.if %184 {
                %true_129 = arith.constant true
                %c1_i32_130 = arith.constant 1 : i32
                %185 = arith.index_cast %c1_i32_130 : i32 to index
                %c0_131 = arith.constant 0 : index
                %186 = arith.cmpi sge, %169, %c0_131 : index
                %187 = arith.andi %true_129, %186 : i1
                %188 = arith.cmpi slt, %169, %185 : index
                %189 = arith.andi %187, %188 : i1
                %c0_132 = arith.constant 0 : index
                %190 = arith.cmpi sge, %173, %c0_132 : index
                %191 = arith.andi %189, %190 : i1
                %192 = arith.cmpi slt, %173, %dim : index
                %193 = arith.andi %191, %192 : i1
                %c1_i32_133 = arith.constant 1 : i32
                %194 = arith.index_cast %c1_i32_133 : i32 to index
                %c0_134 = arith.constant 0 : index
                %195 = arith.cmpi sge, %174, %c0_134 : index
                %196 = arith.andi %193, %195 : i1
                %197 = arith.cmpi slt, %174, %194 : index
                %198 = arith.andi %196, %197 : i1
                %c16_i32_135 = arith.constant 16 : i32
                %199 = arith.index_cast %c16_i32_135 : i32 to index
                %c0_136 = arith.constant 0 : index
                %200 = arith.cmpi sge, %arg8, %c0_136 : index
                %201 = arith.andi %198, %200 : i1
                %202 = arith.cmpi slt, %arg8, %199 : index
                %203 = arith.andi %201, %202 : i1
                %204 = scf.if %203 -> (f32) {
                  %205 = memref.load %arg2[%169, %173, %174, %arg8] : memref<1x?x1x16xf32>
                  scf.yield %205 : f32
                } else {
                  %cst_137 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_137 : f32
                }
                memref.store %204, %alloca_8[%arg7, %arg8] : memref<8x16xf32>
              }
            }
          }
          %subview_117 = memref.subview %alloca_5[0, 0] [2, 8] [1, 1] : memref<2x8xf32> to memref<2x8xf32, strided<[8, 1]>>
          %subview_118 = memref.subview %alloca_8[0, 0] [8, 16] [1, 1] : memref<8x16xf32> to memref<8x16xf32, strided<[16, 1]>>
          %subview_119 = memref.subview %alloca_4[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
          linalg.matmul ins(%subview_117, %subview_118 : memref<2x8xf32, strided<[8, 1]>>, memref<8x16xf32, strided<[16, 1]>>) outs(%subview_119 : memref<2x16xf32, strided<[16, 1]>>)
        }
        %c0_i32_44 = arith.constant 0 : i32
        %12 = arith.index_cast %c0_i32_44 : i32 to index
        %c2_i32_45 = arith.constant 2 : i32
        %13 = arith.index_cast %c2_i32_45 : i32 to index
        %c1_46 = arith.constant 1 : index
        %14 = arith.addi %12, %13 : index
        scf.parallel (%arg6) = (%12) to (%14) step (%c1_46) {
          %c0_i32_54 = arith.constant 0 : i32
          %18 = arith.index_cast %c0_i32_54 : i32 to index
          %c16_i32 = arith.constant 16 : i32
          %19 = arith.index_cast %c16_i32 : i32 to index
          %c1_55 = arith.constant 1 : index
          %20 = arith.addi %18, %19 : index
          scf.parallel (%arg7) = (%18) to (%20) step (%c1_55) {
            %21 = memref.load %alloca_4[%arg6, %arg7] : memref<2x16xf32>
            %22 = memref.load %alloca[%arg6] : memref<2xf32>
            %23 = arith.divf %21, %22 : f32
            memref.store %23, %alloca_4[%arg6, %arg7] : memref<2x16xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_i32_47 = arith.constant 0 : i32
        %15 = arith.index_cast %c0_i32_47 : i32 to index
        %c2_i32_48 = arith.constant 2 : i32
        %16 = arith.index_cast %c2_i32_48 : i32 to index
        %c1_49 = arith.constant 1 : index
        %17 = arith.addi %15, %16 : index
        scf.parallel (%arg6) = (%15) to (%17) step (%c1_49) {
          %18 = memref.load %alloca[%arg6] : memref<2xf32>
          %19 = math.log2 %18 : f32
          %20 = memref.load %alloca_3[%arg6] : memref<2xf32>
          %cst_54 = arith.constant 0.360673755 : f32
          %21 = arith.mulf %20, %cst_54 : f32
          %22 = arith.addf %19, %21 : f32
          memref.store %22, %alloca[%arg6] : memref<2xf32>
          scf.reduce 
        }
        %subview_50 = memref.subview %alloca_4[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
        %subview_51 = memref.subview %alloca_7[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
        memref.copy %subview_50, %subview_51 : memref<2x16xf32, strided<[16, 1]>> to memref<2x16xf32, strided<[16, 1]>>
        %subview_52 = memref.subview %alloca_7[0, 0] [2, 16] [1, 1] : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
        %subview_53 = memref.subview %arg3[0, 0, 0] [1, 2, 16] [1, 1, 1] : memref<1x2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
        memref.copy %subview_52, %subview_53 : memref<2x16xf32, strided<[16, 1]>> to memref<2x16xf32, strided<[16, 1]>>
      }
    }
    return
  }
}
