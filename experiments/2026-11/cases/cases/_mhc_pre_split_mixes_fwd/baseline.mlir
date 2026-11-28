module {
  func.func @tilelang_entry(%arg0: memref<?x24xf32>, %arg1: memref<3xf32>, %arg2: memref<24xf32>, %arg3: memref<?x4xf32>, %arg4: memref<?x4xf32>, %arg5: memref<?x16xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<2x16xf32>
    %alloca_0 = memref.alloca() : memref<2x4xf32>
    %alloca_1 = memref.alloca() : memref<2x4xf32>
    %alloca_2 = memref.alloca() : memref<2x24xf32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x24xf32>
    %c0_3 = arith.constant 0 : index
    %0 = arith.index_cast %dim : index to i32
    %c1_i32 = arith.constant 1 : i32
    %1 = arith.addi %0, %c1_i32 : i32
    %c2_i32 = arith.constant 2 : i32
    %2 = arith.floordivsi %1, %c2_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg6 = %c0_3 to %3 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_4 = arith.constant 0 : index
      %c1_i32_5 = arith.constant 1 : i32
      %4 = arith.index_cast %c1_i32_5 : i32 to index
      %c1_6 = arith.constant 1 : index
      scf.for %arg7 = %c0_4 to %4 step %c1_6 {
        %c0_7 = arith.constant 0 : index
        %c1_i32_8 = arith.constant 1 : i32
        %5 = arith.index_cast %c1_i32_8 : i32 to index
        %c1_9 = arith.constant 1 : index
        scf.for %arg8 = %c0_7 to %5 step %c1_9 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<2x24xf32>)
          %cst_10 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_10 : f32) outs(%alloca_1 : memref<2x4xf32>)
          %cst_11 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_11 : f32) outs(%alloca_0 : memref<2x4xf32>)
          %cst_12 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_12 : f32) outs(%alloca : memref<2x16xf32>)
          %c0_13 = arith.constant 0 : index
          %c2_i32_14 = arith.constant 2 : i32
          %6 = arith.index_cast %c2_i32_14 : i32 to index
          %c1_15 = arith.constant 1 : index
          scf.for %arg9 = %c0_13 to %6 step %c1_15 {
            %c0_34 = arith.constant 0 : index
            %c24_i32 = arith.constant 24 : i32
            %19 = arith.index_cast %c24_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            scf.for %arg10 = %c0_34 to %19 step %c1_35 {
              %20 = arith.index_cast %arg6 : index to i32
              %c2_i32_36 = arith.constant 2 : i32
              %21 = arith.muli %20, %c2_i32_36 : i32
              %22 = arith.index_cast %21 : i32 to index
              %23 = arith.addi %arg9, %22 : index
              %true = arith.constant true
              %c2_i32_37 = arith.constant 2 : i32
              %24 = arith.index_cast %c2_i32_37 : i32 to index
              %c0_38 = arith.constant 0 : index
              %25 = arith.cmpi sge, %arg9, %c0_38 : index
              %26 = arith.andi %true, %25 : i1
              %27 = arith.cmpi slt, %arg9, %24 : index
              %28 = arith.andi %26, %27 : i1
              %c24_i32_39 = arith.constant 24 : i32
              %29 = arith.index_cast %c24_i32_39 : i32 to index
              %c0_40 = arith.constant 0 : index
              %30 = arith.cmpi sge, %arg10, %c0_40 : index
              %31 = arith.andi %28, %30 : i1
              %32 = arith.cmpi slt, %arg10, %29 : index
              %33 = arith.andi %31, %32 : i1
              scf.if %33 {
                %true_41 = arith.constant true
                %c0_42 = arith.constant 0 : index
                %34 = arith.cmpi sge, %23, %c0_42 : index
                %35 = arith.andi %true_41, %34 : i1
                %36 = arith.cmpi slt, %23, %dim : index
                %37 = arith.andi %35, %36 : i1
                %c24_i32_43 = arith.constant 24 : i32
                %38 = arith.index_cast %c24_i32_43 : i32 to index
                %c0_44 = arith.constant 0 : index
                %39 = arith.cmpi sge, %arg10, %c0_44 : index
                %40 = arith.andi %37, %39 : i1
                %41 = arith.cmpi slt, %arg10, %38 : index
                %42 = arith.andi %40, %41 : i1
                %43 = scf.if %42 -> (f32) {
                  %44 = memref.load %arg0[%23, %arg10] : memref<?x24xf32>
                  scf.yield %44 : f32
                } else {
                  %cst_45 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_45 : f32
                }
                memref.store %43, %alloca_2[%arg9, %arg10] : memref<2x24xf32>
              }
            }
          }
          %c0_i32_16 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_16 : i32 to index
          %c2_i32_17 = arith.constant 2 : i32
          %8 = arith.index_cast %c2_i32_17 : i32 to index
          %c1_18 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.parallel (%arg9) = (%7) to (%9) step (%c1_18) {
            %c0_i32_34 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_34 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %20 = arith.index_cast %c4_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            %21 = arith.addi %19, %20 : index
            scf.parallel (%arg10) = (%19) to (%21) step (%c1_35) {
              %22 = memref.load %alloca_2[%arg9, %arg10] : memref<2x24xf32>
              %c0_i32_36 = arith.constant 0 : i32
              %23 = arith.index_cast %c0_i32_36 : i32 to index
              %24 = memref.load %arg1[%23] : memref<3xf32>
              %25 = arith.mulf %22, %24 : f32
              %26 = memref.load %arg2[%arg10] : memref<24xf32>
              %27 = arith.addf %25, %26 : f32
              %cst_37 = arith.constant 0.000000e+00 : f32
              %cst_38 = arith.constant 1.000000e+00 : f32
              %28 = arith.subf %cst_37, %27 : f32
              %29 = math.exp %28 : f32
              %30 = arith.addf %cst_38, %29 : f32
              %31 = arith.divf %cst_38, %30 : f32
              %cst_39 = arith.constant 9.99999997E-7 : f32
              %32 = arith.addf %31, %cst_39 : f32
              memref.store %32, %alloca_1[%arg9, %arg10] : memref<2x4xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_19 = arith.constant 0 : i32
          %10 = arith.index_cast %c0_i32_19 : i32 to index
          %c2_i32_20 = arith.constant 2 : i32
          %11 = arith.index_cast %c2_i32_20 : i32 to index
          %c1_21 = arith.constant 1 : index
          %12 = arith.addi %10, %11 : index
          scf.parallel (%arg9) = (%10) to (%12) step (%c1_21) {
            %c0_i32_34 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_34 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %20 = arith.index_cast %c4_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            %21 = arith.addi %19, %20 : index
            scf.parallel (%arg10) = (%19) to (%21) step (%c1_35) {
              %22 = arith.index_cast %arg10 : index to i32
              %c4_i32_36 = arith.constant 4 : i32
              %23 = arith.addi %22, %c4_i32_36 : i32
              %24 = arith.index_cast %23 : i32 to index
              %25 = memref.load %alloca_2[%arg9, %24] : memref<2x24xf32>
              %c1_i32_37 = arith.constant 1 : i32
              %26 = arith.index_cast %c1_i32_37 : i32 to index
              %27 = memref.load %arg1[%26] : memref<3xf32>
              %28 = arith.mulf %25, %27 : f32
              %29 = arith.index_cast %arg10 : index to i32
              %c4_i32_38 = arith.constant 4 : i32
              %30 = arith.addi %29, %c4_i32_38 : i32
              %31 = arith.index_cast %30 : i32 to index
              %32 = memref.load %arg2[%31] : memref<24xf32>
              %33 = arith.addf %28, %32 : f32
              %cst_39 = arith.constant 0.000000e+00 : f32
              %cst_40 = arith.constant 1.000000e+00 : f32
              %34 = arith.subf %cst_39, %33 : f32
              %35 = math.exp %34 : f32
              %36 = arith.addf %cst_40, %35 : f32
              %37 = arith.divf %cst_40, %36 : f32
              %cst_41 = arith.constant 2.000000e+00 : f32
              %38 = arith.mulf %37, %cst_41 : f32
              memref.store %38, %alloca_0[%arg9, %arg10] : memref<2x4xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_i32_22 = arith.constant 0 : i32
          %13 = arith.index_cast %c0_i32_22 : i32 to index
          %c2_i32_23 = arith.constant 2 : i32
          %14 = arith.index_cast %c2_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          %15 = arith.addi %13, %14 : index
          scf.parallel (%arg9) = (%13) to (%15) step (%c1_24) {
            %c0_i32_34 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_34 : i32 to index
            %c16_i32 = arith.constant 16 : i32
            %20 = arith.index_cast %c16_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            %21 = arith.addi %19, %20 : index
            scf.parallel (%arg10) = (%19) to (%21) step (%c1_35) {
              %22 = arith.index_cast %arg10 : index to i32
              %c8_i32 = arith.constant 8 : i32
              %23 = arith.addi %22, %c8_i32 : i32
              %24 = arith.index_cast %23 : i32 to index
              %25 = memref.load %alloca_2[%arg9, %24] : memref<2x24xf32>
              %c2_i32_36 = arith.constant 2 : i32
              %26 = arith.index_cast %c2_i32_36 : i32 to index
              %27 = memref.load %arg1[%26] : memref<3xf32>
              %28 = arith.mulf %25, %27 : f32
              %29 = arith.index_cast %arg10 : index to i32
              %c8_i32_37 = arith.constant 8 : i32
              %30 = arith.addi %29, %c8_i32_37 : i32
              %31 = arith.index_cast %30 : i32 to index
              %32 = memref.load %arg2[%31] : memref<24xf32>
              %33 = arith.addf %28, %32 : f32
              memref.store %33, %alloca[%arg9, %arg10] : memref<2x16xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_25 = arith.constant 0 : index
          %c2_i32_26 = arith.constant 2 : i32
          %16 = arith.index_cast %c2_i32_26 : i32 to index
          %c1_27 = arith.constant 1 : index
          scf.for %arg9 = %c0_25 to %16 step %c1_27 {
            %c0_34 = arith.constant 0 : index
            %c4_i32 = arith.constant 4 : i32
            %19 = arith.index_cast %c4_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            scf.for %arg10 = %c0_34 to %19 step %c1_35 {
              %20 = arith.index_cast %arg6 : index to i32
              %c2_i32_36 = arith.constant 2 : i32
              %21 = arith.muli %20, %c2_i32_36 : i32
              %22 = arith.index_cast %21 : i32 to index
              %23 = arith.addi %arg9, %22 : index
              %true = arith.constant true
              %c0_37 = arith.constant 0 : index
              %24 = arith.cmpi sge, %23, %c0_37 : index
              %25 = arith.andi %true, %24 : i1
              %26 = arith.cmpi slt, %23, %dim : index
              %27 = arith.andi %25, %26 : i1
              %c4_i32_38 = arith.constant 4 : i32
              %28 = arith.index_cast %c4_i32_38 : i32 to index
              %c0_39 = arith.constant 0 : index
              %29 = arith.cmpi sge, %arg10, %c0_39 : index
              %30 = arith.andi %27, %29 : i1
              %31 = arith.cmpi slt, %arg10, %28 : index
              %32 = arith.andi %30, %31 : i1
              scf.if %32 {
                %true_40 = arith.constant true
                %c2_i32_41 = arith.constant 2 : i32
                %33 = arith.index_cast %c2_i32_41 : i32 to index
                %c0_42 = arith.constant 0 : index
                %34 = arith.cmpi sge, %arg9, %c0_42 : index
                %35 = arith.andi %true_40, %34 : i1
                %36 = arith.cmpi slt, %arg9, %33 : index
                %37 = arith.andi %35, %36 : i1
                %c4_i32_43 = arith.constant 4 : i32
                %38 = arith.index_cast %c4_i32_43 : i32 to index
                %c0_44 = arith.constant 0 : index
                %39 = arith.cmpi sge, %arg10, %c0_44 : index
                %40 = arith.andi %37, %39 : i1
                %41 = arith.cmpi slt, %arg10, %38 : index
                %42 = arith.andi %40, %41 : i1
                %43 = scf.if %42 -> (f32) {
                  %44 = memref.load %alloca_1[%arg9, %arg10] : memref<2x4xf32>
                  scf.yield %44 : f32
                } else {
                  %cst_45 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_45 : f32
                }
                memref.store %43, %arg3[%23, %arg10] : memref<?x4xf32>
              }
            }
          }
          %c0_28 = arith.constant 0 : index
          %c2_i32_29 = arith.constant 2 : i32
          %17 = arith.index_cast %c2_i32_29 : i32 to index
          %c1_30 = arith.constant 1 : index
          scf.for %arg9 = %c0_28 to %17 step %c1_30 {
            %c0_34 = arith.constant 0 : index
            %c4_i32 = arith.constant 4 : i32
            %19 = arith.index_cast %c4_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            scf.for %arg10 = %c0_34 to %19 step %c1_35 {
              %20 = arith.index_cast %arg6 : index to i32
              %c2_i32_36 = arith.constant 2 : i32
              %21 = arith.muli %20, %c2_i32_36 : i32
              %22 = arith.index_cast %21 : i32 to index
              %23 = arith.addi %arg9, %22 : index
              %true = arith.constant true
              %c0_37 = arith.constant 0 : index
              %24 = arith.cmpi sge, %23, %c0_37 : index
              %25 = arith.andi %true, %24 : i1
              %26 = arith.cmpi slt, %23, %dim : index
              %27 = arith.andi %25, %26 : i1
              %c4_i32_38 = arith.constant 4 : i32
              %28 = arith.index_cast %c4_i32_38 : i32 to index
              %c0_39 = arith.constant 0 : index
              %29 = arith.cmpi sge, %arg10, %c0_39 : index
              %30 = arith.andi %27, %29 : i1
              %31 = arith.cmpi slt, %arg10, %28 : index
              %32 = arith.andi %30, %31 : i1
              scf.if %32 {
                %true_40 = arith.constant true
                %c2_i32_41 = arith.constant 2 : i32
                %33 = arith.index_cast %c2_i32_41 : i32 to index
                %c0_42 = arith.constant 0 : index
                %34 = arith.cmpi sge, %arg9, %c0_42 : index
                %35 = arith.andi %true_40, %34 : i1
                %36 = arith.cmpi slt, %arg9, %33 : index
                %37 = arith.andi %35, %36 : i1
                %c4_i32_43 = arith.constant 4 : i32
                %38 = arith.index_cast %c4_i32_43 : i32 to index
                %c0_44 = arith.constant 0 : index
                %39 = arith.cmpi sge, %arg10, %c0_44 : index
                %40 = arith.andi %37, %39 : i1
                %41 = arith.cmpi slt, %arg10, %38 : index
                %42 = arith.andi %40, %41 : i1
                %43 = scf.if %42 -> (f32) {
                  %44 = memref.load %alloca_0[%arg9, %arg10] : memref<2x4xf32>
                  scf.yield %44 : f32
                } else {
                  %cst_45 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_45 : f32
                }
                memref.store %43, %arg4[%23, %arg10] : memref<?x4xf32>
              }
            }
          }
          %c0_31 = arith.constant 0 : index
          %c2_i32_32 = arith.constant 2 : i32
          %18 = arith.index_cast %c2_i32_32 : i32 to index
          %c1_33 = arith.constant 1 : index
          scf.for %arg9 = %c0_31 to %18 step %c1_33 {
            %c0_34 = arith.constant 0 : index
            %c16_i32 = arith.constant 16 : i32
            %19 = arith.index_cast %c16_i32 : i32 to index
            %c1_35 = arith.constant 1 : index
            scf.for %arg10 = %c0_34 to %19 step %c1_35 {
              %20 = arith.index_cast %arg6 : index to i32
              %c2_i32_36 = arith.constant 2 : i32
              %21 = arith.muli %20, %c2_i32_36 : i32
              %22 = arith.index_cast %21 : i32 to index
              %23 = arith.addi %arg9, %22 : index
              %true = arith.constant true
              %c0_37 = arith.constant 0 : index
              %24 = arith.cmpi sge, %23, %c0_37 : index
              %25 = arith.andi %true, %24 : i1
              %26 = arith.cmpi slt, %23, %dim : index
              %27 = arith.andi %25, %26 : i1
              %c16_i32_38 = arith.constant 16 : i32
              %28 = arith.index_cast %c16_i32_38 : i32 to index
              %c0_39 = arith.constant 0 : index
              %29 = arith.cmpi sge, %arg10, %c0_39 : index
              %30 = arith.andi %27, %29 : i1
              %31 = arith.cmpi slt, %arg10, %28 : index
              %32 = arith.andi %30, %31 : i1
              scf.if %32 {
                %true_40 = arith.constant true
                %c2_i32_41 = arith.constant 2 : i32
                %33 = arith.index_cast %c2_i32_41 : i32 to index
                %c0_42 = arith.constant 0 : index
                %34 = arith.cmpi sge, %arg9, %c0_42 : index
                %35 = arith.andi %true_40, %34 : i1
                %36 = arith.cmpi slt, %arg9, %33 : index
                %37 = arith.andi %35, %36 : i1
                %c16_i32_43 = arith.constant 16 : i32
                %38 = arith.index_cast %c16_i32_43 : i32 to index
                %c0_44 = arith.constant 0 : index
                %39 = arith.cmpi sge, %arg10, %c0_44 : index
                %40 = arith.andi %37, %39 : i1
                %41 = arith.cmpi slt, %arg10, %38 : index
                %42 = arith.andi %40, %41 : i1
                %43 = scf.if %42 -> (f32) {
                  %44 = memref.load %alloca[%arg9, %arg10] : memref<2x16xf32>
                  scf.yield %44 : f32
                } else {
                  %cst_45 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_45 : f32
                }
                memref.store %43, %arg5[%23, %arg10] : memref<?x16xf32>
              }
            }
          }
        }
      }
    }
    return
  }
}
