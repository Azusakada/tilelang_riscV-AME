module {
  func.func @tilelang_entry(%arg0: memref<4x2x16xf32>, %arg1: memref<2x1x16xf32>, %arg2: memref<2x1x16xf32>, %arg3: memref<2xi32>, %arg4: memref<2xi32>, %arg5: memref<4x2xi32>, %arg6: memref<4x2x16xf32>, %arg7: memref<4x2xf32>) attributes {llvm.emit_c_interface} {
    %cst = arith.constant 0xFF800000 : f32
    %c16 = arith.constant 16 : index
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %cst_0 = arith.constant 1.44269502 : f32
    %cst_1 = arith.constant 0.360673755 : f32
    %c3_i32 = arith.constant 3 : i32
    %c2_i32 = arith.constant 2 : i32
    %c1_i32 = arith.constant 1 : i32
    %cst_2 = arith.constant 0.000000e+00 : f32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c4_i32 = arith.constant 4 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<2xf32>
    %alloca_4 = memref.alloca() : memref<2xf32>
    %alloca_5 = memref.alloca() : memref<2xf32>
    %alloca_6 = memref.alloca() : memref<2xf32>
    %alloca_7 = memref.alloca() : memref<2x2xf32>
    %alloca_8 = memref.alloca() : memref<2x2xf32>
    %alloca_9 = memref.alloca() : memref<2xf32>
    %alloca_10 = memref.alloca() : memref<2x16xf32>
    %alloca_11 = memref.alloca() : memref<2x16xf32>
    %alloca_12 = memref.alloca() : memref<2x16xf32>
    %alloca_13 = memref.alloca() : memref<2x16xf32>
    scf.for %arg8 = %c0 to %c4 step %c1 {
      linalg.fill ins(%cst_2 : f32) outs(%alloca_13 : memref<2x16xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_12 : memref<2x16xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_11 : memref<2x16xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_10 : memref<2x16xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_9 : memref<2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_8 : memref<2x2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_7 : memref<2x2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_6 : memref<2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_5 : memref<2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_4 : memref<2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_3 : memref<2xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca : memref<2xf32>)
      %0 = memref.load %arg5[%arg8, %c0] : memref<4x2xi32>
      %1 = memref.load %arg5[%arg8, %c1] : memref<4x2xi32>
      %2 = arith.cmpi sge, %0, %c0_i32 : i32
      %3 = arith.cmpi slt, %0, %c2_i32 : i32
      %4 = arith.andi %2, %3 : i1
      %5:2 = scf.if %4 -> (i32, i32) {
        %18 = arith.index_cast %0 : i32 to index
        %19 = memref.load %arg3[%18] : memref<2xi32>
        %20 = memref.load %arg4[%18] : memref<2xi32>
        scf.yield %19, %20 : i32, i32
      } else {
        scf.yield %c0_i32, %c0_i32 : i32, i32
      }
      %6 = arith.addi %5#0, %1 : i32
      %7 = arith.index_cast %6 : i32 to index
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.for %arg10 = %c0 to %c16 step %c1 {
          %18 = arith.cmpi sge, %7, %c0 : index
          %19 = arith.cmpi slt, %7, %c4 : index
          %20 = arith.andi %18, %19 : i1
          %21 = scf.if %20 -> (f32) {
            %22 = memref.load %arg0[%7, %arg9, %arg10] : memref<4x2x16xf32>
            scf.yield %22 : f32
          } else {
            scf.yield %cst_2 : f32
          }
          memref.store %21, %alloca_13[%arg9, %arg10] : memref<2x16xf32>
        }
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.for %arg10 = %c0 to %c16 step %c1 {
          memref.store %cst_2, %alloca_10[%arg9, %arg10] : memref<2x16xf32>
        }
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        memref.store %cst, %alloca_6[%arg9] : memref<2xf32>
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        memref.store %cst_2, %alloca[%arg9] : memref<2xf32>
      }
      %8 = arith.addi %1, %c3_i32 : i32
      %9 = arith.floordivsi %8, %c4_i32 : i32
      %10 = arith.index_cast %9 : i32 to index
      %11 = arith.addi %1, %c1_i32 : i32
      %12 = arith.floordivsi %11, %c2_i32 : i32
      scf.for %arg9 = %c0 to %10 step %c1 {
        scf.for %arg10 = %c0 to %c2 step %c1 {
          scf.for %arg11 = %c0 to %c16 step %c1 {
            memref.store %cst_2, %alloca_12[%arg10, %arg11] : memref<2x16xf32>
          }
        }
        scf.for %arg10 = %c0 to %c2 step %c1 {
          scf.for %arg11 = %c0 to %c16 step %c1 {
            memref.store %cst_2, %alloca_11[%arg10, %arg11] : memref<2x16xf32>
          }
        }
        %18 = arith.index_cast %arg9 : index to i32
        %19 = arith.muli %18, %c2_i32 : i32
        %20 = arith.subi %12, %19 : i32
        %21 = arith.cmpi sgt, %20, %c2_i32 : i32
        %22 = arith.select %21, %c2_i32, %20 : i32
        %23 = arith.index_cast %22 : i32 to index
        %24 = arith.addi %19, %5#1 : i32
        %25 = arith.index_cast %24 : i32 to index
        scf.for %arg10 = %c0 to %23 step %c1 {
          %42 = arith.addi %arg10, %25 : index
          %43 = arith.cmpi slt, %arg10, %c2 : index
          scf.for %arg11 = %c0 to %c16 step %c1 {
            scf.if %43 {
              %44 = arith.cmpi sge, %42, %c0 : index
              %45 = arith.cmpi slt, %42, %c2 : index
              %46 = arith.andi %44, %45 : i1
              %47 = scf.if %46 -> (f32) {
                %48 = memref.load %arg1[%42, %c0, %arg11] : memref<2x1x16xf32>
                scf.yield %48 : f32
              } else {
                scf.yield %cst_2 : f32
              }
              memref.store %47, %alloca_12[%arg10, %arg11] : memref<2x16xf32>
            }
          }
        }
        scf.for %arg10 = %c0 to %23 step %c1 {
          %42 = arith.addi %arg10, %25 : index
          %43 = arith.cmpi slt, %arg10, %c2 : index
          scf.for %arg11 = %c0 to %c16 step %c1 {
            scf.if %43 {
              %44 = arith.cmpi sge, %42, %c0 : index
              %45 = arith.cmpi slt, %42, %c2 : index
              %46 = arith.andi %44, %45 : i1
              %47 = scf.if %46 -> (f32) {
                %48 = memref.load %arg2[%42, %c0, %arg11] : memref<2x1x16xf32>
                scf.yield %48 : f32
              } else {
                scf.yield %cst_2 : f32
              }
              memref.store %47, %alloca_11[%arg10, %arg11] : memref<2x16xf32>
            }
          }
        }
        scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c2) step (%c1, %c1) {
          %42 = arith.index_cast %arg11 : index to i32
          %43 = arith.cmpi slt, %42, %20 : i32
          %44 = arith.select %43, %cst_2, %cst : f32
          memref.store %44, %alloca_8[%arg10, %arg11] : memref<2x2xf32>
          scf.reduce 
        }
        linalg.matmul_transpose_b ins(%alloca_13, %alloca_12 : memref<2x16xf32>, memref<2x16xf32>) outs(%alloca_8 : memref<2x2xf32>)
        memref.copy %alloca_6, %alloca_5 : memref<2xf32> to memref<2xf32>
        scf.for %arg10 = %c0 to %c2 step %c1 {
          memref.store %cst, %alloca_6[%arg10] : memref<2xf32>
        }
        %26 = memref.load %alloca_8[%c0, %c0] : memref<2x2xf32>
        %27 = memref.load %alloca_8[%c0, %c1] : memref<2x2xf32>
        %28 = arith.cmpf ogt, %26, %27 : f32
        %29 = arith.select %28, %26, %27 : f32
        memref.store %29, %alloca_6[%c0] : memref<2xf32>
        %30 = memref.load %alloca_8[%c1, %c0] : memref<2x2xf32>
        %31 = memref.load %alloca_8[%c1, %c1] : memref<2x2xf32>
        %32 = arith.cmpf ogt, %30, %31 : f32
        %33 = arith.select %32, %30, %31 : f32
        memref.store %33, %alloca_6[%c1] : memref<2xf32>
        scf.parallel (%arg10) = (%c0) to (%c2) step (%c1) {
          %42 = memref.load %alloca_6[%arg10] : memref<2xf32>
          %43 = arith.cmpf olt, %cst, %42 : f32
          %44 = scf.if %43 -> (f32) {
            %45 = memref.load %alloca_5[%arg10] : memref<2xf32>
            %46 = arith.mulf %45, %cst_1 : f32
            %47 = memref.load %alloca_6[%arg10] : memref<2xf32>
            %48 = arith.mulf %47, %cst_1 : f32
            %49 = arith.subf %46, %48 : f32
            %50 = math.exp2 %49 : f32
            scf.yield %50 : f32
          } else {
            scf.yield %cst_2 : f32
          }
          memref.store %44, %alloca_4[%arg10] : memref<2xf32>
          scf.reduce 
        }
        scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c2) step (%c1, %c1) {
          %42 = memref.load %alloca_8[%arg10, %arg11] : memref<2x2xf32>
          %43 = arith.cmpf olt, %cst, %42 : f32
          %44 = scf.if %43 -> (f32) {
            %45 = memref.load %alloca_8[%arg10, %arg11] : memref<2x2xf32>
            %46 = arith.mulf %45, %cst_1 : f32
            %47 = memref.load %alloca_6[%arg10] : memref<2xf32>
            %48 = arith.mulf %47, %cst_1 : f32
            %49 = arith.subf %46, %48 : f32
            %50 = math.exp2 %49 : f32
            scf.yield %50 : f32
          } else {
            scf.yield %cst_2 : f32
          }
          memref.store %44, %alloca_8[%arg10, %arg11] : memref<2x2xf32>
          scf.reduce 
        }
        scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
          %42 = memref.load %alloca_10[%arg10, %arg11] : memref<2x16xf32>
          %43 = memref.load %alloca_4[%arg10] : memref<2xf32>
          %44 = arith.mulf %42, %43 : f32
          memref.store %44, %alloca_10[%arg10, %arg11] : memref<2x16xf32>
          scf.reduce 
        }
        memref.copy %alloca_8, %alloca_7 : memref<2x2xf32> to memref<2x2xf32>
        linalg.matmul ins(%alloca_7, %alloca_11 : memref<2x2xf32>, memref<2x16xf32>) outs(%alloca_10 : memref<2x16xf32>)
        %34 = memref.load %alloca_8[%c0, %c0] : memref<2x2xf32>
        %35 = arith.addf %34, %cst_2 : f32
        %36 = memref.load %alloca_8[%c0, %c1] : memref<2x2xf32>
        %37 = arith.addf %35, %36 : f32
        memref.store %37, %alloca_3[%c0] : memref<2xf32>
        %38 = memref.load %alloca_8[%c1, %c0] : memref<2x2xf32>
        %39 = arith.addf %38, %cst_2 : f32
        %40 = memref.load %alloca_8[%c1, %c1] : memref<2x2xf32>
        %41 = arith.addf %39, %40 : f32
        memref.store %41, %alloca_3[%c1] : memref<2xf32>
        scf.parallel (%arg10) = (%c0) to (%c2) step (%c1) {
          %42 = memref.load %alloca[%arg10] : memref<2xf32>
          %43 = memref.load %alloca_4[%arg10] : memref<2xf32>
          %44 = arith.mulf %42, %43 : f32
          %45 = memref.load %alloca_3[%arg10] : memref<2xf32>
          %46 = arith.addf %44, %45 : f32
          memref.store %46, %alloca[%arg10] : memref<2xf32>
          scf.reduce 
        }
      }
      %13 = arith.cmpi sgt, %1, %c0_i32 : i32
      scf.parallel (%arg9, %arg10) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
        %18 = memref.load %alloca[%arg9] : memref<2xf32>
        %19 = arith.cmpf olt, %cst_2, %18 : f32
        %20 = arith.andi %13, %19 : i1
        scf.if %20 {
          %21 = memref.load %alloca_10[%arg9, %arg10] : memref<2x16xf32>
          %22 = memref.load %alloca[%arg9] : memref<2xf32>
          %23 = arith.divf %21, %22 : f32
          memref.store %23, %alloca_10[%arg9, %arg10] : memref<2x16xf32>
        }
        scf.reduce 
      }
      %14 = arith.cmpi eq, %12, %c0_i32 : i32
      scf.parallel (%arg9) = (%c0) to (%c2) step (%c1) {
        %18 = memref.load %alloca[%arg9] : memref<2xf32>
        %19 = arith.cmpf ole, %18, %cst_2 : f32
        %20 = arith.ori %14, %19 : i1
        scf.if %20 {
          memref.store %cst_2, %alloca_9[%arg9] : memref<2xf32>
        } else {
          %21 = memref.load %alloca_6[%arg9] : memref<2xf32>
          %22 = arith.mulf %21, %cst_1 : f32
          %23 = memref.load %alloca[%arg9] : memref<2xf32>
          %24 = math.log2 %23 : f32
          %25 = arith.addf %22, %24 : f32
          %26 = arith.divf %25, %cst_0 : f32
          memref.store %26, %alloca_9[%arg9] : memref<2xf32>
        }
        scf.reduce 
      }
      %15 = arith.cmpi sge, %7, %c0 : index
      %16 = arith.cmpi slt, %7, %c4 : index
      %17 = arith.andi %15, %16 : i1
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.for %arg10 = %c0 to %c16 step %c1 {
          scf.if %17 {
            %18 = memref.load %alloca_10[%arg9, %arg10] : memref<2x16xf32>
            memref.store %18, %arg6[%7, %arg9, %arg10] : memref<4x2x16xf32>
          }
        }
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.if %17 {
          %18 = memref.load %alloca_9[%arg9] : memref<2xf32>
          memref.store %18, %arg7[%7, %arg9] : memref<4x2xf32>
        }
      }
    }
    return
  }
}

