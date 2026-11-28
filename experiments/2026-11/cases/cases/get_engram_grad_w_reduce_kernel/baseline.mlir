module {
  func.func @tilelang_entry(%arg0: memref<4x4x512xf32>, %arg1: memref<4x512xbf16>, %arg2: memref<4x512xbf16>, %arg3: memref<4x512xf32>, %arg4: memref<4x512xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %alloca_1 = memref.alloca() : memref<512xf32>
    %alloca_2 = memref.alloca() : memref<512xf32>
    %alloca_3 = memref.alloca() : memref<512xf32>
    %alloca_4 = memref.alloca() : memref<1x512xf32>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg5 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_4 : memref<1x512xf32>)
      %c0_i32_5 = arith.constant 0 : i32
      %c0_6 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_7 = arith.constant 1 : index
      scf.for %arg6 = %c0_6 to %1 step %c1_7 {
        %c0_8 = arith.constant 0 : index
        %c1_i32_9 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_9 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg7 = %c0_8 to %2 step %c1_10 {
          %cst_11 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_11 : f32) outs(%alloca_3 : memref<512xf32>)
          %cst_12 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_12 : f32) outs(%alloca_2 : memref<512xf32>)
          %cst_13 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_13 : f32) outs(%alloca_1 : memref<512xf32>)
          %cst_14 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_14 : f32) outs(%alloca_0 : memref<512xf32>)
          %cst_15 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_15 : f32) outs(%alloca : memref<512xf32>)
          %c0_i32_16 = arith.constant 0 : i32
          %c0_17 = arith.constant 0 : index
          %c512_i32 = arith.constant 512 : i32
          %3 = arith.index_cast %c512_i32 : i32 to index
          %c1_18 = arith.constant 1 : index
          scf.for %arg8 = %c0_17 to %3 step %c1_18 {
            %16 = arith.sitofp %c0_i32_16 : i32 to f32
            memref.store %16, %alloca_1[%arg8] : memref<512xf32>
          }
          %c0_19 = arith.constant 0 : index
          %c512_i32_20 = arith.constant 512 : i32
          %4 = arith.index_cast %c512_i32_20 : i32 to index
          %c1_21 = arith.constant 1 : index
          scf.for %arg8 = %c0_19 to %4 step %c1_21 {
            %true = arith.constant true
            %c512_i32_43 = arith.constant 512 : i32
            %16 = arith.index_cast %c512_i32_43 : i32 to index
            %c0_44 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg8, %c0_44 : index
            %18 = arith.andi %true, %17 : i1
            %19 = arith.cmpi slt, %arg8, %16 : index
            %20 = arith.andi %18, %19 : i1
            scf.if %20 {
              %true_45 = arith.constant true
              %c4_i32_46 = arith.constant 4 : i32
              %21 = arith.index_cast %c4_i32_46 : i32 to index
              %c0_47 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg5, %c0_47 : index
              %23 = arith.andi %true_45, %22 : i1
              %24 = arith.cmpi slt, %arg5, %21 : index
              %25 = arith.andi %23, %24 : i1
              %c512_i32_48 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_48 : i32 to index
              %c0_49 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg8, %c0_49 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %arg8, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f32) {
                %32 = memref.load %arg1[%arg5, %arg8] : memref<4x512xbf16>
                %33 = arith.extf %32 : bf16 to f32
                scf.yield %33 : f32
              } else {
                %cst_50 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_50 : f32
              }
              memref.store %31, %alloca_3[%arg8] : memref<512xf32>
            }
          }
          %c0_22 = arith.constant 0 : index
          %c512_i32_23 = arith.constant 512 : i32
          %5 = arith.index_cast %c512_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          scf.for %arg8 = %c0_22 to %5 step %c1_24 {
            %true = arith.constant true
            %c512_i32_43 = arith.constant 512 : i32
            %16 = arith.index_cast %c512_i32_43 : i32 to index
            %c0_44 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg8, %c0_44 : index
            %18 = arith.andi %true, %17 : i1
            %19 = arith.cmpi slt, %arg8, %16 : index
            %20 = arith.andi %18, %19 : i1
            scf.if %20 {
              %true_45 = arith.constant true
              %c4_i32_46 = arith.constant 4 : i32
              %21 = arith.index_cast %c4_i32_46 : i32 to index
              %c0_47 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg5, %c0_47 : index
              %23 = arith.andi %true_45, %22 : i1
              %24 = arith.cmpi slt, %arg5, %21 : index
              %25 = arith.andi %23, %24 : i1
              %c512_i32_48 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_48 : i32 to index
              %c0_49 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg8, %c0_49 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %arg8, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f32) {
                %32 = memref.load %arg2[%arg5, %arg8] : memref<4x512xbf16>
                %33 = arith.extf %32 : bf16 to f32
                scf.yield %33 : f32
              } else {
                %cst_50 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_50 : f32
              }
              memref.store %31, %alloca_2[%arg8] : memref<512xf32>
            }
          }
          %c0_25 = arith.constant 0 : index
          %c512_i32_26 = arith.constant 512 : i32
          %6 = arith.index_cast %c512_i32_26 : i32 to index
          %c1_27 = arith.constant 1 : index
          scf.for %arg8 = %c0_25 to %6 step %c1_27 {
            %true = arith.constant true
            %c512_i32_43 = arith.constant 512 : i32
            %16 = arith.index_cast %c512_i32_43 : i32 to index
            %c0_44 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg8, %c0_44 : index
            %18 = arith.andi %true, %17 : i1
            %19 = arith.cmpi slt, %arg8, %16 : index
            %20 = arith.andi %18, %19 : i1
            scf.if %20 {
              %true_45 = arith.constant true
              %c4_i32_46 = arith.constant 4 : i32
              %21 = arith.index_cast %c4_i32_46 : i32 to index
              %c0_47 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg5, %c0_47 : index
              %23 = arith.andi %true_45, %22 : i1
              %24 = arith.cmpi slt, %arg5, %21 : index
              %25 = arith.andi %23, %24 : i1
              %c512_i32_48 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_48 : i32 to index
              %c0_49 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg8, %c0_49 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %arg8, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f32) {
                %32 = memref.load %arg3[%arg5, %arg8] : memref<4x512xf32>
                scf.yield %32 : f32
              } else {
                %cst_50 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_50 : f32
              }
              memref.store %31, %alloca_0[%arg8] : memref<512xf32>
            }
          }
          %c0_28 = arith.constant 0 : index
          %c512_i32_29 = arith.constant 512 : i32
          %7 = arith.index_cast %c512_i32_29 : i32 to index
          %c1_30 = arith.constant 1 : index
          scf.for %arg8 = %c0_28 to %7 step %c1_30 {
            %true = arith.constant true
            %c512_i32_43 = arith.constant 512 : i32
            %16 = arith.index_cast %c512_i32_43 : i32 to index
            %c0_44 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg8, %c0_44 : index
            %18 = arith.andi %true, %17 : i1
            %19 = arith.cmpi slt, %arg8, %16 : index
            %20 = arith.andi %18, %19 : i1
            scf.if %20 {
              %true_45 = arith.constant true
              %c4_i32_46 = arith.constant 4 : i32
              %21 = arith.index_cast %c4_i32_46 : i32 to index
              %c0_47 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg5, %c0_47 : index
              %23 = arith.andi %true_45, %22 : i1
              %24 = arith.cmpi slt, %arg5, %21 : index
              %25 = arith.andi %23, %24 : i1
              %c512_i32_48 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_48 : i32 to index
              %c0_49 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg8, %c0_49 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %arg8, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f32) {
                %32 = memref.load %arg4[%arg5, %arg8] : memref<4x512xf32>
                scf.yield %32 : f32
              } else {
                %cst_50 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_50 : f32
              }
              memref.store %31, %alloca[%arg8] : memref<512xf32>
            }
          }
          %c0_i32_31 = arith.constant 0 : i32
          %8 = arith.index_cast %c0_i32_31 : i32 to index
          %c4_i32_32 = arith.constant 4 : i32
          %9 = arith.index_cast %c4_i32_32 : i32 to index
          %c1_33 = arith.constant 1 : index
          %10 = arith.addi %8, %9 : index
          scf.for %arg8 = %8 to %10 step %c1_33 {
            %c0_43 = arith.constant 0 : index
            %c512_i32_44 = arith.constant 512 : i32
            %16 = arith.index_cast %c512_i32_44 : i32 to index
            %c1_45 = arith.constant 1 : index
            scf.for %arg9 = %c0_43 to %16 step %c1_45 {
              %c0_i32_49 = arith.constant 0 : i32
              %20 = arith.index_cast %c0_i32_49 : i32 to index
              %true = arith.constant true
              %c1_i32_50 = arith.constant 1 : i32
              %21 = arith.index_cast %c1_i32_50 : i32 to index
              %c0_51 = arith.constant 0 : index
              %22 = arith.cmpi sge, %20, %c0_51 : index
              %23 = arith.andi %true, %22 : i1
              %24 = arith.cmpi slt, %20, %21 : index
              %25 = arith.andi %23, %24 : i1
              %c512_i32_52 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_52 : i32 to index
              %c0_53 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg9, %c0_53 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %arg9, %26 : index
              %30 = arith.andi %28, %29 : i1
              scf.if %30 {
                %true_54 = arith.constant true
                %c4_i32_55 = arith.constant 4 : i32
                %31 = arith.index_cast %c4_i32_55 : i32 to index
                %c0_56 = arith.constant 0 : index
                %32 = arith.cmpi sge, %arg8, %c0_56 : index
                %33 = arith.andi %true_54, %32 : i1
                %34 = arith.cmpi slt, %arg8, %31 : index
                %35 = arith.andi %33, %34 : i1
                %c4_i32_57 = arith.constant 4 : i32
                %36 = arith.index_cast %c4_i32_57 : i32 to index
                %c0_58 = arith.constant 0 : index
                %37 = arith.cmpi sge, %arg5, %c0_58 : index
                %38 = arith.andi %35, %37 : i1
                %39 = arith.cmpi slt, %arg5, %36 : index
                %40 = arith.andi %38, %39 : i1
                %c512_i32_59 = arith.constant 512 : i32
                %41 = arith.index_cast %c512_i32_59 : i32 to index
                %c0_60 = arith.constant 0 : index
                %42 = arith.cmpi sge, %arg9, %c0_60 : index
                %43 = arith.andi %40, %42 : i1
                %44 = arith.cmpi slt, %arg9, %41 : index
                %45 = arith.andi %43, %44 : i1
                %46 = scf.if %45 -> (f32) {
                  %47 = memref.load %arg0[%arg8, %arg5, %arg9] : memref<4x4x512xf32>
                  scf.yield %47 : f32
                } else {
                  %cst_61 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_61 : f32
                }
                memref.store %46, %alloca_4[%20, %arg9] : memref<1x512xf32>
              }
            }
            %c0_i32_46 = arith.constant 0 : i32
            %17 = arith.index_cast %c0_i32_46 : i32 to index
            %c1_i32_47 = arith.constant 1 : i32
            %18 = arith.index_cast %c1_i32_47 : i32 to index
            %c1_48 = arith.constant 1 : index
            %19 = arith.addi %17, %18 : index
            scf.for %arg9 = %17 to %19 step %c1_48 {
              %c0_i32_49 = arith.constant 0 : i32
              %20 = arith.index_cast %c0_i32_49 : i32 to index
              %c512_i32_50 = arith.constant 512 : i32
              %21 = arith.index_cast %c512_i32_50 : i32 to index
              %c1_51 = arith.constant 1 : index
              %22 = arith.addi %20, %21 : index
              scf.parallel (%arg10) = (%20) to (%22) step (%c1_51) {
                %23 = memref.load %alloca_1[%arg10] : memref<512xf32>
                %c0_i32_52 = arith.constant 0 : i32
                %24 = arith.index_cast %c0_i32_52 : i32 to index
                %25 = memref.load %alloca_4[%24, %arg10] : memref<1x512xf32>
                %26 = arith.addf %23, %25 : f32
                memref.store %26, %alloca_1[%arg10] : memref<512xf32>
                scf.reduce 
              }
            }
          }
          %c0_i32_34 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_34 : i32 to index
          %c512_i32_35 = arith.constant 512 : i32
          %12 = arith.index_cast %c512_i32_35 : i32 to index
          %c1_36 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg8) = (%11) to (%13) step (%c1_36) {
            %16 = memref.load %alloca_0[%arg8] : memref<512xf32>
            %17 = memref.load %alloca_1[%arg8] : memref<512xf32>
            %18 = memref.load %alloca_2[%arg8] : memref<512xf32>
            %19 = arith.mulf %17, %18 : f32
            %20 = arith.addf %16, %19 : f32
            memref.store %20, %alloca_0[%arg8] : memref<512xf32>
            %21 = memref.load %alloca[%arg8] : memref<512xf32>
            %22 = memref.load %alloca_1[%arg8] : memref<512xf32>
            %23 = memref.load %alloca_3[%arg8] : memref<512xf32>
            %24 = arith.mulf %22, %23 : f32
            %25 = arith.addf %21, %24 : f32
            memref.store %25, %alloca[%arg8] : memref<512xf32>
            scf.reduce 
          }
          %c0_37 = arith.constant 0 : index
          %c512_i32_38 = arith.constant 512 : i32
          %14 = arith.index_cast %c512_i32_38 : i32 to index
          %c1_39 = arith.constant 1 : index
          scf.for %arg8 = %c0_37 to %14 step %c1_39 {
            %true = arith.constant true
            %c4_i32_43 = arith.constant 4 : i32
            %16 = arith.index_cast %c4_i32_43 : i32 to index
            %c0_44 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg5, %c0_44 : index
            %18 = arith.andi %true, %17 : i1
            %19 = arith.cmpi slt, %arg5, %16 : index
            %20 = arith.andi %18, %19 : i1
            %c512_i32_45 = arith.constant 512 : i32
            %21 = arith.index_cast %c512_i32_45 : i32 to index
            %c0_46 = arith.constant 0 : index
            %22 = arith.cmpi sge, %arg8, %c0_46 : index
            %23 = arith.andi %20, %22 : i1
            %24 = arith.cmpi slt, %arg8, %21 : index
            %25 = arith.andi %23, %24 : i1
            scf.if %25 {
              %true_47 = arith.constant true
              %c512_i32_48 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_48 : i32 to index
              %c0_49 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg8, %c0_49 : index
              %28 = arith.andi %true_47, %27 : i1
              %29 = arith.cmpi slt, %arg8, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f32) {
                %32 = memref.load %alloca[%arg8] : memref<512xf32>
                scf.yield %32 : f32
              } else {
                %cst_50 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_50 : f32
              }
              memref.store %31, %arg4[%arg5, %arg8] : memref<4x512xf32>
            }
          }
          %c0_40 = arith.constant 0 : index
          %c512_i32_41 = arith.constant 512 : i32
          %15 = arith.index_cast %c512_i32_41 : i32 to index
          %c1_42 = arith.constant 1 : index
          scf.for %arg8 = %c0_40 to %15 step %c1_42 {
            %true = arith.constant true
            %c4_i32_43 = arith.constant 4 : i32
            %16 = arith.index_cast %c4_i32_43 : i32 to index
            %c0_44 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg5, %c0_44 : index
            %18 = arith.andi %true, %17 : i1
            %19 = arith.cmpi slt, %arg5, %16 : index
            %20 = arith.andi %18, %19 : i1
            %c512_i32_45 = arith.constant 512 : i32
            %21 = arith.index_cast %c512_i32_45 : i32 to index
            %c0_46 = arith.constant 0 : index
            %22 = arith.cmpi sge, %arg8, %c0_46 : index
            %23 = arith.andi %20, %22 : i1
            %24 = arith.cmpi slt, %arg8, %21 : index
            %25 = arith.andi %23, %24 : i1
            scf.if %25 {
              %true_47 = arith.constant true
              %c512_i32_48 = arith.constant 512 : i32
              %26 = arith.index_cast %c512_i32_48 : i32 to index
              %c0_49 = arith.constant 0 : index
              %27 = arith.cmpi sge, %arg8, %c0_49 : index
              %28 = arith.andi %true_47, %27 : i1
              %29 = arith.cmpi slt, %arg8, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (f32) {
                %32 = memref.load %alloca_0[%arg8] : memref<512xf32>
                scf.yield %32 : f32
              } else {
                %cst_50 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_50 : f32
              }
              memref.store %31, %arg3[%arg5, %arg8] : memref<4x512xf32>
            }
          }
        }
      }
    }
    return
  }
}
