module {
  func.func @tilelang_entry(%arg0: memref<2x4xf32>, %arg1: memref<2x4x4xf32>, %arg2: memref<2x4xf32>, %arg3: memref<2xi32>, %arg4: memref<2xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_0 = memref.alloca() : memref<1xi32>
    %alloca_1 = memref.alloca() : memref<1xi32>
    %alloca_2 = memref.alloca() : memref<1xi32>
    %alloca_3 = memref.alloca() : memref<1x4xf32>
    %alloca_4 = memref.alloca() : memref<3xi32>
    %alloca_5 = memref.alloca() : memref<4x4xf32>
    %alloca_6 = memref.alloca() : memref<1x4xf32>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg5 = %c0 to %0 step %c1 {
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_6 : memref<1x4xf32>)
      %cst_7 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_7 : f32) outs(%alloca_5 : memref<4x4xf32>)
      %c0_i32 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_4 : memref<3xi32>)
      %c0_i32_8 = arith.constant 0 : i32
      %c0_9 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_10 = arith.constant 1 : index
      scf.for %arg6 = %c0_9 to %1 step %c1_10 {
        %c0_11 = arith.constant 0 : index
        %c1_i32_12 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_12 : i32 to index
        %c1_13 = arith.constant 1 : index
        scf.for %arg7 = %c0_11 to %2 step %c1_13 {
          %cst_14 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_14 : f32) outs(%alloca_3 : memref<1x4xf32>)
          %c0_i32_15 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_15 : i32 to index
          %c0_i32_16 = arith.constant 0 : i32
          memref.store %c0_i32_16, %alloca_4[%3] : memref<3xi32>
          %c0_i32_17 = arith.constant 0 : i32
          %4 = arith.index_cast %c0_i32_17 : i32 to index
          %c2_i32 = arith.constant 2 : i32
          %5 = arith.index_cast %c2_i32 : i32 to index
          %c1_18 = arith.constant 1 : index
          %6 = arith.addi %4, %5 : index
          scf.for %arg8 = %4 to %6 step %c1_18 {
            %11 = arith.index_cast %arg8 : index to i32
            %c1_i32_20 = arith.constant 1 : i32
            %12 = arith.addi %11, %c1_i32_20 : i32
            %13 = arith.index_cast %12 : i32 to index
            %14 = memref.load %alloca_4[%arg8] : memref<3xi32>
            %15 = memref.load %arg3[%arg8] : memref<2xi32>
            %16 = arith.addi %14, %15 : i32
            memref.store %16, %alloca_4[%13] : memref<3xi32>
          }
          %7 = arith.index_cast %arg5 : index to i32
          %c2_i32_19 = arith.constant 2 : i32
          %8 = arith.index_cast %c2_i32_19 : i32 to index
          %9 = memref.load %alloca_4[%8] : memref<3xi32>
          %10 = arith.cmpi slt, %7, %9 : i32
          scf.if %10 {
            %c0_i32_20 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_20 : i32 to index
            %c0_i32_21 = arith.constant 0 : i32
            memref.store %c0_i32_21, %alloca_2[%11] : memref<1xi32>
            %c0_i32_22 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_22 : i32 to index
            %c1_i32_23 = arith.constant 1 : i32
            memref.store %c1_i32_23, %alloca_1[%12] : memref<1xi32>
            %c0_i32_24 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_24 : i32 to index
            %c1_i32_25 = arith.constant 1 : i32
            %14 = arith.index_cast %c1_i32_25 : i32 to index
            %c1_26 = arith.constant 1 : index
            %15 = arith.addi %13, %14 : index
            scf.for %arg8 = %13 to %15 step %c1_26 {
              %c0_i32_52 = arith.constant 0 : i32
              %57 = arith.index_cast %c0_i32_52 : i32 to index
              %58 = memref.load %alloca_2[%57] : memref<1xi32>
              %c0_i32_53 = arith.constant 0 : i32
              %59 = arith.index_cast %c0_i32_53 : i32 to index
              %60 = memref.load %alloca_1[%59] : memref<1xi32>
              %61 = arith.addi %58, %60 : i32
              %c1_i32_54 = arith.constant 1 : i32
              %62 = arith.shrsi %61, %c1_i32_54 : i32
              %c1_i32_55 = arith.constant 1 : i32
              %63 = arith.addi %62, %c1_i32_55 : i32
              %64 = arith.index_cast %63 : i32 to index
              %65 = memref.load %alloca_4[%64] : memref<3xi32>
              %66 = arith.index_cast %arg5 : index to i32
              %67 = arith.cmpi sle, %65, %66 : i32
              scf.if %67 {
                %c0_i32_56 = arith.constant 0 : i32
                %68 = arith.index_cast %c0_i32_56 : i32 to index
                %c1_i32_57 = arith.constant 1 : i32
                %69 = arith.addi %62, %c1_i32_57 : i32
                memref.store %69, %alloca_2[%68] : memref<1xi32>
              } else {
                %c0_i32_56 = arith.constant 0 : i32
                %68 = arith.index_cast %c0_i32_56 : i32 to index
                memref.store %62, %alloca_1[%68] : memref<1xi32>
              }
            }
            %c0_i32_27 = arith.constant 0 : i32
            %16 = arith.index_cast %c0_i32_27 : i32 to index
            %c0_i32_28 = arith.constant 0 : i32
            %17 = arith.index_cast %c0_i32_28 : i32 to index
            %18 = memref.load %alloca_2[%17] : memref<1xi32>
            memref.store %18, %alloca[%16] : memref<1xi32>
            %c0_i32_29 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_29 : i32 to index
            %20 = arith.index_cast %arg5 : index to i32
            %c0_i32_30 = arith.constant 0 : i32
            %21 = arith.index_cast %c0_i32_30 : i32 to index
            %22 = memref.load %alloca_2[%21] : memref<1xi32>
            %23 = arith.index_cast %22 : i32 to index
            %24 = memref.load %alloca_4[%23] : memref<3xi32>
            %25 = arith.subi %20, %24 : i32
            memref.store %25, %alloca_0[%19] : memref<1xi32>
            %c0_i32_31 = arith.constant 0 : i32
            %c0_i32_32 = arith.constant 0 : i32
            %26 = arith.index_cast %c0_i32_32 : i32 to index
            %27 = memref.load %alloca[%26] : memref<1xi32>
            %28 = arith.cmpi sle, %c0_i32_31, %27 : i32
            %c0_i32_33 = arith.constant 0 : i32
            %29 = arith.index_cast %c0_i32_33 : i32 to index
            %30 = memref.load %alloca[%29] : memref<1xi32>
            %c2_i32_34 = arith.constant 2 : i32
            %31 = arith.cmpi slt, %30, %c2_i32_34 : i32
            %32 = arith.andi %28, %31 : i1
            %33 = scf.if %32 -> (i32) {
              %c0_i32_52 = arith.constant 0 : i32
              %57 = arith.index_cast %c0_i32_52 : i32 to index
              %58 = memref.load %alloca[%57] : memref<1xi32>
              %59 = arith.index_cast %58 : i32 to index
              %60 = memref.load %arg4[%59] : memref<2xi32>
              scf.yield %60 : i32
            } else {
              %c0_i32_52 = arith.constant 0 : i32
              scf.yield %c0_i32_52 : i32
            }
            %c0_i32_35 = arith.constant 0 : i32
            %34 = arith.index_cast %c0_i32_35 : i32 to index
            %35 = memref.load %alloca_0[%34] : memref<1xi32>
            %36 = arith.addi %33, %35 : i32
            %c1_i32_36 = arith.constant 1 : i32
            %c0_i32_37 = arith.constant 0 : i32
            %c0_i32_38 = arith.constant 0 : i32
            %37 = arith.index_cast %c0_i32_38 : i32 to index
            %38 = memref.load %alloca[%37] : memref<1xi32>
            %39 = arith.cmpi sle, %c0_i32_37, %38 : i32
            %c0_i32_39 = arith.constant 0 : i32
            %40 = arith.index_cast %c0_i32_39 : i32 to index
            %41 = memref.load %alloca[%40] : memref<1xi32>
            %c2_i32_40 = arith.constant 2 : i32
            %42 = arith.cmpi slt, %41, %c2_i32_40 : i32
            %43 = arith.andi %39, %42 : i1
            %44 = scf.if %43 -> (i32) {
              %c0_i32_52 = arith.constant 0 : i32
              %57 = arith.index_cast %c0_i32_52 : i32 to index
              %58 = memref.load %alloca[%57] : memref<1xi32>
              %59 = arith.index_cast %58 : i32 to index
              %60 = memref.load %arg3[%59] : memref<2xi32>
              scf.yield %60 : i32
            } else {
              %c0_i32_52 = arith.constant 0 : i32
              scf.yield %c0_i32_52 : i32
            }
            %c0_i32_41 = arith.constant 0 : i32
            %45 = arith.index_cast %c0_i32_41 : i32 to index
            %46 = memref.load %alloca_0[%45] : memref<1xi32>
            %47 = arith.subi %44, %46 : i32
            %48 = arith.cmpi slt, %c1_i32_36, %47 : i32
            %49 = arith.select %48, %c1_i32_36, %47 : i32
            %c0_i32_42 = arith.constant 0 : i32
            %c0_43 = arith.constant 0 : index
            %c1_i32_44 = arith.constant 1 : i32
            %50 = arith.index_cast %c1_i32_44 : i32 to index
            %c1_45 = arith.constant 1 : index
            scf.for %arg8 = %c0_43 to %50 step %c1_45 {
              %c0_52 = arith.constant 0 : index
              %c4_i32_53 = arith.constant 4 : i32
              %57 = arith.index_cast %c4_i32_53 : i32 to index
              %c1_54 = arith.constant 1 : index
              scf.for %arg9 = %c0_52 to %57 step %c1_54 {
                %58 = arith.sitofp %c0_i32_42 : i32 to f32
                memref.store %58, %alloca_3[%arg8, %arg9] : memref<1x4xf32>
              }
            }
            %c0_i32_46 = arith.constant 0 : i32
            %51 = arith.index_cast %c0_i32_46 : i32 to index
            %c1_i32_47 = arith.constant 1 : i32
            %52 = arith.index_cast %c1_i32_47 : i32 to index
            %c1_48 = arith.constant 1 : index
            %53 = arith.addi %51, %52 : index
            scf.for %arg8 = %51 to %53 step %c1_48 {
              %c0_i32_52 = arith.constant 0 : i32
              %57 = arith.index_cast %c0_i32_52 : i32 to index
              %c1_i32_53 = arith.constant 1 : i32
              %58 = arith.index_cast %c1_i32_53 : i32 to index
              %c1_54 = arith.constant 1 : index
              %59 = arith.addi %57, %58 : index
              scf.parallel (%arg9) = (%57) to (%59) step (%c1_54) {
                %c0_i32_60 = arith.constant 0 : i32
                %63 = arith.index_cast %c0_i32_60 : i32 to index
                %c4_i32_61 = arith.constant 4 : i32
                %64 = arith.index_cast %c4_i32_61 : i32 to index
                %c1_62 = arith.constant 1 : index
                %65 = arith.addi %63, %64 : index
                scf.parallel (%arg10) = (%63) to (%65) step (%c1_62) {
                  %c0_i32_63 = arith.constant 0 : i32
                  %66 = arith.index_cast %c0_i32_63 : i32 to index
                  %c0_i32_64 = arith.constant 0 : i32
                  %67 = arith.cmpi slt, %c0_i32_64, %49 : i32
                  %c0_i32_65 = arith.constant 0 : i32
                  %68 = arith.cmpi sle, %c0_i32_65, %36 : i32
                  %69 = arith.andi %67, %68 : i1
                  %c2_i32_66 = arith.constant 2 : i32
                  %70 = arith.cmpi slt, %36, %c2_i32_66 : i32
                  %71 = arith.andi %69, %70 : i1
                  %72 = scf.if %71 -> (f32) {
                    %73 = arith.index_cast %36 : i32 to index
                    %74 = memref.load %arg0[%73, %arg10] : memref<2x4xf32>
                    scf.yield %74 : f32
                  } else {
                    %cst_67 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_67 : f32
                  }
                  memref.store %72, %alloca_6[%66, %arg10] : memref<1x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %c0_i32_55 = arith.constant 0 : i32
              %60 = arith.index_cast %c0_i32_55 : i32 to index
              %c4_i32_56 = arith.constant 4 : i32
              %61 = arith.index_cast %c4_i32_56 : i32 to index
              %c1_57 = arith.constant 1 : index
              %62 = arith.addi %60, %61 : index
              scf.parallel (%arg9) = (%60) to (%62) step (%c1_57) {
                %c0_i32_60 = arith.constant 0 : i32
                %63 = arith.index_cast %c0_i32_60 : i32 to index
                %c4_i32_61 = arith.constant 4 : i32
                %64 = arith.index_cast %c4_i32_61 : i32 to index
                %c1_62 = arith.constant 1 : index
                %65 = arith.addi %63, %64 : index
                scf.parallel (%arg10) = (%63) to (%65) step (%c1_62) {
                  %c0_i32_63 = arith.constant 0 : i32
                  %c0_i32_64 = arith.constant 0 : i32
                  %66 = arith.index_cast %c0_i32_64 : i32 to index
                  %67 = memref.load %alloca[%66] : memref<1xi32>
                  %68 = arith.cmpi sle, %c0_i32_63, %67 : i32
                  %c0_i32_65 = arith.constant 0 : i32
                  %69 = arith.index_cast %c0_i32_65 : i32 to index
                  %70 = memref.load %alloca[%69] : memref<1xi32>
                  %c2_i32_66 = arith.constant 2 : i32
                  %71 = arith.cmpi slt, %70, %c2_i32_66 : i32
                  %72 = arith.andi %68, %71 : i1
                  %73 = scf.if %72 -> (f32) {
                    %c0_i32_67 = arith.constant 0 : i32
                    %74 = arith.index_cast %c0_i32_67 : i32 to index
                    %75 = memref.load %alloca[%74] : memref<1xi32>
                    %76 = arith.index_cast %75 : i32 to index
                    %77 = memref.load %arg1[%76, %arg9, %arg10] : memref<2x4x4xf32>
                    scf.yield %77 : f32
                  } else {
                    %cst_67 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_67 : f32
                  }
                  memref.store %73, %alloca_5[%arg9, %arg10] : memref<4x4xf32>
                  scf.reduce 
                }
                scf.reduce 
              }
              %subview = memref.subview %alloca_6[0, 0] [1, 4] [1, 1] : memref<1x4xf32> to memref<1x4xf32, strided<[4, 1]>>
              %subview_58 = memref.subview %alloca_5[0, 0] [4, 4] [1, 1] : memref<4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
              %subview_59 = memref.subview %alloca_3[0, 0] [1, 4] [1, 1] : memref<1x4xf32> to memref<1x4xf32, strided<[4, 1]>>
              linalg.matmul_transpose_b ins(%subview, %subview_58 : memref<1x4xf32, strided<[4, 1]>>, memref<4x4xf32, strided<[4, 1]>>) outs(%subview_59 : memref<1x4xf32, strided<[4, 1]>>)
            }
            %c0_i32_49 = arith.constant 0 : i32
            %54 = arith.index_cast %c0_i32_49 : i32 to index
            %c1_i32_50 = arith.constant 1 : i32
            %55 = arith.index_cast %c1_i32_50 : i32 to index
            %c1_51 = arith.constant 1 : index
            %56 = arith.addi %54, %55 : index
            scf.parallel (%arg8) = (%54) to (%56) step (%c1_51) {
              %c0_i32_52 = arith.constant 0 : i32
              %57 = arith.index_cast %c0_i32_52 : i32 to index
              %c4_i32_53 = arith.constant 4 : i32
              %58 = arith.index_cast %c4_i32_53 : i32 to index
              %c1_54 = arith.constant 1 : index
              %59 = arith.addi %57, %58 : index
              scf.parallel (%arg9) = (%57) to (%59) step (%c1_54) {
                %c0_i32_55 = arith.constant 0 : i32
                %60 = arith.cmpi slt, %c0_i32_55, %49 : i32
                scf.if %60 {
                  %c0_i32_56 = arith.constant 0 : i32
                  %61 = arith.cmpi sle, %c0_i32_56, %36 : i32
                  scf.if %61 {
                    %c2_i32_57 = arith.constant 2 : i32
                    %62 = arith.cmpi slt, %36, %c2_i32_57 : i32
                    scf.if %62 {
                      %63 = arith.index_cast %36 : i32 to index
                      %c0_i32_58 = arith.constant 0 : i32
                      %64 = arith.index_cast %c0_i32_58 : i32 to index
                      %65 = memref.load %alloca_3[%64, %arg9] : memref<1x4xf32>
                      memref.store %65, %arg2[%63, %arg9] : memref<2x4xf32>
                    }
                  }
                }
                scf.reduce 
              }
              scf.reduce 
            }
          }
        }
      }
    }
    return
  }
}
