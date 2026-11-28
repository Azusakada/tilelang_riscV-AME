module {
  func.func @tilelang_entry(%arg0: memref<?x4x4xf32>, %arg1: memref<?x4x4xf32>, %arg2: memref<?x4x4xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1x4x4xf32>
    %alloca_0 = memref.alloca() : memref<1x4xf32>
    %alloca_1 = memref.alloca() : memref<1x4x4xf32>
    %alloca_2 = memref.alloca() : memref<1x4xf32>
    %alloca_3 = memref.alloca() : memref<1x4xf32>
    %alloca_4 = memref.alloca() : memref<1x4xf32>
    %alloca_5 = memref.alloca() : memref<1x4xf32>
    %alloca_6 = memref.alloca() : memref<1x4x4xf32>
    %alloca_7 = memref.alloca() : memref<1x4x4xf32>
    %alloca_8 = memref.alloca() : memref<2x1x4xf32>
    %alloca_9 = memref.alloca() : memref<2x1x4x4xf32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x4x4xf32>
    %c0_10 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0_10 to %dim step %c1 {
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_9 : memref<2x1x4x4xf32>)
      %cst_11 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_11 : f32) outs(%alloca_8 : memref<2x1x4xf32>)
      %c0_i32 = arith.constant 0 : i32
      %c0_12 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %0 = arith.index_cast %c1_i32 : i32 to index
      %c1_13 = arith.constant 1 : index
      scf.for %arg4 = %c0_12 to %0 step %c1_13 {
        %c0_14 = arith.constant 0 : index
        %c1_i32_15 = arith.constant 1 : i32
        %1 = arith.index_cast %c1_i32_15 : i32 to index
        %c1_16 = arith.constant 1 : index
        scf.for %arg5 = %c0_14 to %1 step %c1_16 {
          %cst_17 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_17 : f32) outs(%alloca_7 : memref<1x4x4xf32>)
          %cst_18 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_18 : f32) outs(%alloca_6 : memref<1x4x4xf32>)
          %cst_19 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_19 : f32) outs(%alloca_5 : memref<1x4xf32>)
          %cst_20 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_20 : f32) outs(%alloca_4 : memref<1x4xf32>)
          %cst_21 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_21 : f32) outs(%alloca_3 : memref<1x4xf32>)
          %cst_22 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_22 : f32) outs(%alloca_2 : memref<1x4xf32>)
          %cst_23 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_23 : f32) outs(%alloca_1 : memref<1x4x4xf32>)
          %cst_24 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_24 : f32) outs(%alloca_0 : memref<1x4xf32>)
          %cst_25 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_25 : f32) outs(%alloca : memref<1x4x4xf32>)
          %c0_26 = arith.constant 0 : index
          %c1_i32_27 = arith.constant 1 : i32
          %2 = arith.index_cast %c1_i32_27 : i32 to index
          %c1_28 = arith.constant 1 : index
          scf.for %arg6 = %c0_26 to %2 step %c1_28 {
            %c0_141 = arith.constant 0 : index
            %c4_i32 = arith.constant 4 : i32
            %266 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            scf.for %arg7 = %c0_141 to %266 step %c1_142 {
              %c0_143 = arith.constant 0 : index
              %c4_i32_144 = arith.constant 4 : i32
              %267 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              scf.for %arg8 = %c0_143 to %267 step %c1_145 {
                %true = arith.constant true
                %c1_i32_146 = arith.constant 1 : i32
                %268 = arith.index_cast %c1_i32_146 : i32 to index
                %c0_147 = arith.constant 0 : index
                %269 = arith.cmpi sge, %arg6, %c0_147 : index
                %270 = arith.andi %true, %269 : i1
                %271 = arith.cmpi slt, %arg6, %268 : index
                %272 = arith.andi %270, %271 : i1
                %c4_i32_148 = arith.constant 4 : i32
                %273 = arith.index_cast %c4_i32_148 : i32 to index
                %c0_149 = arith.constant 0 : index
                %274 = arith.cmpi sge, %arg7, %c0_149 : index
                %275 = arith.andi %272, %274 : i1
                %276 = arith.cmpi slt, %arg7, %273 : index
                %277 = arith.andi %275, %276 : i1
                %c4_i32_150 = arith.constant 4 : i32
                %278 = arith.index_cast %c4_i32_150 : i32 to index
                %c0_151 = arith.constant 0 : index
                %279 = arith.cmpi sge, %arg8, %c0_151 : index
                %280 = arith.andi %277, %279 : i1
                %281 = arith.cmpi slt, %arg8, %278 : index
                %282 = arith.andi %280, %281 : i1
                scf.if %282 {
                  %true_152 = arith.constant true
                  %c0_153 = arith.constant 0 : index
                  %283 = arith.cmpi sge, %arg3, %c0_153 : index
                  %284 = arith.andi %true_152, %283 : i1
                  %285 = arith.cmpi slt, %arg3, %dim : index
                  %286 = arith.andi %284, %285 : i1
                  %c4_i32_154 = arith.constant 4 : i32
                  %287 = arith.index_cast %c4_i32_154 : i32 to index
                  %c0_155 = arith.constant 0 : index
                  %288 = arith.cmpi sge, %arg7, %c0_155 : index
                  %289 = arith.andi %286, %288 : i1
                  %290 = arith.cmpi slt, %arg7, %287 : index
                  %291 = arith.andi %289, %290 : i1
                  %c4_i32_156 = arith.constant 4 : i32
                  %292 = arith.index_cast %c4_i32_156 : i32 to index
                  %c0_157 = arith.constant 0 : index
                  %293 = arith.cmpi sge, %arg8, %c0_157 : index
                  %294 = arith.andi %291, %293 : i1
                  %295 = arith.cmpi slt, %arg8, %292 : index
                  %296 = arith.andi %294, %295 : i1
                  %297 = scf.if %296 -> (f32) {
                    %298 = memref.load %arg0[%arg3, %arg7, %arg8] : memref<?x4x4xf32>
                    scf.yield %298 : f32
                  } else {
                    %cst_158 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_158 : f32
                  }
                  memref.store %297, %alloca_7[%arg6, %arg7, %arg8] : memref<1x4x4xf32>
                }
              }
            }
          }
          %c0_29 = arith.constant 0 : index
          %c1_i32_30 = arith.constant 1 : i32
          %3 = arith.index_cast %c1_i32_30 : i32 to index
          %c1_31 = arith.constant 1 : index
          scf.for %arg6 = %c0_29 to %3 step %c1_31 {
            %c0_141 = arith.constant 0 : index
            %c4_i32 = arith.constant 4 : i32
            %266 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            scf.for %arg7 = %c0_141 to %266 step %c1_142 {
              %c0_143 = arith.constant 0 : index
              %c4_i32_144 = arith.constant 4 : i32
              %267 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              scf.for %arg8 = %c0_143 to %267 step %c1_145 {
                %true = arith.constant true
                %c1_i32_146 = arith.constant 1 : i32
                %268 = arith.index_cast %c1_i32_146 : i32 to index
                %c0_147 = arith.constant 0 : index
                %269 = arith.cmpi sge, %arg6, %c0_147 : index
                %270 = arith.andi %true, %269 : i1
                %271 = arith.cmpi slt, %arg6, %268 : index
                %272 = arith.andi %270, %271 : i1
                %c4_i32_148 = arith.constant 4 : i32
                %273 = arith.index_cast %c4_i32_148 : i32 to index
                %c0_149 = arith.constant 0 : index
                %274 = arith.cmpi sge, %arg7, %c0_149 : index
                %275 = arith.andi %272, %274 : i1
                %276 = arith.cmpi slt, %arg7, %273 : index
                %277 = arith.andi %275, %276 : i1
                %c4_i32_150 = arith.constant 4 : i32
                %278 = arith.index_cast %c4_i32_150 : i32 to index
                %c0_151 = arith.constant 0 : index
                %279 = arith.cmpi sge, %arg8, %c0_151 : index
                %280 = arith.andi %277, %279 : i1
                %281 = arith.cmpi slt, %arg8, %278 : index
                %282 = arith.andi %280, %281 : i1
                scf.if %282 {
                  %true_152 = arith.constant true
                  %c0_153 = arith.constant 0 : index
                  %283 = arith.cmpi sge, %arg3, %c0_153 : index
                  %284 = arith.andi %true_152, %283 : i1
                  %285 = arith.cmpi slt, %arg3, %dim : index
                  %286 = arith.andi %284, %285 : i1
                  %c4_i32_154 = arith.constant 4 : i32
                  %287 = arith.index_cast %c4_i32_154 : i32 to index
                  %c0_155 = arith.constant 0 : index
                  %288 = arith.cmpi sge, %arg7, %c0_155 : index
                  %289 = arith.andi %286, %288 : i1
                  %290 = arith.cmpi slt, %arg7, %287 : index
                  %291 = arith.andi %289, %290 : i1
                  %c4_i32_156 = arith.constant 4 : i32
                  %292 = arith.index_cast %c4_i32_156 : i32 to index
                  %c0_157 = arith.constant 0 : index
                  %293 = arith.cmpi sge, %arg8, %c0_157 : index
                  %294 = arith.andi %291, %293 : i1
                  %295 = arith.cmpi slt, %arg8, %292 : index
                  %296 = arith.andi %294, %295 : i1
                  %297 = scf.if %296 -> (f32) {
                    %298 = memref.load %arg1[%arg3, %arg7, %arg8] : memref<?x4x4xf32>
                    scf.yield %298 : f32
                  } else {
                    %cst_158 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_158 : f32
                  }
                  memref.store %297, %alloca_6[%arg6, %arg7, %arg8] : memref<1x4x4xf32>
                }
              }
            }
          }
          %c0_i32_32 = arith.constant 0 : i32
          %4 = arith.index_cast %c0_i32_32 : i32 to index
          %c0_i32_33 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_33 : i32 to index
          %c1_i32_34 = arith.constant 1 : i32
          %6 = arith.index_cast %c1_i32_34 : i32 to index
          %c1_35 = arith.constant 1 : index
          %7 = arith.muli %c1_35, %6 : index
          %8 = arith.addi %5, %7 : index
          %c2 = arith.constant 2 : index
          %9 = arith.muli %c2, %6 : index
          %10 = arith.addi %5, %9 : index
          %c3 = arith.constant 3 : index
          %11 = arith.muli %c3, %6 : index
          %12 = arith.addi %5, %11 : index
          %c0_i32_36 = arith.constant 0 : i32
          %13 = arith.index_cast %c0_i32_36 : i32 to index
          %c1_i32_37 = arith.constant 1 : i32
          %14 = arith.index_cast %c1_i32_37 : i32 to index
          %c1_38 = arith.constant 1 : index
          %15 = arith.muli %c1_38, %14 : index
          %16 = arith.addi %13, %15 : index
          %c2_39 = arith.constant 2 : index
          %17 = arith.muli %c2_39, %14 : index
          %18 = arith.addi %13, %17 : index
          %c3_40 = arith.constant 3 : index
          %19 = arith.muli %c3_40, %14 : index
          %20 = arith.addi %13, %19 : index
          %c0_i32_41 = arith.constant 0 : i32
          %21 = arith.index_cast %c0_i32_41 : i32 to index
          %c0_i32_42 = arith.constant 0 : i32
          %22 = arith.index_cast %c0_i32_42 : i32 to index
          %c1_i32_43 = arith.constant 1 : i32
          %23 = arith.index_cast %c1_i32_43 : i32 to index
          %c1_44 = arith.constant 1 : index
          %24 = arith.muli %c1_44, %23 : index
          %25 = arith.addi %22, %24 : index
          %c2_45 = arith.constant 2 : index
          %26 = arith.muli %c2_45, %23 : index
          %27 = arith.addi %22, %26 : index
          %c3_46 = arith.constant 3 : index
          %28 = arith.muli %c3_46, %23 : index
          %29 = arith.addi %22, %28 : index
          %30 = memref.load %alloca_6[%4, %5, %13] : memref<1x4x4xf32>
          %31 = memref.load %alloca_6[%4, %5, %16] : memref<1x4x4xf32>
          %32 = arith.cmpf ogt, %30, %31 : f32
          %33 = arith.select %32, %30, %31 : f32
          %34 = memref.load %alloca_6[%4, %5, %18] : memref<1x4x4xf32>
          %35 = arith.cmpf ogt, %33, %34 : f32
          %36 = arith.select %35, %33, %34 : f32
          %37 = memref.load %alloca_6[%4, %5, %20] : memref<1x4x4xf32>
          %38 = arith.cmpf ogt, %36, %37 : f32
          %39 = arith.select %38, %36, %37 : f32
          memref.store %39, %alloca_0[%21, %22] : memref<1x4xf32>
          %40 = memref.load %alloca_6[%4, %8, %13] : memref<1x4x4xf32>
          %41 = memref.load %alloca_6[%4, %8, %16] : memref<1x4x4xf32>
          %42 = arith.cmpf ogt, %40, %41 : f32
          %43 = arith.select %42, %40, %41 : f32
          %44 = memref.load %alloca_6[%4, %8, %18] : memref<1x4x4xf32>
          %45 = arith.cmpf ogt, %43, %44 : f32
          %46 = arith.select %45, %43, %44 : f32
          %47 = memref.load %alloca_6[%4, %8, %20] : memref<1x4x4xf32>
          %48 = arith.cmpf ogt, %46, %47 : f32
          %49 = arith.select %48, %46, %47 : f32
          memref.store %49, %alloca_0[%21, %25] : memref<1x4xf32>
          %50 = memref.load %alloca_6[%4, %10, %13] : memref<1x4x4xf32>
          %51 = memref.load %alloca_6[%4, %10, %16] : memref<1x4x4xf32>
          %52 = arith.cmpf ogt, %50, %51 : f32
          %53 = arith.select %52, %50, %51 : f32
          %54 = memref.load %alloca_6[%4, %10, %18] : memref<1x4x4xf32>
          %55 = arith.cmpf ogt, %53, %54 : f32
          %56 = arith.select %55, %53, %54 : f32
          %57 = memref.load %alloca_6[%4, %10, %20] : memref<1x4x4xf32>
          %58 = arith.cmpf ogt, %56, %57 : f32
          %59 = arith.select %58, %56, %57 : f32
          memref.store %59, %alloca_0[%21, %27] : memref<1x4xf32>
          %60 = memref.load %alloca_6[%4, %12, %13] : memref<1x4x4xf32>
          %61 = memref.load %alloca_6[%4, %12, %16] : memref<1x4x4xf32>
          %62 = arith.cmpf ogt, %60, %61 : f32
          %63 = arith.select %62, %60, %61 : f32
          %64 = memref.load %alloca_6[%4, %12, %18] : memref<1x4x4xf32>
          %65 = arith.cmpf ogt, %63, %64 : f32
          %66 = arith.select %65, %63, %64 : f32
          %67 = memref.load %alloca_6[%4, %12, %20] : memref<1x4x4xf32>
          %68 = arith.cmpf ogt, %66, %67 : f32
          %69 = arith.select %68, %66, %67 : f32
          memref.store %69, %alloca_0[%21, %29] : memref<1x4xf32>
          %c0_i32_47 = arith.constant 0 : i32
          %70 = arith.index_cast %c0_i32_47 : i32 to index
          %c1_i32_48 = arith.constant 1 : i32
          %71 = arith.index_cast %c1_i32_48 : i32 to index
          %c1_49 = arith.constant 1 : index
          %72 = arith.addi %70, %71 : index
          scf.parallel (%arg6) = (%70) to (%72) step (%c1_49) {
            %c0_i32_141 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_141 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %267 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_142) {
              %c0_i32_143 = arith.constant 0 : i32
              %269 = arith.index_cast %c0_i32_143 : i32 to index
              %c4_i32_144 = arith.constant 4 : i32
              %270 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              %271 = arith.addi %269, %270 : index
              scf.parallel (%arg8) = (%269) to (%271) step (%c1_145) {
                %c0_i32_146 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_146 : i32 to index
                %c0_i32_147 = arith.constant 0 : i32
                %273 = arith.index_cast %c0_i32_147 : i32 to index
                %274 = memref.load %alloca_6[%273, %arg7, %arg8] : memref<1x4x4xf32>
                %c0_i32_148 = arith.constant 0 : i32
                %275 = arith.index_cast %c0_i32_148 : i32 to index
                %276 = memref.load %alloca_0[%275, %arg7] : memref<1x4xf32>
                %277 = arith.subf %274, %276 : f32
                %278 = math.exp %277 : f32
                memref.store %278, %alloca_6[%272, %arg7, %arg8] : memref<1x4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_50 = arith.constant 0 : i32
          %73 = arith.index_cast %c0_i32_50 : i32 to index
          %c0_i32_51 = arith.constant 0 : i32
          %74 = arith.index_cast %c0_i32_51 : i32 to index
          %c1_i32_52 = arith.constant 1 : i32
          %75 = arith.index_cast %c1_i32_52 : i32 to index
          %c1_53 = arith.constant 1 : index
          %76 = arith.muli %c1_53, %75 : index
          %77 = arith.addi %74, %76 : index
          %c2_54 = arith.constant 2 : index
          %78 = arith.muli %c2_54, %75 : index
          %79 = arith.addi %74, %78 : index
          %c3_55 = arith.constant 3 : index
          %80 = arith.muli %c3_55, %75 : index
          %81 = arith.addi %74, %80 : index
          %c0_i32_56 = arith.constant 0 : i32
          %82 = arith.index_cast %c0_i32_56 : i32 to index
          %c1_i32_57 = arith.constant 1 : i32
          %83 = arith.index_cast %c1_i32_57 : i32 to index
          %c1_58 = arith.constant 1 : index
          %84 = arith.muli %c1_58, %83 : index
          %85 = arith.addi %82, %84 : index
          %c2_59 = arith.constant 2 : index
          %86 = arith.muli %c2_59, %83 : index
          %87 = arith.addi %82, %86 : index
          %c3_60 = arith.constant 3 : index
          %88 = arith.muli %c3_60, %83 : index
          %89 = arith.addi %82, %88 : index
          %c0_i32_61 = arith.constant 0 : i32
          %90 = arith.index_cast %c0_i32_61 : i32 to index
          %c0_i32_62 = arith.constant 0 : i32
          %91 = arith.index_cast %c0_i32_62 : i32 to index
          %c1_i32_63 = arith.constant 1 : i32
          %92 = arith.index_cast %c1_i32_63 : i32 to index
          %c1_64 = arith.constant 1 : index
          %93 = arith.muli %c1_64, %92 : index
          %94 = arith.addi %91, %93 : index
          %c2_65 = arith.constant 2 : index
          %95 = arith.muli %c2_65, %92 : index
          %96 = arith.addi %91, %95 : index
          %c3_66 = arith.constant 3 : index
          %97 = arith.muli %c3_66, %92 : index
          %98 = arith.addi %91, %97 : index
          %cst_67 = arith.constant 0.000000e+00 : f32
          %99 = memref.load %alloca_6[%73, %74, %82] : memref<1x4x4xf32>
          %100 = arith.addf %cst_67, %99 : f32
          %101 = memref.load %alloca_6[%73, %74, %85] : memref<1x4x4xf32>
          %102 = arith.addf %100, %101 : f32
          %103 = memref.load %alloca_6[%73, %74, %87] : memref<1x4x4xf32>
          %104 = arith.addf %102, %103 : f32
          %105 = memref.load %alloca_6[%73, %74, %89] : memref<1x4x4xf32>
          %106 = arith.addf %104, %105 : f32
          memref.store %106, %alloca_5[%90, %91] : memref<1x4xf32>
          %cst_68 = arith.constant 0.000000e+00 : f32
          %107 = memref.load %alloca_6[%73, %77, %82] : memref<1x4x4xf32>
          %108 = arith.addf %cst_68, %107 : f32
          %109 = memref.load %alloca_6[%73, %77, %85] : memref<1x4x4xf32>
          %110 = arith.addf %108, %109 : f32
          %111 = memref.load %alloca_6[%73, %77, %87] : memref<1x4x4xf32>
          %112 = arith.addf %110, %111 : f32
          %113 = memref.load %alloca_6[%73, %77, %89] : memref<1x4x4xf32>
          %114 = arith.addf %112, %113 : f32
          memref.store %114, %alloca_5[%90, %94] : memref<1x4xf32>
          %cst_69 = arith.constant 0.000000e+00 : f32
          %115 = memref.load %alloca_6[%73, %79, %82] : memref<1x4x4xf32>
          %116 = arith.addf %cst_69, %115 : f32
          %117 = memref.load %alloca_6[%73, %79, %85] : memref<1x4x4xf32>
          %118 = arith.addf %116, %117 : f32
          %119 = memref.load %alloca_6[%73, %79, %87] : memref<1x4x4xf32>
          %120 = arith.addf %118, %119 : f32
          %121 = memref.load %alloca_6[%73, %79, %89] : memref<1x4x4xf32>
          %122 = arith.addf %120, %121 : f32
          memref.store %122, %alloca_5[%90, %96] : memref<1x4xf32>
          %cst_70 = arith.constant 0.000000e+00 : f32
          %123 = memref.load %alloca_6[%73, %81, %82] : memref<1x4x4xf32>
          %124 = arith.addf %cst_70, %123 : f32
          %125 = memref.load %alloca_6[%73, %81, %85] : memref<1x4x4xf32>
          %126 = arith.addf %124, %125 : f32
          %127 = memref.load %alloca_6[%73, %81, %87] : memref<1x4x4xf32>
          %128 = arith.addf %126, %127 : f32
          %129 = memref.load %alloca_6[%73, %81, %89] : memref<1x4x4xf32>
          %130 = arith.addf %128, %129 : f32
          memref.store %130, %alloca_5[%90, %98] : memref<1x4xf32>
          %c0_i32_71 = arith.constant 0 : i32
          %131 = arith.index_cast %c0_i32_71 : i32 to index
          %c1_i32_72 = arith.constant 1 : i32
          %132 = arith.index_cast %c1_i32_72 : i32 to index
          %c1_73 = arith.constant 1 : index
          %133 = arith.addi %131, %132 : index
          scf.parallel (%arg6) = (%131) to (%133) step (%c1_73) {
            %c0_i32_141 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_141 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %267 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_142) {
              %c0_i32_143 = arith.constant 0 : i32
              %269 = arith.index_cast %c0_i32_143 : i32 to index
              %c4_i32_144 = arith.constant 4 : i32
              %270 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              %271 = arith.addi %269, %270 : index
              scf.parallel (%arg8) = (%269) to (%271) step (%c1_145) {
                %c0_i32_146 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_146 : i32 to index
                %c0_i32_147 = arith.constant 0 : i32
                %273 = arith.index_cast %c0_i32_147 : i32 to index
                %274 = memref.load %alloca_6[%273, %arg7, %arg8] : memref<1x4x4xf32>
                %c0_i32_148 = arith.constant 0 : i32
                %275 = arith.index_cast %c0_i32_148 : i32 to index
                %276 = memref.load %alloca_5[%275, %arg7] : memref<1x4xf32>
                %277 = arith.divf %274, %276 : f32
                memref.store %277, %alloca_6[%272, %arg7, %arg8] : memref<1x4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %subview = memref.subview %alloca_6[0, 0, 0] [1, 4, 4] [1, 1, 1] : memref<1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
          %subview_74 = memref.subview %alloca_9[0, 0, 0, 0] [1, 1, 4, 4] [1, 1, 1, 1] : memref<2x1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
          memref.copy %subview, %subview_74 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32, strided<[4, 1]>>
          %c0_i32_75 = arith.constant 0 : i32
          %134 = arith.index_cast %c0_i32_75 : i32 to index
          %c1_i32_76 = arith.constant 1 : i32
          %135 = arith.index_cast %c1_i32_76 : i32 to index
          %c1_77 = arith.constant 1 : index
          %136 = arith.addi %134, %135 : index
          scf.parallel (%arg6) = (%134) to (%136) step (%c1_77) {
            %c0_i32_141 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_141 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %267 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_142) {
              %c0_i32_143 = arith.constant 0 : i32
              %269 = arith.index_cast %c0_i32_143 : i32 to index
              %c4_i32_144 = arith.constant 4 : i32
              %270 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              %271 = arith.addi %269, %270 : index
              scf.parallel (%arg8) = (%269) to (%271) step (%c1_145) {
                %c0_i32_146 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_146 : i32 to index
                %c0_i32_147 = arith.constant 0 : i32
                %273 = arith.index_cast %c0_i32_147 : i32 to index
                %274 = memref.load %alloca_6[%273, %arg7, %arg8] : memref<1x4x4xf32>
                %cst_148 = arith.constant 9.99999997E-7 : f32
                %275 = arith.addf %274, %cst_148 : f32
                memref.store %275, %alloca_6[%272, %arg7, %arg8] : memref<1x4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %subview_78 = memref.subview %alloca_6[0, 0, 0] [1, 4, 4] [1, 1, 1] : memref<1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
          %subview_79 = memref.subview %alloca_9[1, 0, 0, 0] [1, 1, 4, 4] [1, 1, 1, 1] : memref<2x1x4x4xf32> to memref<4x4xf32, strided<[4, 1], offset: 16>>
          memref.copy %subview_78, %subview_79 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32, strided<[4, 1], offset: 16>>
          %c0_i32_80 = arith.constant 0 : i32
          %137 = arith.index_cast %c0_i32_80 : i32 to index
          %c0_i32_81 = arith.constant 0 : i32
          %138 = arith.index_cast %c0_i32_81 : i32 to index
          %c1_i32_82 = arith.constant 1 : i32
          %139 = arith.index_cast %c1_i32_82 : i32 to index
          %c1_83 = arith.constant 1 : index
          %140 = arith.muli %c1_83, %139 : index
          %141 = arith.addi %138, %140 : index
          %c2_84 = arith.constant 2 : index
          %142 = arith.muli %c2_84, %139 : index
          %143 = arith.addi %138, %142 : index
          %c3_85 = arith.constant 3 : index
          %144 = arith.muli %c3_85, %139 : index
          %145 = arith.addi %138, %144 : index
          %c0_i32_86 = arith.constant 0 : i32
          %146 = arith.index_cast %c0_i32_86 : i32 to index
          %c1_i32_87 = arith.constant 1 : i32
          %147 = arith.index_cast %c1_i32_87 : i32 to index
          %c1_88 = arith.constant 1 : index
          %148 = arith.muli %c1_88, %147 : index
          %149 = arith.addi %146, %148 : index
          %c2_89 = arith.constant 2 : index
          %150 = arith.muli %c2_89, %147 : index
          %151 = arith.addi %146, %150 : index
          %c3_90 = arith.constant 3 : index
          %152 = arith.muli %c3_90, %147 : index
          %153 = arith.addi %146, %152 : index
          %c0_i32_91 = arith.constant 0 : i32
          %154 = arith.index_cast %c0_i32_91 : i32 to index
          %c0_i32_92 = arith.constant 0 : i32
          %155 = arith.index_cast %c0_i32_92 : i32 to index
          %c1_i32_93 = arith.constant 1 : i32
          %156 = arith.index_cast %c1_i32_93 : i32 to index
          %c1_94 = arith.constant 1 : index
          %157 = arith.muli %c1_94, %156 : index
          %158 = arith.addi %155, %157 : index
          %c2_95 = arith.constant 2 : index
          %159 = arith.muli %c2_95, %156 : index
          %160 = arith.addi %155, %159 : index
          %c3_96 = arith.constant 3 : index
          %161 = arith.muli %c3_96, %156 : index
          %162 = arith.addi %155, %161 : index
          %cst_97 = arith.constant 0.000000e+00 : f32
          %163 = memref.load %alloca_6[%137, %138, %146] : memref<1x4x4xf32>
          %164 = arith.addf %cst_97, %163 : f32
          %165 = memref.load %alloca_6[%137, %141, %146] : memref<1x4x4xf32>
          %166 = arith.addf %164, %165 : f32
          %167 = memref.load %alloca_6[%137, %143, %146] : memref<1x4x4xf32>
          %168 = arith.addf %166, %167 : f32
          %169 = memref.load %alloca_6[%137, %145, %146] : memref<1x4x4xf32>
          %170 = arith.addf %168, %169 : f32
          memref.store %170, %alloca_3[%154, %155] : memref<1x4xf32>
          %cst_98 = arith.constant 0.000000e+00 : f32
          %171 = memref.load %alloca_6[%137, %138, %149] : memref<1x4x4xf32>
          %172 = arith.addf %cst_98, %171 : f32
          %173 = memref.load %alloca_6[%137, %141, %149] : memref<1x4x4xf32>
          %174 = arith.addf %172, %173 : f32
          %175 = memref.load %alloca_6[%137, %143, %149] : memref<1x4x4xf32>
          %176 = arith.addf %174, %175 : f32
          %177 = memref.load %alloca_6[%137, %145, %149] : memref<1x4x4xf32>
          %178 = arith.addf %176, %177 : f32
          memref.store %178, %alloca_3[%154, %158] : memref<1x4xf32>
          %cst_99 = arith.constant 0.000000e+00 : f32
          %179 = memref.load %alloca_6[%137, %138, %151] : memref<1x4x4xf32>
          %180 = arith.addf %cst_99, %179 : f32
          %181 = memref.load %alloca_6[%137, %141, %151] : memref<1x4x4xf32>
          %182 = arith.addf %180, %181 : f32
          %183 = memref.load %alloca_6[%137, %143, %151] : memref<1x4x4xf32>
          %184 = arith.addf %182, %183 : f32
          %185 = memref.load %alloca_6[%137, %145, %151] : memref<1x4x4xf32>
          %186 = arith.addf %184, %185 : f32
          memref.store %186, %alloca_3[%154, %160] : memref<1x4xf32>
          %cst_100 = arith.constant 0.000000e+00 : f32
          %187 = memref.load %alloca_6[%137, %138, %153] : memref<1x4x4xf32>
          %188 = arith.addf %cst_100, %187 : f32
          %189 = memref.load %alloca_6[%137, %141, %153] : memref<1x4x4xf32>
          %190 = arith.addf %188, %189 : f32
          %191 = memref.load %alloca_6[%137, %143, %153] : memref<1x4x4xf32>
          %192 = arith.addf %190, %191 : f32
          %193 = memref.load %alloca_6[%137, %145, %153] : memref<1x4x4xf32>
          %194 = arith.addf %192, %193 : f32
          memref.store %194, %alloca_3[%154, %162] : memref<1x4xf32>
          %subview_101 = memref.subview %alloca_3[0, 0] [1, 4] [1, 1] : memref<1x4xf32> to memref<4xf32, strided<[1]>>
          %subview_102 = memref.subview %alloca_8[1, 0, 0] [1, 1, 4] [1, 1, 1] : memref<2x1x4xf32> to memref<4xf32, strided<[1], offset: 4>>
          memref.copy %subview_101, %subview_102 : memref<4xf32, strided<[1]>> to memref<4xf32, strided<[1], offset: 4>>
          %c0_i32_103 = arith.constant 0 : i32
          %195 = arith.index_cast %c0_i32_103 : i32 to index
          %c1_i32_104 = arith.constant 1 : i32
          %196 = arith.index_cast %c1_i32_104 : i32 to index
          %c1_105 = arith.constant 1 : index
          %197 = arith.addi %195, %196 : index
          scf.parallel (%arg6) = (%195) to (%197) step (%c1_105) {
            %c0_i32_141 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_141 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %267 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_142) {
              %c0_i32_143 = arith.constant 0 : i32
              %269 = arith.index_cast %c0_i32_143 : i32 to index
              %c4_i32_144 = arith.constant 4 : i32
              %270 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              %271 = arith.addi %269, %270 : index
              scf.parallel (%arg8) = (%269) to (%271) step (%c1_145) {
                %c0_i32_146 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_146 : i32 to index
                %c0_i32_147 = arith.constant 0 : i32
                %273 = arith.index_cast %c0_i32_147 : i32 to index
                %274 = memref.load %alloca_6[%273, %arg7, %arg8] : memref<1x4x4xf32>
                %c0_i32_148 = arith.constant 0 : i32
                %275 = arith.index_cast %c0_i32_148 : i32 to index
                %276 = memref.load %alloca_3[%275, %arg8] : memref<1x4xf32>
                %cst_149 = arith.constant 9.99999997E-7 : f32
                %277 = arith.addf %276, %cst_149 : f32
                %278 = arith.divf %274, %277 : f32
                memref.store %278, %alloca_6[%272, %arg7, %arg8] : memref<1x4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_106 = arith.constant 0 : i32
          %198 = arith.index_cast %c0_i32_106 : i32 to index
          %c1_i32_107 = arith.constant 1 : i32
          %199 = arith.index_cast %c1_i32_107 : i32 to index
          %c1_108 = arith.constant 1 : index
          %200 = arith.addi %198, %199 : index
          scf.for %arg6 = %198 to %200 step %c1_108 {
            %subview_141 = memref.subview %alloca_9[1, 0, 0, 0] [1, 1, 4, 4] [1, 1, 1, 1] : memref<2x1x4x4xf32> to memref<4x4xf32, strided<[4, 1], offset: 16>>
            %subview_142 = memref.subview %alloca[0, 0, 0] [1, 4, 4] [1, 1, 1] : memref<1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
            memref.copy %subview_141, %subview_142 : memref<4x4xf32, strided<[4, 1], offset: 16>> to memref<4x4xf32, strided<[4, 1]>>
            %subview_143 = memref.subview %alloca_8[1, 0, 0] [1, 1, 4] [1, 1, 1] : memref<2x1x4xf32> to memref<4xf32, strided<[1], offset: 4>>
            %subview_144 = memref.subview %alloca_3[0, 0] [1, 4] [1, 1] : memref<1x4xf32> to memref<4xf32, strided<[1]>>
            memref.copy %subview_143, %subview_144 : memref<4xf32, strided<[1], offset: 4>> to memref<4xf32, strided<[1]>>
            %c0_i32_145 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_145 : i32 to index
            %c1_i32_146 = arith.constant 1 : i32
            %267 = arith.index_cast %c1_i32_146 : i32 to index
            %c1_147 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_147) {
              %c0_i32_175 = arith.constant 0 : i32
              %333 = arith.index_cast %c0_i32_175 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %334 = arith.index_cast %c4_i32 : i32 to index
              %c1_176 = arith.constant 1 : index
              %335 = arith.addi %333, %334 : index
              scf.parallel (%arg8) = (%333) to (%335) step (%c1_176) {
                %c0_i32_177 = arith.constant 0 : i32
                %336 = arith.index_cast %c0_i32_177 : i32 to index
                %c4_i32_178 = arith.constant 4 : i32
                %337 = arith.index_cast %c4_i32_178 : i32 to index
                %c1_179 = arith.constant 1 : index
                %338 = arith.addi %336, %337 : index
                scf.parallel (%arg9) = (%336) to (%338) step (%c1_179) {
                  %c0_i32_180 = arith.constant 0 : i32
                  %339 = arith.index_cast %c0_i32_180 : i32 to index
                  %c0_i32_181 = arith.constant 0 : i32
                  %340 = arith.index_cast %c0_i32_181 : i32 to index
                  %341 = memref.load %alloca_7[%340, %arg8, %arg9] : memref<1x4x4xf32>
                  %c0_i32_182 = arith.constant 0 : i32
                  %342 = arith.index_cast %c0_i32_182 : i32 to index
                  %343 = memref.load %alloca[%342, %arg8, %arg9] : memref<1x4x4xf32>
                  %344 = arith.mulf %341, %343 : f32
                  memref.store %344, %alloca_1[%339, %arg8, %arg9] : memref<1x4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              scf.reduce 
            }
            %c0_i32_148 = arith.constant 0 : i32
            %269 = arith.index_cast %c0_i32_148 : i32 to index
            %c0_i32_149 = arith.constant 0 : i32
            %270 = arith.index_cast %c0_i32_149 : i32 to index
            %c1_i32_150 = arith.constant 1 : i32
            %271 = arith.index_cast %c1_i32_150 : i32 to index
            %c1_151 = arith.constant 1 : index
            %272 = arith.muli %c1_151, %271 : index
            %273 = arith.addi %270, %272 : index
            %c2_152 = arith.constant 2 : index
            %274 = arith.muli %c2_152, %271 : index
            %275 = arith.addi %270, %274 : index
            %c3_153 = arith.constant 3 : index
            %276 = arith.muli %c3_153, %271 : index
            %277 = arith.addi %270, %276 : index
            %c0_i32_154 = arith.constant 0 : i32
            %278 = arith.index_cast %c0_i32_154 : i32 to index
            %c1_i32_155 = arith.constant 1 : i32
            %279 = arith.index_cast %c1_i32_155 : i32 to index
            %c1_156 = arith.constant 1 : index
            %280 = arith.muli %c1_156, %279 : index
            %281 = arith.addi %278, %280 : index
            %c2_157 = arith.constant 2 : index
            %282 = arith.muli %c2_157, %279 : index
            %283 = arith.addi %278, %282 : index
            %c3_158 = arith.constant 3 : index
            %284 = arith.muli %c3_158, %279 : index
            %285 = arith.addi %278, %284 : index
            %c0_i32_159 = arith.constant 0 : i32
            %286 = arith.index_cast %c0_i32_159 : i32 to index
            %c0_i32_160 = arith.constant 0 : i32
            %287 = arith.index_cast %c0_i32_160 : i32 to index
            %c1_i32_161 = arith.constant 1 : i32
            %288 = arith.index_cast %c1_i32_161 : i32 to index
            %c1_162 = arith.constant 1 : index
            %289 = arith.muli %c1_162, %288 : index
            %290 = arith.addi %287, %289 : index
            %c2_163 = arith.constant 2 : index
            %291 = arith.muli %c2_163, %288 : index
            %292 = arith.addi %287, %291 : index
            %c3_164 = arith.constant 3 : index
            %293 = arith.muli %c3_164, %288 : index
            %294 = arith.addi %287, %293 : index
            %cst_165 = arith.constant 0.000000e+00 : f32
            %295 = memref.load %alloca_1[%269, %270, %278] : memref<1x4x4xf32>
            %296 = arith.addf %cst_165, %295 : f32
            %297 = memref.load %alloca_1[%269, %273, %278] : memref<1x4x4xf32>
            %298 = arith.addf %296, %297 : f32
            %299 = memref.load %alloca_1[%269, %275, %278] : memref<1x4x4xf32>
            %300 = arith.addf %298, %299 : f32
            %301 = memref.load %alloca_1[%269, %277, %278] : memref<1x4x4xf32>
            %302 = arith.addf %300, %301 : f32
            memref.store %302, %alloca_2[%286, %287] : memref<1x4xf32>
            %cst_166 = arith.constant 0.000000e+00 : f32
            %303 = memref.load %alloca_1[%269, %270, %281] : memref<1x4x4xf32>
            %304 = arith.addf %cst_166, %303 : f32
            %305 = memref.load %alloca_1[%269, %273, %281] : memref<1x4x4xf32>
            %306 = arith.addf %304, %305 : f32
            %307 = memref.load %alloca_1[%269, %275, %281] : memref<1x4x4xf32>
            %308 = arith.addf %306, %307 : f32
            %309 = memref.load %alloca_1[%269, %277, %281] : memref<1x4x4xf32>
            %310 = arith.addf %308, %309 : f32
            memref.store %310, %alloca_2[%286, %290] : memref<1x4xf32>
            %cst_167 = arith.constant 0.000000e+00 : f32
            %311 = memref.load %alloca_1[%269, %270, %283] : memref<1x4x4xf32>
            %312 = arith.addf %cst_167, %311 : f32
            %313 = memref.load %alloca_1[%269, %273, %283] : memref<1x4x4xf32>
            %314 = arith.addf %312, %313 : f32
            %315 = memref.load %alloca_1[%269, %275, %283] : memref<1x4x4xf32>
            %316 = arith.addf %314, %315 : f32
            %317 = memref.load %alloca_1[%269, %277, %283] : memref<1x4x4xf32>
            %318 = arith.addf %316, %317 : f32
            memref.store %318, %alloca_2[%286, %292] : memref<1x4xf32>
            %cst_168 = arith.constant 0.000000e+00 : f32
            %319 = memref.load %alloca_1[%269, %270, %285] : memref<1x4x4xf32>
            %320 = arith.addf %cst_168, %319 : f32
            %321 = memref.load %alloca_1[%269, %273, %285] : memref<1x4x4xf32>
            %322 = arith.addf %320, %321 : f32
            %323 = memref.load %alloca_1[%269, %275, %285] : memref<1x4x4xf32>
            %324 = arith.addf %322, %323 : f32
            %325 = memref.load %alloca_1[%269, %277, %285] : memref<1x4x4xf32>
            %326 = arith.addf %324, %325 : f32
            memref.store %326, %alloca_2[%286, %294] : memref<1x4xf32>
            %c0_i32_169 = arith.constant 0 : i32
            %327 = arith.index_cast %c0_i32_169 : i32 to index
            %c1_i32_170 = arith.constant 1 : i32
            %328 = arith.index_cast %c1_i32_170 : i32 to index
            %c1_171 = arith.constant 1 : index
            %329 = arith.addi %327, %328 : index
            scf.parallel (%arg7) = (%327) to (%329) step (%c1_171) {
              %c0_i32_175 = arith.constant 0 : i32
              %333 = arith.index_cast %c0_i32_175 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %334 = arith.index_cast %c4_i32 : i32 to index
              %c1_176 = arith.constant 1 : index
              %335 = arith.addi %333, %334 : index
              scf.parallel (%arg8) = (%333) to (%335) step (%c1_176) {
                %c0_i32_177 = arith.constant 0 : i32
                %336 = arith.index_cast %c0_i32_177 : i32 to index
                %c0_i32_178 = arith.constant 0 : i32
                %337 = arith.index_cast %c0_i32_178 : i32 to index
                %338 = memref.load %alloca_2[%337, %arg8] : memref<1x4xf32>
                %c0_i32_179 = arith.constant 0 : i32
                %339 = arith.index_cast %c0_i32_179 : i32 to index
                %340 = memref.load %alloca_3[%339, %arg8] : memref<1x4xf32>
                %cst_180 = arith.constant 9.99999997E-7 : f32
                %341 = arith.addf %340, %cst_180 : f32
                %342 = arith.divf %338, %341 : f32
                memref.store %342, %alloca_2[%336, %arg8] : memref<1x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            %c0_i32_172 = arith.constant 0 : i32
            %330 = arith.index_cast %c0_i32_172 : i32 to index
            %c1_i32_173 = arith.constant 1 : i32
            %331 = arith.index_cast %c1_i32_173 : i32 to index
            %c1_174 = arith.constant 1 : index
            %332 = arith.addi %330, %331 : index
            scf.parallel (%arg7) = (%330) to (%332) step (%c1_174) {
              %c0_i32_175 = arith.constant 0 : i32
              %333 = arith.index_cast %c0_i32_175 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %334 = arith.index_cast %c4_i32 : i32 to index
              %c1_176 = arith.constant 1 : index
              %335 = arith.addi %333, %334 : index
              scf.parallel (%arg8) = (%333) to (%335) step (%c1_176) {
                %c0_i32_177 = arith.constant 0 : i32
                %336 = arith.index_cast %c0_i32_177 : i32 to index
                %c4_i32_178 = arith.constant 4 : i32
                %337 = arith.index_cast %c4_i32_178 : i32 to index
                %c1_179 = arith.constant 1 : index
                %338 = arith.addi %336, %337 : index
                scf.parallel (%arg9) = (%336) to (%338) step (%c1_179) {
                  %c0_i32_180 = arith.constant 0 : i32
                  %339 = arith.index_cast %c0_i32_180 : i32 to index
                  %c0_i32_181 = arith.constant 0 : i32
                  %340 = arith.index_cast %c0_i32_181 : i32 to index
                  %341 = memref.load %alloca_7[%340, %arg8, %arg9] : memref<1x4x4xf32>
                  %c0_i32_182 = arith.constant 0 : i32
                  %342 = arith.index_cast %c0_i32_182 : i32 to index
                  %343 = memref.load %alloca_2[%342, %arg9] : memref<1x4xf32>
                  %344 = arith.subf %341, %343 : f32
                  %c0_i32_183 = arith.constant 0 : i32
                  %345 = arith.index_cast %c0_i32_183 : i32 to index
                  %346 = memref.load %alloca_3[%345, %arg9] : memref<1x4xf32>
                  %cst_184 = arith.constant 9.99999997E-7 : f32
                  %347 = arith.addf %346, %cst_184 : f32
                  %348 = arith.divf %344, %347 : f32
                  memref.store %348, %alloca_7[%339, %arg8, %arg9] : memref<1x4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              scf.reduce 
            }
          }
          %subview_109 = memref.subview %alloca_9[0, 0, 0, 0] [1, 1, 4, 4] [1, 1, 1, 1] : memref<2x1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
          %subview_110 = memref.subview %alloca[0, 0, 0] [1, 4, 4] [1, 1, 1] : memref<1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
          memref.copy %subview_109, %subview_110 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32, strided<[4, 1]>>
          %c0_i32_111 = arith.constant 0 : i32
          %201 = arith.index_cast %c0_i32_111 : i32 to index
          %c1_i32_112 = arith.constant 1 : i32
          %202 = arith.index_cast %c1_i32_112 : i32 to index
          %c1_113 = arith.constant 1 : index
          %203 = arith.addi %201, %202 : index
          scf.parallel (%arg6) = (%201) to (%203) step (%c1_113) {
            %c0_i32_141 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_141 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %267 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_142) {
              %c0_i32_143 = arith.constant 0 : i32
              %269 = arith.index_cast %c0_i32_143 : i32 to index
              %c4_i32_144 = arith.constant 4 : i32
              %270 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              %271 = arith.addi %269, %270 : index
              scf.parallel (%arg8) = (%269) to (%271) step (%c1_145) {
                %c0_i32_146 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_146 : i32 to index
                %c0_i32_147 = arith.constant 0 : i32
                %273 = arith.index_cast %c0_i32_147 : i32 to index
                %274 = memref.load %alloca_7[%273, %arg7, %arg8] : memref<1x4x4xf32>
                %c0_i32_148 = arith.constant 0 : i32
                %275 = arith.index_cast %c0_i32_148 : i32 to index
                %276 = memref.load %alloca[%275, %arg7, %arg8] : memref<1x4x4xf32>
                %277 = arith.mulf %274, %276 : f32
                memref.store %277, %alloca_1[%272, %arg7, %arg8] : memref<1x4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_114 = arith.constant 0 : i32
          %204 = arith.index_cast %c0_i32_114 : i32 to index
          %c0_i32_115 = arith.constant 0 : i32
          %205 = arith.index_cast %c0_i32_115 : i32 to index
          %c1_i32_116 = arith.constant 1 : i32
          %206 = arith.index_cast %c1_i32_116 : i32 to index
          %c1_117 = arith.constant 1 : index
          %207 = arith.muli %c1_117, %206 : index
          %208 = arith.addi %205, %207 : index
          %c2_118 = arith.constant 2 : index
          %209 = arith.muli %c2_118, %206 : index
          %210 = arith.addi %205, %209 : index
          %c3_119 = arith.constant 3 : index
          %211 = arith.muli %c3_119, %206 : index
          %212 = arith.addi %205, %211 : index
          %c0_i32_120 = arith.constant 0 : i32
          %213 = arith.index_cast %c0_i32_120 : i32 to index
          %c1_i32_121 = arith.constant 1 : i32
          %214 = arith.index_cast %c1_i32_121 : i32 to index
          %c1_122 = arith.constant 1 : index
          %215 = arith.muli %c1_122, %214 : index
          %216 = arith.addi %213, %215 : index
          %c2_123 = arith.constant 2 : index
          %217 = arith.muli %c2_123, %214 : index
          %218 = arith.addi %213, %217 : index
          %c3_124 = arith.constant 3 : index
          %219 = arith.muli %c3_124, %214 : index
          %220 = arith.addi %213, %219 : index
          %c0_i32_125 = arith.constant 0 : i32
          %221 = arith.index_cast %c0_i32_125 : i32 to index
          %c0_i32_126 = arith.constant 0 : i32
          %222 = arith.index_cast %c0_i32_126 : i32 to index
          %c1_i32_127 = arith.constant 1 : i32
          %223 = arith.index_cast %c1_i32_127 : i32 to index
          %c1_128 = arith.constant 1 : index
          %224 = arith.muli %c1_128, %223 : index
          %225 = arith.addi %222, %224 : index
          %c2_129 = arith.constant 2 : index
          %226 = arith.muli %c2_129, %223 : index
          %227 = arith.addi %222, %226 : index
          %c3_130 = arith.constant 3 : index
          %228 = arith.muli %c3_130, %223 : index
          %229 = arith.addi %222, %228 : index
          %cst_131 = arith.constant 0.000000e+00 : f32
          %230 = memref.load %alloca_1[%204, %205, %213] : memref<1x4x4xf32>
          %231 = arith.addf %cst_131, %230 : f32
          %232 = memref.load %alloca_1[%204, %205, %216] : memref<1x4x4xf32>
          %233 = arith.addf %231, %232 : f32
          %234 = memref.load %alloca_1[%204, %205, %218] : memref<1x4x4xf32>
          %235 = arith.addf %233, %234 : f32
          %236 = memref.load %alloca_1[%204, %205, %220] : memref<1x4x4xf32>
          %237 = arith.addf %235, %236 : f32
          memref.store %237, %alloca_5[%221, %222] : memref<1x4xf32>
          %cst_132 = arith.constant 0.000000e+00 : f32
          %238 = memref.load %alloca_1[%204, %208, %213] : memref<1x4x4xf32>
          %239 = arith.addf %cst_132, %238 : f32
          %240 = memref.load %alloca_1[%204, %208, %216] : memref<1x4x4xf32>
          %241 = arith.addf %239, %240 : f32
          %242 = memref.load %alloca_1[%204, %208, %218] : memref<1x4x4xf32>
          %243 = arith.addf %241, %242 : f32
          %244 = memref.load %alloca_1[%204, %208, %220] : memref<1x4x4xf32>
          %245 = arith.addf %243, %244 : f32
          memref.store %245, %alloca_5[%221, %225] : memref<1x4xf32>
          %cst_133 = arith.constant 0.000000e+00 : f32
          %246 = memref.load %alloca_1[%204, %210, %213] : memref<1x4x4xf32>
          %247 = arith.addf %cst_133, %246 : f32
          %248 = memref.load %alloca_1[%204, %210, %216] : memref<1x4x4xf32>
          %249 = arith.addf %247, %248 : f32
          %250 = memref.load %alloca_1[%204, %210, %218] : memref<1x4x4xf32>
          %251 = arith.addf %249, %250 : f32
          %252 = memref.load %alloca_1[%204, %210, %220] : memref<1x4x4xf32>
          %253 = arith.addf %251, %252 : f32
          memref.store %253, %alloca_5[%221, %227] : memref<1x4xf32>
          %cst_134 = arith.constant 0.000000e+00 : f32
          %254 = memref.load %alloca_1[%204, %212, %213] : memref<1x4x4xf32>
          %255 = arith.addf %cst_134, %254 : f32
          %256 = memref.load %alloca_1[%204, %212, %216] : memref<1x4x4xf32>
          %257 = arith.addf %255, %256 : f32
          %258 = memref.load %alloca_1[%204, %212, %218] : memref<1x4x4xf32>
          %259 = arith.addf %257, %258 : f32
          %260 = memref.load %alloca_1[%204, %212, %220] : memref<1x4x4xf32>
          %261 = arith.addf %259, %260 : f32
          memref.store %261, %alloca_5[%221, %229] : memref<1x4xf32>
          %c0_i32_135 = arith.constant 0 : i32
          %262 = arith.index_cast %c0_i32_135 : i32 to index
          %c1_i32_136 = arith.constant 1 : i32
          %263 = arith.index_cast %c1_i32_136 : i32 to index
          %c1_137 = arith.constant 1 : index
          %264 = arith.addi %262, %263 : index
          scf.parallel (%arg6) = (%262) to (%264) step (%c1_137) {
            %c0_i32_141 = arith.constant 0 : i32
            %266 = arith.index_cast %c0_i32_141 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %267 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            %268 = arith.addi %266, %267 : index
            scf.parallel (%arg7) = (%266) to (%268) step (%c1_142) {
              %c0_i32_143 = arith.constant 0 : i32
              %269 = arith.index_cast %c0_i32_143 : i32 to index
              %c4_i32_144 = arith.constant 4 : i32
              %270 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              %271 = arith.addi %269, %270 : index
              scf.parallel (%arg8) = (%269) to (%271) step (%c1_145) {
                %c0_i32_146 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_146 : i32 to index
                %c0_i32_147 = arith.constant 0 : i32
                %273 = arith.index_cast %c0_i32_147 : i32 to index
                %274 = memref.load %alloca_7[%273, %arg7, %arg8] : memref<1x4x4xf32>
                %c0_i32_148 = arith.constant 0 : i32
                %275 = arith.index_cast %c0_i32_148 : i32 to index
                %276 = memref.load %alloca_5[%275, %arg7] : memref<1x4xf32>
                %277 = arith.subf %274, %276 : f32
                %c0_i32_149 = arith.constant 0 : i32
                %278 = arith.index_cast %c0_i32_149 : i32 to index
                %279 = memref.load %alloca[%278, %arg7, %arg8] : memref<1x4x4xf32>
                %280 = arith.mulf %277, %279 : f32
                memref.store %280, %alloca_7[%272, %arg7, %arg8] : memref<1x4x4xf32>
                scf.reduce 
              }
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_138 = arith.constant 0 : index
          %c1_i32_139 = arith.constant 1 : i32
          %265 = arith.index_cast %c1_i32_139 : i32 to index
          %c1_140 = arith.constant 1 : index
          scf.for %arg6 = %c0_138 to %265 step %c1_140 {
            %c0_141 = arith.constant 0 : index
            %c4_i32 = arith.constant 4 : i32
            %266 = arith.index_cast %c4_i32 : i32 to index
            %c1_142 = arith.constant 1 : index
            scf.for %arg7 = %c0_141 to %266 step %c1_142 {
              %c0_143 = arith.constant 0 : index
              %c4_i32_144 = arith.constant 4 : i32
              %267 = arith.index_cast %c4_i32_144 : i32 to index
              %c1_145 = arith.constant 1 : index
              scf.for %arg8 = %c0_143 to %267 step %c1_145 {
                %c0_i32_146 = arith.constant 0 : i32
                %268 = arith.index_cast %c0_i32_146 : i32 to index
                %269 = arith.addi %arg6, %arg3 : index
                %true = arith.constant true
                %c0_147 = arith.constant 0 : index
                %270 = arith.cmpi sge, %269, %c0_147 : index
                %271 = arith.andi %true, %270 : i1
                %272 = arith.cmpi slt, %269, %dim : index
                %273 = arith.andi %271, %272 : i1
                %c4_i32_148 = arith.constant 4 : i32
                %274 = arith.index_cast %c4_i32_148 : i32 to index
                %c0_149 = arith.constant 0 : index
                %275 = arith.cmpi sge, %arg7, %c0_149 : index
                %276 = arith.andi %273, %275 : i1
                %277 = arith.cmpi slt, %arg7, %274 : index
                %278 = arith.andi %276, %277 : i1
                %c4_i32_150 = arith.constant 4 : i32
                %279 = arith.index_cast %c4_i32_150 : i32 to index
                %c0_151 = arith.constant 0 : index
                %280 = arith.cmpi sge, %arg8, %c0_151 : index
                %281 = arith.andi %278, %280 : i1
                %282 = arith.cmpi slt, %arg8, %279 : index
                %283 = arith.andi %281, %282 : i1
                scf.if %283 {
                  %true_152 = arith.constant true
                  %c1_i32_153 = arith.constant 1 : i32
                  %284 = arith.index_cast %c1_i32_153 : i32 to index
                  %c0_154 = arith.constant 0 : index
                  %285 = arith.cmpi sge, %268, %c0_154 : index
                  %286 = arith.andi %true_152, %285 : i1
                  %287 = arith.cmpi slt, %268, %284 : index
                  %288 = arith.andi %286, %287 : i1
                  %c4_i32_155 = arith.constant 4 : i32
                  %289 = arith.index_cast %c4_i32_155 : i32 to index
                  %c0_156 = arith.constant 0 : index
                  %290 = arith.cmpi sge, %arg7, %c0_156 : index
                  %291 = arith.andi %288, %290 : i1
                  %292 = arith.cmpi slt, %arg7, %289 : index
                  %293 = arith.andi %291, %292 : i1
                  %c4_i32_157 = arith.constant 4 : i32
                  %294 = arith.index_cast %c4_i32_157 : i32 to index
                  %c0_158 = arith.constant 0 : index
                  %295 = arith.cmpi sge, %arg8, %c0_158 : index
                  %296 = arith.andi %293, %295 : i1
                  %297 = arith.cmpi slt, %arg8, %294 : index
                  %298 = arith.andi %296, %297 : i1
                  %299 = scf.if %298 -> (f32) {
                    %300 = memref.load %alloca_7[%268, %arg7, %arg8] : memref<1x4x4xf32>
                    scf.yield %300 : f32
                  } else {
                    %cst_159 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_159 : f32
                  }
                  memref.store %299, %arg2[%269, %arg7, %arg8] : memref<?x4x4xf32>
                }
              }
            }
          }
        }
      }
    }
    return
  }
}
