module {
  func.func @tilelang_entry(%arg0: memref<1x?x24xf32>, %arg1: memref<1x?xf32>, %arg2: memref<3xf32>, %arg3: memref<24xf32>, %arg4: memref<?x4x8xbf16>, %arg5: memref<?x4xf32>, %arg6: memref<?x16xf32>, %arg7: memref<?x8xbf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<8xf32>
    %alloca_0 = memref.alloca() : memref<4x8xf32>
    %alloca_1 = memref.alloca() : memref<4xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %alloca_3 = memref.alloca() : memref<4xf32>
    %alloca_4 = memref.alloca() : memref<4x4xf32>
    %alloca_5 = memref.alloca() : memref<24xf32>
    %alloca_6 = memref.alloca() : memref<1xf32>
    %alloca_7 = memref.alloca() : memref<4x8xbf16>
    %alloca_8 = memref.alloca() : memref<4xf32>
    %alloca_9 = memref.alloca() : memref<24xf32>
    %c1 = arith.constant 1 : index
    %dim = memref.dim %arg0, %c1 : memref<1x?x24xf32>
    %c0 = arith.constant 0 : index
    %c1_10 = arith.constant 1 : index
    scf.for %arg8 = %c0 to %dim step %c1_10 {
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_9 : memref<24xf32>)
      %cst_11 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_11 : f32) outs(%alloca_8 : memref<4xf32>)
      %cst_12 = arith.constant 0.000000e+00 : bf16
      linalg.fill ins(%cst_12 : bf16) outs(%alloca_7 : memref<4x8xbf16>)
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_13 = arith.constant 0 : i32
      %c0_14 = arith.constant 0 : index
      %c96_i32 = arith.constant 96 : i32
      %0 = arith.index_cast %c96_i32 : i32 to index
      %c1_15 = arith.constant 1 : index
      scf.for %arg9 = %c0_14 to %0 step %c1_15 {
        %c0_21 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32 : i32 to index
        %c1_22 = arith.constant 1 : index
        scf.for %arg10 = %c0_21 to %2 step %c1_22 {
          %c0_23 = arith.constant 0 : index
          %c1_i32_24 = arith.constant 1 : i32
          %3 = arith.index_cast %c1_i32_24 : i32 to index
          %c1_25 = arith.constant 1 : index
          scf.for %arg11 = %c0_23 to %3 step %c1_25 {
            %cst_26 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_26 : f32) outs(%alloca_6 : memref<1xf32>)
            %cst_27 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_27 : f32) outs(%alloca_5 : memref<24xf32>)
            %cst_28 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_28 : f32) outs(%alloca_4 : memref<4x4xf32>)
            %cst_29 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_29 : f32) outs(%alloca_3 : memref<4xf32>)
            %cst_30 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_30 : f32) outs(%alloca_2 : memref<4xf32>)
            %cst_31 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_31 : f32) outs(%alloca_1 : memref<4xf32>)
            %4 = arith.index_cast %arg9 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %5 = arith.cmpi slt, %4, %c32_i32 : i32
            scf.if %5 {
              %c0_i32_33 = arith.constant 0 : i32
              %c0_34 = arith.constant 0 : index
              %c24_i32 = arith.constant 24 : i32
              %8 = arith.index_cast %c24_i32 : i32 to index
              %c1_35 = arith.constant 1 : index
              scf.for %arg12 = %c0_34 to %8 step %c1_35 {
                %21 = arith.sitofp %c0_i32_33 : i32 to f32
                memref.store %21, %alloca_5[%arg12] : memref<24xf32>
              }
              %c0_i32_36 = arith.constant 0 : i32
              %9 = arith.index_cast %c0_i32_36 : i32 to index
              %c1_i32_37 = arith.constant 1 : i32
              %10 = arith.index_cast %c1_i32_37 : i32 to index
              %c1_38 = arith.constant 1 : index
              %11 = arith.addi %9, %10 : index
              scf.parallel (%arg12) = (%9) to (%11) step (%c1_38) {
                %c0_i32_49 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_49 : i32 to index
                %cst_50 = arith.constant 0.000000e+00 : f32
                memref.store %cst_50, %alloca_6[%21] : memref<1xf32>
                scf.reduce 
              }
              %c0_i32_39 = arith.constant 0 : i32
              %12 = arith.index_cast %c0_i32_39 : i32 to index
              %c1_i32_40 = arith.constant 1 : i32
              %13 = arith.index_cast %c1_i32_40 : i32 to index
              %c1_41 = arith.constant 1 : index
              %14 = arith.addi %12, %13 : index
              scf.for %arg12 = %12 to %14 step %c1_41 {
                %c0_i32_49 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_49 : i32 to index
                %c0_i32_50 = arith.constant 0 : i32
                %22 = arith.index_cast %c0_i32_50 : i32 to index
                %23 = memref.load %alloca_6[%22] : memref<1xf32>
                %c0_i32_51 = arith.constant 0 : i32
                %24 = arith.index_cast %c0_i32_51 : i32 to index
                %25 = memref.load %arg1[%24, %arg8] : memref<1x?xf32>
                %26 = arith.addf %23, %25 : f32
                memref.store %26, %alloca_6[%21] : memref<1xf32>
              }
              %c0_i32_42 = arith.constant 0 : i32
              %15 = arith.index_cast %c0_i32_42 : i32 to index
              %c1_i32_43 = arith.constant 1 : i32
              %16 = arith.index_cast %c1_i32_43 : i32 to index
              %c1_44 = arith.constant 1 : index
              %17 = arith.addi %15, %16 : index
              scf.parallel (%arg12) = (%15) to (%17) step (%c1_44) {
                %c0_i32_49 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_49 : i32 to index
                %c0_i32_50 = arith.constant 0 : i32
                %22 = arith.index_cast %c0_i32_50 : i32 to index
                %23 = memref.load %alloca_6[%22] : memref<1xf32>
                %cst_51 = arith.constant 3.200000e+01 : f32
                %24 = arith.divf %23, %cst_51 : f32
                %cst_52 = arith.constant 9.99999974E-6 : f32
                %25 = arith.addf %24, %cst_52 : f32
                %26 = math.rsqrt %25 : f32
                memref.store %26, %alloca_6[%21] : memref<1xf32>
                scf.reduce 
              }
              %c0_i32_45 = arith.constant 0 : i32
              %18 = arith.index_cast %c0_i32_45 : i32 to index
              %c24_i32_46 = arith.constant 24 : i32
              %19 = arith.index_cast %c24_i32_46 : i32 to index
              %c1_47 = arith.constant 1 : index
              %20 = arith.addi %18, %19 : index
              scf.parallel (%arg12) = (%18) to (%20) step (%c1_47) {
                %cst_49 = arith.constant 0.000000e+00 : f32
                memref.store %cst_49, %alloca_5[%arg12] : memref<24xf32>
                %c0_i32_50 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_50 : i32 to index
                %c1_i32_51 = arith.constant 1 : i32
                %22 = arith.index_cast %c1_i32_51 : i32 to index
                %c1_52 = arith.constant 1 : index
                %23 = arith.addi %21, %22 : index
                scf.for %arg13 = %21 to %23 step %c1_52 {
                  %28 = memref.load %alloca_5[%arg12] : memref<24xf32>
                  %c0_i32_54 = arith.constant 0 : i32
                  %29 = arith.index_cast %c0_i32_54 : i32 to index
                  %30 = memref.load %arg0[%29, %arg8, %arg12] : memref<1x?x24xf32>
                  %31 = arith.addf %28, %30 : f32
                  memref.store %31, %alloca_5[%arg12] : memref<24xf32>
                }
                %24 = memref.load %alloca_5[%arg12] : memref<24xf32>
                %c0_i32_53 = arith.constant 0 : i32
                %25 = arith.index_cast %c0_i32_53 : i32 to index
                %26 = memref.load %alloca_6[%25] : memref<1xf32>
                %27 = arith.mulf %24, %26 : f32
                memref.store %27, %alloca_5[%arg12] : memref<24xf32>
                scf.reduce 
              }
              %subview = memref.subview %alloca_5[0] [24] [1] : memref<24xf32> to memref<24xf32, strided<[1]>>
              %subview_48 = memref.subview %alloca_9[0] [24] [1] : memref<24xf32> to memref<24xf32, strided<[1]>>
              memref.copy %subview, %subview_48 : memref<24xf32, strided<[1]>> to memref<24xf32, strided<[1]>>
            }
            %6 = arith.index_cast %arg9 : index to i32
            %c32_i32_32 = arith.constant 32 : i32
            %7 = arith.cmpi slt, %6, %c32_i32_32 : i32
            scf.if %7 {
              %c0_i32_33 = arith.constant 0 : i32
              %8 = arith.index_cast %c0_i32_33 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %9 = arith.index_cast %c4_i32 : i32 to index
              %c1_34 = arith.constant 1 : index
              %10 = arith.addi %8, %9 : index
              scf.parallel (%arg12) = (%8) to (%10) step (%c1_34) {
                %205 = arith.index_cast %arg12 : index to i32
                %c4_i32_104 = arith.constant 4 : i32
                %206 = arith.addi %205, %c4_i32_104 : i32
                %207 = arith.index_cast %206 : i32 to index
                %208 = memref.load %alloca_9[%207] : memref<24xf32>
                %c1_i32_105 = arith.constant 1 : i32
                %209 = arith.index_cast %c1_i32_105 : i32 to index
                %210 = memref.load %arg2[%209] : memref<3xf32>
                %211 = arith.mulf %208, %210 : f32
                %212 = arith.index_cast %arg12 : index to i32
                %c4_i32_106 = arith.constant 4 : i32
                %213 = arith.addi %212, %c4_i32_106 : i32
                %214 = arith.index_cast %213 : i32 to index
                %215 = memref.load %arg3[%214] : memref<24xf32>
                %216 = arith.addf %211, %215 : f32
                %cst_107 = arith.constant 0.000000e+00 : f32
                %cst_108 = arith.constant 1.000000e+00 : f32
                %217 = arith.subf %cst_107, %216 : f32
                %218 = math.exp %217 : f32
                %219 = arith.addf %cst_108, %218 : f32
                %220 = arith.divf %cst_108, %219 : f32
                %cst_109 = arith.constant 2.000000e+00 : f32
                %221 = arith.mulf %220, %cst_109 : f32
                memref.store %221, %arg5[%arg8, %arg12] : memref<?x4xf32>
                scf.reduce 
              }
              %c0_i32_35 = arith.constant 0 : i32
              %11 = arith.index_cast %c0_i32_35 : i32 to index
              %c4_i32_36 = arith.constant 4 : i32
              %12 = arith.index_cast %c4_i32_36 : i32 to index
              %c1_37 = arith.constant 1 : index
              %13 = arith.addi %11, %12 : index
              scf.parallel (%arg12) = (%11) to (%13) step (%c1_37) {
                %c0_i32_104 = arith.constant 0 : i32
                %205 = arith.index_cast %c0_i32_104 : i32 to index
                %c4_i32_105 = arith.constant 4 : i32
                %206 = arith.index_cast %c4_i32_105 : i32 to index
                %c1_106 = arith.constant 1 : index
                %207 = arith.addi %205, %206 : index
                scf.parallel (%arg13) = (%205) to (%207) step (%c1_106) {
                  %208 = arith.index_cast %arg12 : index to i32
                  %c4_i32_107 = arith.constant 4 : i32
                  %209 = arith.muli %208, %c4_i32_107 : i32
                  %210 = arith.index_cast %arg13 : index to i32
                  %211 = arith.addi %209, %210 : i32
                  %c8_i32 = arith.constant 8 : i32
                  %212 = arith.addi %211, %c8_i32 : i32
                  %213 = arith.index_cast %212 : i32 to index
                  %214 = memref.load %alloca_9[%213] : memref<24xf32>
                  %c2_i32 = arith.constant 2 : i32
                  %215 = arith.index_cast %c2_i32 : i32 to index
                  %216 = memref.load %arg2[%215] : memref<3xf32>
                  %217 = arith.mulf %214, %216 : f32
                  %218 = arith.index_cast %arg12 : index to i32
                  %c4_i32_108 = arith.constant 4 : i32
                  %219 = arith.muli %218, %c4_i32_108 : i32
                  %220 = arith.index_cast %arg13 : index to i32
                  %221 = arith.addi %219, %220 : i32
                  %c8_i32_109 = arith.constant 8 : i32
                  %222 = arith.addi %221, %c8_i32_109 : i32
                  %223 = arith.index_cast %222 : i32 to index
                  %224 = memref.load %arg3[%223] : memref<24xf32>
                  %225 = arith.addf %217, %224 : f32
                  memref.store %225, %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %c0_i32_38 = arith.constant 0 : i32
              %14 = arith.index_cast %c0_i32_38 : i32 to index
              %c1_i32_39 = arith.constant 1 : i32
              %15 = arith.index_cast %c1_i32_39 : i32 to index
              %c1_40 = arith.constant 1 : index
              %16 = arith.muli %c1_40, %15 : index
              %17 = arith.addi %14, %16 : index
              %c2 = arith.constant 2 : index
              %18 = arith.muli %c2, %15 : index
              %19 = arith.addi %14, %18 : index
              %c3 = arith.constant 3 : index
              %20 = arith.muli %c3, %15 : index
              %21 = arith.addi %14, %20 : index
              %c0_i32_41 = arith.constant 0 : i32
              %22 = arith.index_cast %c0_i32_41 : i32 to index
              %c1_i32_42 = arith.constant 1 : i32
              %23 = arith.index_cast %c1_i32_42 : i32 to index
              %c1_43 = arith.constant 1 : index
              %24 = arith.muli %c1_43, %23 : index
              %25 = arith.addi %22, %24 : index
              %c2_44 = arith.constant 2 : index
              %26 = arith.muli %c2_44, %23 : index
              %27 = arith.addi %22, %26 : index
              %c3_45 = arith.constant 3 : index
              %28 = arith.muli %c3_45, %23 : index
              %29 = arith.addi %22, %28 : index
              %c0_i32_46 = arith.constant 0 : i32
              %30 = arith.index_cast %c0_i32_46 : i32 to index
              %c1_i32_47 = arith.constant 1 : i32
              %31 = arith.index_cast %c1_i32_47 : i32 to index
              %c1_48 = arith.constant 1 : index
              %32 = arith.muli %c1_48, %31 : index
              %33 = arith.addi %30, %32 : index
              %c2_49 = arith.constant 2 : index
              %34 = arith.muli %c2_49, %31 : index
              %35 = arith.addi %30, %34 : index
              %c3_50 = arith.constant 3 : index
              %36 = arith.muli %c3_50, %31 : index
              %37 = arith.addi %30, %36 : index
              %38 = memref.load %alloca_4[%14, %22] : memref<4x4xf32>
              %39 = memref.load %alloca_4[%14, %25] : memref<4x4xf32>
              %40 = arith.cmpf ogt, %38, %39 : f32
              %41 = arith.select %40, %38, %39 : f32
              %42 = memref.load %alloca_4[%14, %27] : memref<4x4xf32>
              %43 = arith.cmpf ogt, %41, %42 : f32
              %44 = arith.select %43, %41, %42 : f32
              %45 = memref.load %alloca_4[%14, %29] : memref<4x4xf32>
              %46 = arith.cmpf ogt, %44, %45 : f32
              %47 = arith.select %46, %44, %45 : f32
              memref.store %47, %alloca_1[%30] : memref<4xf32>
              %48 = memref.load %alloca_4[%17, %22] : memref<4x4xf32>
              %49 = memref.load %alloca_4[%17, %25] : memref<4x4xf32>
              %50 = arith.cmpf ogt, %48, %49 : f32
              %51 = arith.select %50, %48, %49 : f32
              %52 = memref.load %alloca_4[%17, %27] : memref<4x4xf32>
              %53 = arith.cmpf ogt, %51, %52 : f32
              %54 = arith.select %53, %51, %52 : f32
              %55 = memref.load %alloca_4[%17, %29] : memref<4x4xf32>
              %56 = arith.cmpf ogt, %54, %55 : f32
              %57 = arith.select %56, %54, %55 : f32
              memref.store %57, %alloca_1[%33] : memref<4xf32>
              %58 = memref.load %alloca_4[%19, %22] : memref<4x4xf32>
              %59 = memref.load %alloca_4[%19, %25] : memref<4x4xf32>
              %60 = arith.cmpf ogt, %58, %59 : f32
              %61 = arith.select %60, %58, %59 : f32
              %62 = memref.load %alloca_4[%19, %27] : memref<4x4xf32>
              %63 = arith.cmpf ogt, %61, %62 : f32
              %64 = arith.select %63, %61, %62 : f32
              %65 = memref.load %alloca_4[%19, %29] : memref<4x4xf32>
              %66 = arith.cmpf ogt, %64, %65 : f32
              %67 = arith.select %66, %64, %65 : f32
              memref.store %67, %alloca_1[%35] : memref<4xf32>
              %68 = memref.load %alloca_4[%21, %22] : memref<4x4xf32>
              %69 = memref.load %alloca_4[%21, %25] : memref<4x4xf32>
              %70 = arith.cmpf ogt, %68, %69 : f32
              %71 = arith.select %70, %68, %69 : f32
              %72 = memref.load %alloca_4[%21, %27] : memref<4x4xf32>
              %73 = arith.cmpf ogt, %71, %72 : f32
              %74 = arith.select %73, %71, %72 : f32
              %75 = memref.load %alloca_4[%21, %29] : memref<4x4xf32>
              %76 = arith.cmpf ogt, %74, %75 : f32
              %77 = arith.select %76, %74, %75 : f32
              memref.store %77, %alloca_1[%37] : memref<4xf32>
              %c0_i32_51 = arith.constant 0 : i32
              %78 = arith.index_cast %c0_i32_51 : i32 to index
              %c4_i32_52 = arith.constant 4 : i32
              %79 = arith.index_cast %c4_i32_52 : i32 to index
              %c1_53 = arith.constant 1 : index
              %80 = arith.addi %78, %79 : index
              scf.parallel (%arg12) = (%78) to (%80) step (%c1_53) {
                %c0_i32_104 = arith.constant 0 : i32
                %205 = arith.index_cast %c0_i32_104 : i32 to index
                %c4_i32_105 = arith.constant 4 : i32
                %206 = arith.index_cast %c4_i32_105 : i32 to index
                %c1_106 = arith.constant 1 : index
                %207 = arith.addi %205, %206 : index
                scf.parallel (%arg13) = (%205) to (%207) step (%c1_106) {
                  %208 = memref.load %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  %209 = memref.load %alloca_1[%arg12] : memref<4xf32>
                  %210 = arith.subf %208, %209 : f32
                  %211 = math.exp %210 : f32
                  memref.store %211, %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %c0_i32_54 = arith.constant 0 : i32
              %81 = arith.index_cast %c0_i32_54 : i32 to index
              %c1_i32_55 = arith.constant 1 : i32
              %82 = arith.index_cast %c1_i32_55 : i32 to index
              %c1_56 = arith.constant 1 : index
              %83 = arith.muli %c1_56, %82 : index
              %84 = arith.addi %81, %83 : index
              %c2_57 = arith.constant 2 : index
              %85 = arith.muli %c2_57, %82 : index
              %86 = arith.addi %81, %85 : index
              %c3_58 = arith.constant 3 : index
              %87 = arith.muli %c3_58, %82 : index
              %88 = arith.addi %81, %87 : index
              %c0_i32_59 = arith.constant 0 : i32
              %89 = arith.index_cast %c0_i32_59 : i32 to index
              %c1_i32_60 = arith.constant 1 : i32
              %90 = arith.index_cast %c1_i32_60 : i32 to index
              %c1_61 = arith.constant 1 : index
              %91 = arith.muli %c1_61, %90 : index
              %92 = arith.addi %89, %91 : index
              %c2_62 = arith.constant 2 : index
              %93 = arith.muli %c2_62, %90 : index
              %94 = arith.addi %89, %93 : index
              %c3_63 = arith.constant 3 : index
              %95 = arith.muli %c3_63, %90 : index
              %96 = arith.addi %89, %95 : index
              %c0_i32_64 = arith.constant 0 : i32
              %97 = arith.index_cast %c0_i32_64 : i32 to index
              %c1_i32_65 = arith.constant 1 : i32
              %98 = arith.index_cast %c1_i32_65 : i32 to index
              %c1_66 = arith.constant 1 : index
              %99 = arith.muli %c1_66, %98 : index
              %100 = arith.addi %97, %99 : index
              %c2_67 = arith.constant 2 : index
              %101 = arith.muli %c2_67, %98 : index
              %102 = arith.addi %97, %101 : index
              %c3_68 = arith.constant 3 : index
              %103 = arith.muli %c3_68, %98 : index
              %104 = arith.addi %97, %103 : index
              %cst_69 = arith.constant 0.000000e+00 : f32
              %105 = memref.load %alloca_4[%81, %89] : memref<4x4xf32>
              %106 = arith.addf %cst_69, %105 : f32
              %107 = memref.load %alloca_4[%81, %92] : memref<4x4xf32>
              %108 = arith.addf %106, %107 : f32
              %109 = memref.load %alloca_4[%81, %94] : memref<4x4xf32>
              %110 = arith.addf %108, %109 : f32
              %111 = memref.load %alloca_4[%81, %96] : memref<4x4xf32>
              %112 = arith.addf %110, %111 : f32
              memref.store %112, %alloca_3[%97] : memref<4xf32>
              %cst_70 = arith.constant 0.000000e+00 : f32
              %113 = memref.load %alloca_4[%84, %89] : memref<4x4xf32>
              %114 = arith.addf %cst_70, %113 : f32
              %115 = memref.load %alloca_4[%84, %92] : memref<4x4xf32>
              %116 = arith.addf %114, %115 : f32
              %117 = memref.load %alloca_4[%84, %94] : memref<4x4xf32>
              %118 = arith.addf %116, %117 : f32
              %119 = memref.load %alloca_4[%84, %96] : memref<4x4xf32>
              %120 = arith.addf %118, %119 : f32
              memref.store %120, %alloca_3[%100] : memref<4xf32>
              %cst_71 = arith.constant 0.000000e+00 : f32
              %121 = memref.load %alloca_4[%86, %89] : memref<4x4xf32>
              %122 = arith.addf %cst_71, %121 : f32
              %123 = memref.load %alloca_4[%86, %92] : memref<4x4xf32>
              %124 = arith.addf %122, %123 : f32
              %125 = memref.load %alloca_4[%86, %94] : memref<4x4xf32>
              %126 = arith.addf %124, %125 : f32
              %127 = memref.load %alloca_4[%86, %96] : memref<4x4xf32>
              %128 = arith.addf %126, %127 : f32
              memref.store %128, %alloca_3[%102] : memref<4xf32>
              %cst_72 = arith.constant 0.000000e+00 : f32
              %129 = memref.load %alloca_4[%88, %89] : memref<4x4xf32>
              %130 = arith.addf %cst_72, %129 : f32
              %131 = memref.load %alloca_4[%88, %92] : memref<4x4xf32>
              %132 = arith.addf %130, %131 : f32
              %133 = memref.load %alloca_4[%88, %94] : memref<4x4xf32>
              %134 = arith.addf %132, %133 : f32
              %135 = memref.load %alloca_4[%88, %96] : memref<4x4xf32>
              %136 = arith.addf %134, %135 : f32
              memref.store %136, %alloca_3[%104] : memref<4xf32>
              %c0_i32_73 = arith.constant 0 : i32
              %137 = arith.index_cast %c0_i32_73 : i32 to index
              %c4_i32_74 = arith.constant 4 : i32
              %138 = arith.index_cast %c4_i32_74 : i32 to index
              %c1_75 = arith.constant 1 : index
              %139 = arith.addi %137, %138 : index
              scf.parallel (%arg12) = (%137) to (%139) step (%c1_75) {
                %c0_i32_104 = arith.constant 0 : i32
                %205 = arith.index_cast %c0_i32_104 : i32 to index
                %c4_i32_105 = arith.constant 4 : i32
                %206 = arith.index_cast %c4_i32_105 : i32 to index
                %c1_106 = arith.constant 1 : index
                %207 = arith.addi %205, %206 : index
                scf.parallel (%arg13) = (%205) to (%207) step (%c1_106) {
                  %208 = memref.load %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  %209 = memref.load %alloca_3[%arg12] : memref<4xf32>
                  %210 = arith.divf %208, %209 : f32
                  %cst_107 = arith.constant 9.99999997E-7 : f32
                  %211 = arith.addf %210, %cst_107 : f32
                  memref.store %211, %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %c0_i32_76 = arith.constant 0 : i32
              %140 = arith.index_cast %c0_i32_76 : i32 to index
              %c1_i32_77 = arith.constant 1 : i32
              %141 = arith.index_cast %c1_i32_77 : i32 to index
              %c1_78 = arith.constant 1 : index
              %142 = arith.muli %c1_78, %141 : index
              %143 = arith.addi %140, %142 : index
              %c2_79 = arith.constant 2 : index
              %144 = arith.muli %c2_79, %141 : index
              %145 = arith.addi %140, %144 : index
              %c3_80 = arith.constant 3 : index
              %146 = arith.muli %c3_80, %141 : index
              %147 = arith.addi %140, %146 : index
              %c0_i32_81 = arith.constant 0 : i32
              %148 = arith.index_cast %c0_i32_81 : i32 to index
              %c1_i32_82 = arith.constant 1 : i32
              %149 = arith.index_cast %c1_i32_82 : i32 to index
              %c1_83 = arith.constant 1 : index
              %150 = arith.muli %c1_83, %149 : index
              %151 = arith.addi %148, %150 : index
              %c2_84 = arith.constant 2 : index
              %152 = arith.muli %c2_84, %149 : index
              %153 = arith.addi %148, %152 : index
              %c3_85 = arith.constant 3 : index
              %154 = arith.muli %c3_85, %149 : index
              %155 = arith.addi %148, %154 : index
              %c0_i32_86 = arith.constant 0 : i32
              %156 = arith.index_cast %c0_i32_86 : i32 to index
              %c1_i32_87 = arith.constant 1 : i32
              %157 = arith.index_cast %c1_i32_87 : i32 to index
              %c1_88 = arith.constant 1 : index
              %158 = arith.muli %c1_88, %157 : index
              %159 = arith.addi %156, %158 : index
              %c2_89 = arith.constant 2 : index
              %160 = arith.muli %c2_89, %157 : index
              %161 = arith.addi %156, %160 : index
              %c3_90 = arith.constant 3 : index
              %162 = arith.muli %c3_90, %157 : index
              %163 = arith.addi %156, %162 : index
              %cst_91 = arith.constant 0.000000e+00 : f32
              %164 = memref.load %alloca_4[%140, %148] : memref<4x4xf32>
              %165 = arith.addf %cst_91, %164 : f32
              %166 = memref.load %alloca_4[%143, %148] : memref<4x4xf32>
              %167 = arith.addf %165, %166 : f32
              %168 = memref.load %alloca_4[%145, %148] : memref<4x4xf32>
              %169 = arith.addf %167, %168 : f32
              %170 = memref.load %alloca_4[%147, %148] : memref<4x4xf32>
              %171 = arith.addf %169, %170 : f32
              memref.store %171, %alloca_2[%156] : memref<4xf32>
              %cst_92 = arith.constant 0.000000e+00 : f32
              %172 = memref.load %alloca_4[%140, %151] : memref<4x4xf32>
              %173 = arith.addf %cst_92, %172 : f32
              %174 = memref.load %alloca_4[%143, %151] : memref<4x4xf32>
              %175 = arith.addf %173, %174 : f32
              %176 = memref.load %alloca_4[%145, %151] : memref<4x4xf32>
              %177 = arith.addf %175, %176 : f32
              %178 = memref.load %alloca_4[%147, %151] : memref<4x4xf32>
              %179 = arith.addf %177, %178 : f32
              memref.store %179, %alloca_2[%159] : memref<4xf32>
              %cst_93 = arith.constant 0.000000e+00 : f32
              %180 = memref.load %alloca_4[%140, %153] : memref<4x4xf32>
              %181 = arith.addf %cst_93, %180 : f32
              %182 = memref.load %alloca_4[%143, %153] : memref<4x4xf32>
              %183 = arith.addf %181, %182 : f32
              %184 = memref.load %alloca_4[%145, %153] : memref<4x4xf32>
              %185 = arith.addf %183, %184 : f32
              %186 = memref.load %alloca_4[%147, %153] : memref<4x4xf32>
              %187 = arith.addf %185, %186 : f32
              memref.store %187, %alloca_2[%161] : memref<4xf32>
              %cst_94 = arith.constant 0.000000e+00 : f32
              %188 = memref.load %alloca_4[%140, %155] : memref<4x4xf32>
              %189 = arith.addf %cst_94, %188 : f32
              %190 = memref.load %alloca_4[%143, %155] : memref<4x4xf32>
              %191 = arith.addf %189, %190 : f32
              %192 = memref.load %alloca_4[%145, %155] : memref<4x4xf32>
              %193 = arith.addf %191, %192 : f32
              %194 = memref.load %alloca_4[%147, %155] : memref<4x4xf32>
              %195 = arith.addf %193, %194 : f32
              memref.store %195, %alloca_2[%163] : memref<4xf32>
              %c0_i32_95 = arith.constant 0 : i32
              %196 = arith.index_cast %c0_i32_95 : i32 to index
              %c4_i32_96 = arith.constant 4 : i32
              %197 = arith.index_cast %c4_i32_96 : i32 to index
              %c1_97 = arith.constant 1 : index
              %198 = arith.addi %196, %197 : index
              scf.parallel (%arg12) = (%196) to (%198) step (%c1_97) {
                %c0_i32_104 = arith.constant 0 : i32
                %205 = arith.index_cast %c0_i32_104 : i32 to index
                %c4_i32_105 = arith.constant 4 : i32
                %206 = arith.index_cast %c4_i32_105 : i32 to index
                %c1_106 = arith.constant 1 : index
                %207 = arith.addi %205, %206 : index
                scf.parallel (%arg13) = (%205) to (%207) step (%c1_106) {
                  %208 = memref.load %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  %209 = memref.load %alloca_2[%arg13] : memref<4xf32>
                  %cst_107 = arith.constant 9.99999997E-7 : f32
                  %210 = arith.addf %209, %cst_107 : f32
                  %211 = arith.divf %208, %210 : f32
                  memref.store %211, %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %c0_i32_98 = arith.constant 0 : i32
              %199 = arith.index_cast %c0_i32_98 : i32 to index
              %c1_i32_99 = arith.constant 1 : i32
              %200 = arith.index_cast %c1_i32_99 : i32 to index
              %c1_100 = arith.constant 1 : index
              %201 = arith.addi %199, %200 : index
              scf.for %arg12 = %199 to %201 step %c1_100 {
                %c0_i32_104 = arith.constant 0 : i32
                %205 = arith.index_cast %c0_i32_104 : i32 to index
                %c1_i32_105 = arith.constant 1 : i32
                %206 = arith.index_cast %c1_i32_105 : i32 to index
                %c1_106 = arith.constant 1 : index
                %207 = arith.muli %c1_106, %206 : index
                %208 = arith.addi %205, %207 : index
                %c2_107 = arith.constant 2 : index
                %209 = arith.muli %c2_107, %206 : index
                %210 = arith.addi %205, %209 : index
                %c3_108 = arith.constant 3 : index
                %211 = arith.muli %c3_108, %206 : index
                %212 = arith.addi %205, %211 : index
                %c0_i32_109 = arith.constant 0 : i32
                %213 = arith.index_cast %c0_i32_109 : i32 to index
                %c1_i32_110 = arith.constant 1 : i32
                %214 = arith.index_cast %c1_i32_110 : i32 to index
                %c1_111 = arith.constant 1 : index
                %215 = arith.muli %c1_111, %214 : index
                %216 = arith.addi %213, %215 : index
                %c2_112 = arith.constant 2 : index
                %217 = arith.muli %c2_112, %214 : index
                %218 = arith.addi %213, %217 : index
                %c3_113 = arith.constant 3 : index
                %219 = arith.muli %c3_113, %214 : index
                %220 = arith.addi %213, %219 : index
                %c0_i32_114 = arith.constant 0 : i32
                %221 = arith.index_cast %c0_i32_114 : i32 to index
                %c1_i32_115 = arith.constant 1 : i32
                %222 = arith.index_cast %c1_i32_115 : i32 to index
                %c1_116 = arith.constant 1 : index
                %223 = arith.muli %c1_116, %222 : index
                %224 = arith.addi %221, %223 : index
                %c2_117 = arith.constant 2 : index
                %225 = arith.muli %c2_117, %222 : index
                %226 = arith.addi %221, %225 : index
                %c3_118 = arith.constant 3 : index
                %227 = arith.muli %c3_118, %222 : index
                %228 = arith.addi %221, %227 : index
                %cst_119 = arith.constant 0.000000e+00 : f32
                %229 = memref.load %alloca_4[%205, %213] : memref<4x4xf32>
                %230 = arith.addf %cst_119, %229 : f32
                %231 = memref.load %alloca_4[%205, %216] : memref<4x4xf32>
                %232 = arith.addf %230, %231 : f32
                %233 = memref.load %alloca_4[%205, %218] : memref<4x4xf32>
                %234 = arith.addf %232, %233 : f32
                %235 = memref.load %alloca_4[%205, %220] : memref<4x4xf32>
                %236 = arith.addf %234, %235 : f32
                memref.store %236, %alloca_3[%221] : memref<4xf32>
                %cst_120 = arith.constant 0.000000e+00 : f32
                %237 = memref.load %alloca_4[%208, %213] : memref<4x4xf32>
                %238 = arith.addf %cst_120, %237 : f32
                %239 = memref.load %alloca_4[%208, %216] : memref<4x4xf32>
                %240 = arith.addf %238, %239 : f32
                %241 = memref.load %alloca_4[%208, %218] : memref<4x4xf32>
                %242 = arith.addf %240, %241 : f32
                %243 = memref.load %alloca_4[%208, %220] : memref<4x4xf32>
                %244 = arith.addf %242, %243 : f32
                memref.store %244, %alloca_3[%224] : memref<4xf32>
                %cst_121 = arith.constant 0.000000e+00 : f32
                %245 = memref.load %alloca_4[%210, %213] : memref<4x4xf32>
                %246 = arith.addf %cst_121, %245 : f32
                %247 = memref.load %alloca_4[%210, %216] : memref<4x4xf32>
                %248 = arith.addf %246, %247 : f32
                %249 = memref.load %alloca_4[%210, %218] : memref<4x4xf32>
                %250 = arith.addf %248, %249 : f32
                %251 = memref.load %alloca_4[%210, %220] : memref<4x4xf32>
                %252 = arith.addf %250, %251 : f32
                memref.store %252, %alloca_3[%226] : memref<4xf32>
                %cst_122 = arith.constant 0.000000e+00 : f32
                %253 = memref.load %alloca_4[%212, %213] : memref<4x4xf32>
                %254 = arith.addf %cst_122, %253 : f32
                %255 = memref.load %alloca_4[%212, %216] : memref<4x4xf32>
                %256 = arith.addf %254, %255 : f32
                %257 = memref.load %alloca_4[%212, %218] : memref<4x4xf32>
                %258 = arith.addf %256, %257 : f32
                %259 = memref.load %alloca_4[%212, %220] : memref<4x4xf32>
                %260 = arith.addf %258, %259 : f32
                memref.store %260, %alloca_3[%228] : memref<4xf32>
                %c0_i32_123 = arith.constant 0 : i32
                %261 = arith.index_cast %c0_i32_123 : i32 to index
                %c4_i32_124 = arith.constant 4 : i32
                %262 = arith.index_cast %c4_i32_124 : i32 to index
                %c1_125 = arith.constant 1 : index
                %263 = arith.addi %261, %262 : index
                scf.parallel (%arg13) = (%261) to (%263) step (%c1_125) {
                  %c0_i32_148 = arith.constant 0 : i32
                  %323 = arith.index_cast %c0_i32_148 : i32 to index
                  %c4_i32_149 = arith.constant 4 : i32
                  %324 = arith.index_cast %c4_i32_149 : i32 to index
                  %c1_150 = arith.constant 1 : index
                  %325 = arith.addi %323, %324 : index
                  scf.parallel (%arg14) = (%323) to (%325) step (%c1_150) {
                    %326 = memref.load %alloca_4[%arg13, %arg14] : memref<4x4xf32>
                    %327 = memref.load %alloca_3[%arg13] : memref<4xf32>
                    %cst_151 = arith.constant 9.99999997E-7 : f32
                    %328 = arith.addf %327, %cst_151 : f32
                    %329 = arith.divf %326, %328 : f32
                    memref.store %329, %alloca_4[%arg13, %arg14] : memref<4x4xf32>
                    scf.reduce 
                  }
                  scf.reduce 
                }
                %c0_i32_126 = arith.constant 0 : i32
                %264 = arith.index_cast %c0_i32_126 : i32 to index
                %c1_i32_127 = arith.constant 1 : i32
                %265 = arith.index_cast %c1_i32_127 : i32 to index
                %c1_128 = arith.constant 1 : index
                %266 = arith.muli %c1_128, %265 : index
                %267 = arith.addi %264, %266 : index
                %c2_129 = arith.constant 2 : index
                %268 = arith.muli %c2_129, %265 : index
                %269 = arith.addi %264, %268 : index
                %c3_130 = arith.constant 3 : index
                %270 = arith.muli %c3_130, %265 : index
                %271 = arith.addi %264, %270 : index
                %c0_i32_131 = arith.constant 0 : i32
                %272 = arith.index_cast %c0_i32_131 : i32 to index
                %c1_i32_132 = arith.constant 1 : i32
                %273 = arith.index_cast %c1_i32_132 : i32 to index
                %c1_133 = arith.constant 1 : index
                %274 = arith.muli %c1_133, %273 : index
                %275 = arith.addi %272, %274 : index
                %c2_134 = arith.constant 2 : index
                %276 = arith.muli %c2_134, %273 : index
                %277 = arith.addi %272, %276 : index
                %c3_135 = arith.constant 3 : index
                %278 = arith.muli %c3_135, %273 : index
                %279 = arith.addi %272, %278 : index
                %c0_i32_136 = arith.constant 0 : i32
                %280 = arith.index_cast %c0_i32_136 : i32 to index
                %c1_i32_137 = arith.constant 1 : i32
                %281 = arith.index_cast %c1_i32_137 : i32 to index
                %c1_138 = arith.constant 1 : index
                %282 = arith.muli %c1_138, %281 : index
                %283 = arith.addi %280, %282 : index
                %c2_139 = arith.constant 2 : index
                %284 = arith.muli %c2_139, %281 : index
                %285 = arith.addi %280, %284 : index
                %c3_140 = arith.constant 3 : index
                %286 = arith.muli %c3_140, %281 : index
                %287 = arith.addi %280, %286 : index
                %cst_141 = arith.constant 0.000000e+00 : f32
                %288 = memref.load %alloca_4[%264, %272] : memref<4x4xf32>
                %289 = arith.addf %cst_141, %288 : f32
                %290 = memref.load %alloca_4[%267, %272] : memref<4x4xf32>
                %291 = arith.addf %289, %290 : f32
                %292 = memref.load %alloca_4[%269, %272] : memref<4x4xf32>
                %293 = arith.addf %291, %292 : f32
                %294 = memref.load %alloca_4[%271, %272] : memref<4x4xf32>
                %295 = arith.addf %293, %294 : f32
                memref.store %295, %alloca_2[%280] : memref<4xf32>
                %cst_142 = arith.constant 0.000000e+00 : f32
                %296 = memref.load %alloca_4[%264, %275] : memref<4x4xf32>
                %297 = arith.addf %cst_142, %296 : f32
                %298 = memref.load %alloca_4[%267, %275] : memref<4x4xf32>
                %299 = arith.addf %297, %298 : f32
                %300 = memref.load %alloca_4[%269, %275] : memref<4x4xf32>
                %301 = arith.addf %299, %300 : f32
                %302 = memref.load %alloca_4[%271, %275] : memref<4x4xf32>
                %303 = arith.addf %301, %302 : f32
                memref.store %303, %alloca_2[%283] : memref<4xf32>
                %cst_143 = arith.constant 0.000000e+00 : f32
                %304 = memref.load %alloca_4[%264, %277] : memref<4x4xf32>
                %305 = arith.addf %cst_143, %304 : f32
                %306 = memref.load %alloca_4[%267, %277] : memref<4x4xf32>
                %307 = arith.addf %305, %306 : f32
                %308 = memref.load %alloca_4[%269, %277] : memref<4x4xf32>
                %309 = arith.addf %307, %308 : f32
                %310 = memref.load %alloca_4[%271, %277] : memref<4x4xf32>
                %311 = arith.addf %309, %310 : f32
                memref.store %311, %alloca_2[%285] : memref<4xf32>
                %cst_144 = arith.constant 0.000000e+00 : f32
                %312 = memref.load %alloca_4[%264, %279] : memref<4x4xf32>
                %313 = arith.addf %cst_144, %312 : f32
                %314 = memref.load %alloca_4[%267, %279] : memref<4x4xf32>
                %315 = arith.addf %313, %314 : f32
                %316 = memref.load %alloca_4[%269, %279] : memref<4x4xf32>
                %317 = arith.addf %315, %316 : f32
                %318 = memref.load %alloca_4[%271, %279] : memref<4x4xf32>
                %319 = arith.addf %317, %318 : f32
                memref.store %319, %alloca_2[%287] : memref<4xf32>
                %c0_i32_145 = arith.constant 0 : i32
                %320 = arith.index_cast %c0_i32_145 : i32 to index
                %c4_i32_146 = arith.constant 4 : i32
                %321 = arith.index_cast %c4_i32_146 : i32 to index
                %c1_147 = arith.constant 1 : index
                %322 = arith.addi %320, %321 : index
                scf.parallel (%arg13) = (%320) to (%322) step (%c1_147) {
                  %c0_i32_148 = arith.constant 0 : i32
                  %323 = arith.index_cast %c0_i32_148 : i32 to index
                  %c4_i32_149 = arith.constant 4 : i32
                  %324 = arith.index_cast %c4_i32_149 : i32 to index
                  %c1_150 = arith.constant 1 : index
                  %325 = arith.addi %323, %324 : index
                  scf.parallel (%arg14) = (%323) to (%325) step (%c1_150) {
                    %326 = memref.load %alloca_4[%arg13, %arg14] : memref<4x4xf32>
                    %327 = memref.load %alloca_2[%arg14] : memref<4xf32>
                    %cst_151 = arith.constant 9.99999997E-7 : f32
                    %328 = arith.addf %327, %cst_151 : f32
                    %329 = arith.divf %326, %328 : f32
                    memref.store %329, %alloca_4[%arg13, %arg14] : memref<4x4xf32>
                    scf.reduce 
                  }
                  scf.reduce 
                }
              }
              %c0_i32_101 = arith.constant 0 : i32
              %202 = arith.index_cast %c0_i32_101 : i32 to index
              %c4_i32_102 = arith.constant 4 : i32
              %203 = arith.index_cast %c4_i32_102 : i32 to index
              %c1_103 = arith.constant 1 : index
              %204 = arith.addi %202, %203 : index
              scf.parallel (%arg12) = (%202) to (%204) step (%c1_103) {
                %c0_i32_104 = arith.constant 0 : i32
                %205 = arith.index_cast %c0_i32_104 : i32 to index
                %c4_i32_105 = arith.constant 4 : i32
                %206 = arith.index_cast %c4_i32_105 : i32 to index
                %c1_106 = arith.constant 1 : index
                %207 = arith.addi %205, %206 : index
                scf.parallel (%arg13) = (%205) to (%207) step (%c1_106) {
                  %208 = arith.index_cast %arg12 : index to i32
                  %c4_i32_107 = arith.constant 4 : i32
                  %209 = arith.muli %208, %c4_i32_107 : i32
                  %210 = arith.index_cast %arg13 : index to i32
                  %211 = arith.addi %209, %210 : i32
                  %212 = arith.index_cast %211 : i32 to index
                  %213 = memref.load %alloca_4[%arg12, %arg13] : memref<4x4xf32>
                  memref.store %213, %arg6[%arg8, %212] : memref<?x16xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
            } else {
              %c0_i32_33 = arith.constant 0 : i32
              %8 = arith.index_cast %c0_i32_33 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %9 = arith.index_cast %c4_i32 : i32 to index
              %c1_34 = arith.constant 1 : index
              %10 = arith.addi %8, %9 : index
              scf.parallel (%arg12) = (%8) to (%10) step (%c1_34) {
                %11 = memref.load %alloca_9[%arg12] : memref<24xf32>
                %c0_i32_35 = arith.constant 0 : i32
                %12 = arith.index_cast %c0_i32_35 : i32 to index
                %13 = memref.load %arg2[%12] : memref<3xf32>
                %14 = arith.mulf %11, %13 : f32
                %15 = memref.load %arg3[%arg12] : memref<24xf32>
                %16 = arith.addf %14, %15 : f32
                %cst_36 = arith.constant 0.000000e+00 : f32
                %cst_37 = arith.constant 1.000000e+00 : f32
                %17 = arith.subf %cst_36, %16 : f32
                %18 = math.exp %17 : f32
                %19 = arith.addf %cst_37, %18 : f32
                %20 = arith.divf %cst_37, %19 : f32
                %cst_38 = arith.constant 9.99999997E-7 : f32
                %21 = arith.addf %20, %cst_38 : f32
                memref.store %21, %alloca_8[%arg12] : memref<4xf32>
                scf.reduce 
              }
            }
          }
        }
      }
      %c0_i32_16 = arith.constant 0 : i32
      %c0_i32_17 = arith.constant 0 : i32
      %c0_18 = arith.constant 0 : index
      %c96_i32_19 = arith.constant 96 : i32
      %1 = arith.index_cast %c96_i32_19 : i32 to index
      %c1_20 = arith.constant 1 : index
      scf.for %arg9 = %c0_18 to %1 step %c1_20 {
        %c0_21 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32 : i32 to index
        %c1_22 = arith.constant 1 : index
        scf.for %arg10 = %c0_21 to %2 step %c1_22 {
          %c0_23 = arith.constant 0 : index
          %c1_i32_24 = arith.constant 1 : i32
          %3 = arith.index_cast %c1_i32_24 : i32 to index
          %c1_25 = arith.constant 1 : index
          scf.for %arg11 = %c0_23 to %3 step %c1_25 {
            %cst_26 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_26 : f32) outs(%alloca_0 : memref<4x8xf32>)
            %cst_27 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_27 : f32) outs(%alloca : memref<8xf32>)
            %4 = arith.index_cast %arg9 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %5 = arith.cmpi slt, %4, %c32_i32 : i32
            scf.if %5 {
            } else {
              %c0_i32_28 = arith.constant 0 : i32
              %6 = arith.index_cast %c0_i32_28 : i32 to index
              %c1_i32_29 = arith.constant 1 : i32
              %7 = arith.index_cast %c1_i32_29 : i32 to index
              %c1_30 = arith.constant 1 : index
              %8 = arith.addi %6, %7 : index
              scf.for %arg12 = %6 to %8 step %c1_30 {
                %c0_31 = arith.constant 0 : index
                %c4_i32 = arith.constant 4 : i32
                %9 = arith.index_cast %c4_i32 : i32 to index
                %c1_32 = arith.constant 1 : index
                scf.for %arg13 = %c0_31 to %9 step %c1_32 {
                  %c0_45 = arith.constant 0 : index
                  %c8_i32_46 = arith.constant 8 : i32
                  %16 = arith.index_cast %c8_i32_46 : i32 to index
                  %c1_47 = arith.constant 1 : index
                  scf.for %arg14 = %c0_45 to %16 step %c1_47 {
                    %true = arith.constant true
                    %c4_i32_48 = arith.constant 4 : i32
                    %17 = arith.index_cast %c4_i32_48 : i32 to index
                    %c0_49 = arith.constant 0 : index
                    %18 = arith.cmpi sge, %arg13, %c0_49 : index
                    %19 = arith.andi %true, %18 : i1
                    %20 = arith.cmpi slt, %arg13, %17 : index
                    %21 = arith.andi %19, %20 : i1
                    %c8_i32_50 = arith.constant 8 : i32
                    %22 = arith.index_cast %c8_i32_50 : i32 to index
                    %c0_51 = arith.constant 0 : index
                    %23 = arith.cmpi sge, %arg14, %c0_51 : index
                    %24 = arith.andi %21, %23 : i1
                    %25 = arith.cmpi slt, %arg14, %22 : index
                    %26 = arith.andi %24, %25 : i1
                    scf.if %26 {
                      %true_52 = arith.constant true
                      %c0_53 = arith.constant 0 : index
                      %27 = arith.cmpi sge, %arg8, %c0_53 : index
                      %28 = arith.andi %true_52, %27 : i1
                      %29 = arith.cmpi slt, %arg8, %dim : index
                      %30 = arith.andi %28, %29 : i1
                      %c4_i32_54 = arith.constant 4 : i32
                      %31 = arith.index_cast %c4_i32_54 : i32 to index
                      %c0_55 = arith.constant 0 : index
                      %32 = arith.cmpi sge, %arg13, %c0_55 : index
                      %33 = arith.andi %30, %32 : i1
                      %34 = arith.cmpi slt, %arg13, %31 : index
                      %35 = arith.andi %33, %34 : i1
                      %c8_i32_56 = arith.constant 8 : i32
                      %36 = arith.index_cast %c8_i32_56 : i32 to index
                      %c0_57 = arith.constant 0 : index
                      %37 = arith.cmpi sge, %arg14, %c0_57 : index
                      %38 = arith.andi %35, %37 : i1
                      %39 = arith.cmpi slt, %arg14, %36 : index
                      %40 = arith.andi %38, %39 : i1
                      %41 = scf.if %40 -> (bf16) {
                        %42 = memref.load %arg4[%arg8, %arg13, %arg14] : memref<?x4x8xbf16>
                        scf.yield %42 : bf16
                      } else {
                        %cst_58 = arith.constant 0.000000e+00 : bf16
                        scf.yield %cst_58 : bf16
                      }
                      memref.store %41, %alloca_7[%arg13, %arg14] : memref<4x8xbf16>
                    }
                  }
                }
                %c0_33 = arith.constant 0 : index
                %c4_i32_34 = arith.constant 4 : i32
                %10 = arith.index_cast %c4_i32_34 : i32 to index
                %c1_35 = arith.constant 1 : index
                scf.for %arg13 = %c0_33 to %10 step %c1_35 {
                  %c0_45 = arith.constant 0 : index
                  %c8_i32_46 = arith.constant 8 : i32
                  %16 = arith.index_cast %c8_i32_46 : i32 to index
                  %c1_47 = arith.constant 1 : index
                  scf.for %arg14 = %c0_45 to %16 step %c1_47 {
                    %true = arith.constant true
                    %c4_i32_48 = arith.constant 4 : i32
                    %17 = arith.index_cast %c4_i32_48 : i32 to index
                    %c0_49 = arith.constant 0 : index
                    %18 = arith.cmpi sge, %arg13, %c0_49 : index
                    %19 = arith.andi %true, %18 : i1
                    %20 = arith.cmpi slt, %arg13, %17 : index
                    %21 = arith.andi %19, %20 : i1
                    %c8_i32_50 = arith.constant 8 : i32
                    %22 = arith.index_cast %c8_i32_50 : i32 to index
                    %c0_51 = arith.constant 0 : index
                    %23 = arith.cmpi sge, %arg14, %c0_51 : index
                    %24 = arith.andi %21, %23 : i1
                    %25 = arith.cmpi slt, %arg14, %22 : index
                    %26 = arith.andi %24, %25 : i1
                    scf.if %26 {
                      %true_52 = arith.constant true
                      %c4_i32_53 = arith.constant 4 : i32
                      %27 = arith.index_cast %c4_i32_53 : i32 to index
                      %c0_54 = arith.constant 0 : index
                      %28 = arith.cmpi sge, %arg13, %c0_54 : index
                      %29 = arith.andi %true_52, %28 : i1
                      %30 = arith.cmpi slt, %arg13, %27 : index
                      %31 = arith.andi %29, %30 : i1
                      %c8_i32_55 = arith.constant 8 : i32
                      %32 = arith.index_cast %c8_i32_55 : i32 to index
                      %c0_56 = arith.constant 0 : index
                      %33 = arith.cmpi sge, %arg14, %c0_56 : index
                      %34 = arith.andi %31, %33 : i1
                      %35 = arith.cmpi slt, %arg14, %32 : index
                      %36 = arith.andi %34, %35 : i1
                      %37 = scf.if %36 -> (f32) {
                        %38 = memref.load %alloca_7[%arg13, %arg14] : memref<4x8xbf16>
                        %39 = arith.extf %38 : bf16 to f32
                        scf.yield %39 : f32
                      } else {
                        %cst_57 = arith.constant 0.000000e+00 : f32
                        scf.yield %cst_57 : f32
                      }
                      memref.store %37, %alloca_0[%arg13, %arg14] : memref<4x8xf32>
                    }
                  }
                }
                %c0_i32_36 = arith.constant 0 : i32
                %c0_37 = arith.constant 0 : index
                %c8_i32 = arith.constant 8 : i32
                %11 = arith.index_cast %c8_i32 : i32 to index
                %c1_38 = arith.constant 1 : index
                scf.for %arg13 = %c0_37 to %11 step %c1_38 {
                  %16 = arith.sitofp %c0_i32_36 : i32 to f32
                  memref.store %16, %alloca[%arg13] : memref<8xf32>
                }
                %c0_i32_39 = arith.constant 0 : i32
                %12 = arith.index_cast %c0_i32_39 : i32 to index
                %c4_i32_40 = arith.constant 4 : i32
                %13 = arith.index_cast %c4_i32_40 : i32 to index
                %c1_41 = arith.constant 1 : index
                %14 = arith.addi %12, %13 : index
                scf.for %arg13 = %12 to %14 step %c1_41 {
                  %16 = memref.load %alloca_8[%arg13] : memref<4xf32>
                  %c0_i32_45 = arith.constant 0 : i32
                  %17 = arith.index_cast %c0_i32_45 : i32 to index
                  %c8_i32_46 = arith.constant 8 : i32
                  %18 = arith.index_cast %c8_i32_46 : i32 to index
                  %c1_47 = arith.constant 1 : index
                  %19 = arith.addi %17, %18 : index
                  scf.parallel (%arg14) = (%17) to (%19) step (%c1_47) {
                    %20 = memref.load %alloca[%arg14] : memref<8xf32>
                    %21 = memref.load %alloca_0[%arg13, %arg14] : memref<4x8xf32>
                    %22 = arith.mulf %16, %21 : f32
                    %23 = arith.addf %20, %22 : f32
                    memref.store %23, %alloca[%arg14] : memref<8xf32>
                    scf.reduce 
                  }
                }
                %c0_42 = arith.constant 0 : index
                %c8_i32_43 = arith.constant 8 : i32
                %15 = arith.index_cast %c8_i32_43 : i32 to index
                %c1_44 = arith.constant 1 : index
                scf.for %arg13 = %c0_42 to %15 step %c1_44 {
                  %true = arith.constant true
                  %c0_45 = arith.constant 0 : index
                  %16 = arith.cmpi sge, %arg8, %c0_45 : index
                  %17 = arith.andi %true, %16 : i1
                  %18 = arith.cmpi slt, %arg8, %dim : index
                  %19 = arith.andi %17, %18 : i1
                  %c8_i32_46 = arith.constant 8 : i32
                  %20 = arith.index_cast %c8_i32_46 : i32 to index
                  %c0_47 = arith.constant 0 : index
                  %21 = arith.cmpi sge, %arg13, %c0_47 : index
                  %22 = arith.andi %19, %21 : i1
                  %23 = arith.cmpi slt, %arg13, %20 : index
                  %24 = arith.andi %22, %23 : i1
                  scf.if %24 {
                    %true_48 = arith.constant true
                    %c8_i32_49 = arith.constant 8 : i32
                    %25 = arith.index_cast %c8_i32_49 : i32 to index
                    %c0_50 = arith.constant 0 : index
                    %26 = arith.cmpi sge, %arg13, %c0_50 : index
                    %27 = arith.andi %true_48, %26 : i1
                    %28 = arith.cmpi slt, %arg13, %25 : index
                    %29 = arith.andi %27, %28 : i1
                    %30 = scf.if %29 -> (bf16) {
                      %31 = memref.load %alloca[%arg13] : memref<8xf32>
                      %32 = arith.truncf %31 : f32 to bf16
                      scf.yield %32 : bf16
                    } else {
                      %cst_51 = arith.constant 0.000000e+00 : bf16
                      scf.yield %cst_51 : bf16
                    }
                    memref.store %30, %arg7[%arg8, %arg13] : memref<?x8xbf16>
                  }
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
