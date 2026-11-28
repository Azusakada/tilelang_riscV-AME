module {
  func.func @tilelang_entry(%arg0: memref<4x2x16xf32>, %arg1: memref<4x1x16xf32>, %arg2: memref<4x1x16xf32>, %arg3: memref<4x2x16xf32>, %arg4: memref<4x1x2xi32>, %arg5: memref<4x1xi32>, %arg6: memref<2xi32>, %arg7: memref<4x2xi32>) attributes {llvm.emit_c_interface} {
    %cst = arith.constant 0xFF800000 : f32
    %c16 = arith.constant 16 : index
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %cst_0 = arith.constant 0.360673755 : f32
    %c2_i32 = arith.constant 2 : i32
    %cst_1 = arith.constant 0.000000e+00 : f32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c4_i32 = arith.constant 4 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<2xf32>
    %alloca_4 = memref.alloca() : memref<2xf32>
    %alloca_5 = memref.alloca() : memref<2xf32>
    %alloca_6 = memref.alloca() : memref<2x16xf32>
    %alloca_7 = memref.alloca() : memref<2x2xf32>
    %alloca_8 = memref.alloca() : memref<2x2xf32>
    %alloca_9 = memref.alloca() : memref<2x16xf32>
    %alloca_10 = memref.alloca() : memref<2x16xf32>
    %alloca_11 = memref.alloca() : memref<2x16xf32>
    %alloca_12 = memref.alloca() : memref<2x16xf32>
    scf.for %arg8 = %c0 to %c4 step %c1 {
      linalg.fill ins(%cst_1 : f32) outs(%alloca_12 : memref<2x16xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_11 : memref<2x16xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_10 : memref<2x16xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_9 : memref<2x16xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_8 : memref<2x2xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_7 : memref<2x2xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_6 : memref<2x16xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_5 : memref<2xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_4 : memref<2xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_3 : memref<2xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_2 : memref<2xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca : memref<2xf32>)
      %0 = memref.load %arg7[%arg8, %c0] : memref<4x2xi32>
      %1 = memref.load %arg7[%arg8, %c1] : memref<4x2xi32>
      %2 = arith.cmpi sge, %0, %c0_i32 : i32
      %3 = arith.cmpi slt, %0, %c2_i32 : i32
      %4 = arith.andi %2, %3 : i1
      %5 = scf.if %4 -> (i32) {
        %16 = arith.index_cast %0 : i32 to index
        %17 = memref.load %arg6[%16] : memref<2xi32>
        scf.yield %17 : i32
      } else {
        scf.yield %c0_i32 : i32
      }
      %6 = arith.addi %5, %1 : i32
      %7 = arith.cmpi sge, %6, %c0_i32 : i32
      %8 = arith.cmpi slt, %6, %c4_i32 : i32
      %9 = arith.andi %7, %8 : i1
      %10 = scf.if %9 -> (i32) {
        %16 = arith.index_cast %6 : i32 to index
        %17 = memref.load %arg5[%16, %c0] : memref<4x1xi32>
        scf.yield %17 : i32
      } else {
        scf.yield %c0_i32 : i32
      }
      %11 = arith.index_cast %6 : i32 to index
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.for %arg10 = %c0 to %c16 step %c1 {
          %16 = arith.cmpi sge, %11, %c0 : index
          %17 = arith.cmpi slt, %11, %c4 : index
          %18 = arith.andi %16, %17 : i1
          %19 = scf.if %18 -> (f32) {
            %20 = memref.load %arg0[%11, %arg9, %arg10] : memref<4x2x16xf32>
            scf.yield %20 : f32
          } else {
            scf.yield %cst_1 : f32
          }
          memref.store %19, %alloca_12[%arg9, %arg10] : memref<2x16xf32>
        }
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.for %arg10 = %c0 to %c16 step %c1 {
          memref.store %cst_1, %alloca_6[%arg9, %arg10] : memref<2x16xf32>
        }
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        memref.store %cst_1, %alloca[%arg9] : memref<2xf32>
      }
      scf.for %arg9 = %c0 to %c2 step %c1 {
        memref.store %cst, %alloca_5[%arg9] : memref<2xf32>
      }
      %12 = arith.index_cast %10 : i32 to index
      scf.for %arg9 = %c0 to %12 step %c1 {
        %16 = arith.index_cast %arg9 : index to i32
        %17 = arith.cmpi slt, %16, %c2_i32 : i32
        %18 = arith.andi %17, %7 : i1
        %19 = arith.andi %18, %8 : i1
        %20 = scf.if %19 -> (i32) {
          %25 = memref.load %arg4[%11, %c0, %arg9] : memref<4x1x2xi32>
          scf.yield %25 : i32
        } else {
          scf.yield %c0_i32 : i32
        }
        %21 = arith.muli %20, %c2_i32 : i32
        %22 = arith.cmpi sle, %21, %1 : i32
        %23 = arith.cmpi sge, %21, %c0_i32 : i32
        %24 = arith.andi %22, %23 : i1
        scf.if %24 {
          %25 = arith.cmpi slt, %21, %1 : i32
          scf.if %25 {
            %48 = arith.addi %5, %21 : i32
            %49 = arith.index_cast %48 : i32 to index
            scf.for %arg10 = %c0 to %c2 step %c1 {
              %50 = arith.addi %arg10, %49 : index
              scf.for %arg11 = %c0 to %c16 step %c1 {
                %51 = arith.cmpi sge, %50, %c0 : index
                %52 = arith.cmpi slt, %50, %c4 : index
                %53 = arith.andi %51, %52 : i1
                %54 = scf.if %53 -> (f32) {
                  %55 = memref.load %arg1[%50, %c0, %arg11] : memref<4x1x16xf32>
                  scf.yield %55 : f32
                } else {
                  scf.yield %cst_1 : f32
                }
                memref.store %54, %alloca_11[%arg10, %arg11] : memref<2x16xf32>
              }
            }
            scf.for %arg10 = %c0 to %c2 step %c1 {
              %50 = arith.addi %arg10, %49 : index
              scf.for %arg11 = %c0 to %c16 step %c1 {
                %51 = arith.cmpi sge, %50, %c0 : index
                %52 = arith.cmpi slt, %50, %c4 : index
                %53 = arith.andi %51, %52 : i1
                %54 = scf.if %53 -> (f32) {
                  %55 = memref.load %arg2[%50, %c0, %arg11] : memref<4x1x16xf32>
                  scf.yield %55 : f32
                } else {
                  scf.yield %cst_1 : f32
                }
                memref.store %54, %alloca_10[%arg10, %arg11] : memref<2x16xf32>
              }
            }
          } else {
            scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
              %48 = arith.index_cast %arg10 : index to i32
              %49 = arith.addi %21, %48 : i32
              %50 = arith.cmpi sle, %49, %1 : i32
              scf.if %50 {
                %51 = arith.addi %5, %21 : i32
                %52 = arith.addi %51, %48 : i32
                %53 = arith.cmpi sge, %52, %c0_i32 : i32
                %54 = arith.cmpi slt, %52, %c4_i32 : i32
                %55 = arith.andi %53, %54 : i1
                %56 = scf.if %55 -> (f32) {
                  %58 = arith.index_cast %52 : i32 to index
                  %59 = memref.load %arg1[%58, %c0, %arg11] : memref<4x1x16xf32>
                  scf.yield %59 : f32
                } else {
                  scf.yield %cst_1 : f32
                }
                memref.store %56, %alloca_11[%arg10, %arg11] : memref<2x16xf32>
                %57 = scf.if %55 -> (f32) {
                  %58 = arith.index_cast %52 : i32 to index
                  %59 = memref.load %arg2[%58, %c0, %arg11] : memref<4x1x16xf32>
                  scf.yield %59 : f32
                } else {
                  scf.yield %cst_1 : f32
                }
                memref.store %57, %alloca_10[%arg10, %arg11] : memref<2x16xf32>
              } else {
                memref.store %cst_1, %alloca_11[%arg10, %arg11] : memref<2x16xf32>
                memref.store %cst_1, %alloca_10[%arg10, %arg11] : memref<2x16xf32>
              }
              scf.reduce 
            }
          }
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c2) step (%c1, %c1) {
            %48 = arith.index_cast %arg11 : index to i32
            %49 = arith.addi %21, %48 : i32
            %50 = arith.cmpi sle, %49, %1 : i32
            %51 = arith.select %50, %cst_1, %cst : f32
            memref.store %51, %alloca_8[%arg10, %arg11] : memref<2x2xf32>
            scf.reduce 
          }
          linalg.matmul_transpose_b ins(%alloca_12, %alloca_11 : memref<2x16xf32>, memref<2x16xf32>) outs(%alloca_8 : memref<2x2xf32>)
          memref.copy %alloca_5, %alloca_4 : memref<2xf32> to memref<2xf32>
          scf.for %arg10 = %c0 to %c2 step %c1 {
            memref.store %cst, %alloca_5[%arg10] : memref<2xf32>
          }
          %26 = memref.load %alloca_5[%c0] : memref<2xf32>
          %27 = memref.load %alloca_8[%c0, %c0] : memref<2x2xf32>
          %28 = arith.cmpf ogt, %26, %27 : f32
          %29 = arith.select %28, %26, %27 : f32
          %30 = memref.load %alloca_8[%c0, %c1] : memref<2x2xf32>
          %31 = arith.cmpf ogt, %29, %30 : f32
          %32 = arith.select %31, %29, %30 : f32
          memref.store %32, %alloca_5[%c0] : memref<2xf32>
          %33 = memref.load %alloca_5[%c1] : memref<2xf32>
          %34 = memref.load %alloca_8[%c1, %c0] : memref<2x2xf32>
          %35 = arith.cmpf ogt, %33, %34 : f32
          %36 = arith.select %35, %33, %34 : f32
          %37 = memref.load %alloca_8[%c1, %c1] : memref<2x2xf32>
          %38 = arith.cmpf ogt, %36, %37 : f32
          %39 = arith.select %38, %36, %37 : f32
          memref.store %39, %alloca_5[%c1] : memref<2xf32>
          scf.parallel (%arg10) = (%c0) to (%c2) step (%c1) {
            %48 = memref.load %alloca_4[%arg10] : memref<2xf32>
            %49 = arith.mulf %48, %cst_0 : f32
            %50 = memref.load %alloca_5[%arg10] : memref<2xf32>
            %51 = arith.mulf %50, %cst_0 : f32
            %52 = arith.subf %49, %51 : f32
            %53 = math.exp2 %52 : f32
            memref.store %53, %alloca_3[%arg10] : memref<2xf32>
            scf.reduce 
          }
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c2) step (%c1, %c1) {
            %48 = memref.load %alloca_8[%arg10, %arg11] : memref<2x2xf32>
            %49 = arith.mulf %48, %cst_0 : f32
            %50 = memref.load %alloca_5[%arg10] : memref<2xf32>
            %51 = arith.mulf %50, %cst_0 : f32
            %52 = arith.subf %49, %51 : f32
            %53 = math.exp2 %52 : f32
            memref.store %53, %alloca_8[%arg10, %arg11] : memref<2x2xf32>
            scf.reduce 
          }
          %40 = memref.load %alloca_8[%c0, %c0] : memref<2x2xf32>
          %41 = arith.addf %40, %cst_1 : f32
          %42 = memref.load %alloca_8[%c0, %c1] : memref<2x2xf32>
          %43 = arith.addf %41, %42 : f32
          memref.store %43, %alloca_2[%c0] : memref<2xf32>
          %44 = memref.load %alloca_8[%c1, %c0] : memref<2x2xf32>
          %45 = arith.addf %44, %cst_1 : f32
          %46 = memref.load %alloca_8[%c1, %c1] : memref<2x2xf32>
          %47 = arith.addf %45, %46 : f32
          memref.store %47, %alloca_2[%c1] : memref<2xf32>
          scf.parallel (%arg10) = (%c0) to (%c2) step (%c1) {
            %48 = memref.load %alloca[%arg10] : memref<2xf32>
            %49 = memref.load %alloca_3[%arg10] : memref<2xf32>
            %50 = arith.mulf %48, %49 : f32
            %51 = memref.load %alloca_2[%arg10] : memref<2xf32>
            %52 = arith.addf %50, %51 : f32
            memref.store %52, %alloca[%arg10] : memref<2xf32>
            scf.reduce 
          }
          memref.copy %alloca_8, %alloca_7 : memref<2x2xf32> to memref<2x2xf32>
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
            %48 = memref.load %alloca_6[%arg10, %arg11] : memref<2x16xf32>
            %49 = memref.load %alloca_3[%arg10] : memref<2xf32>
            %50 = arith.mulf %48, %49 : f32
            memref.store %50, %alloca_6[%arg10, %arg11] : memref<2x16xf32>
            scf.reduce 
          }
          linalg.matmul ins(%alloca_7, %alloca_10 : memref<2x2xf32>, memref<2x16xf32>) outs(%alloca_6 : memref<2x16xf32>)
        }
      }
      scf.parallel (%arg9, %arg10) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
        %16 = memref.load %alloca[%arg9] : memref<2xf32>
        %17 = arith.cmpf oeq, %16, %cst_1 : f32
        %18 = scf.if %17 -> (f32) {
          scf.yield %cst_1 : f32
        } else {
          %19 = memref.load %alloca_6[%arg9, %arg10] : memref<2x16xf32>
          %20 = memref.load %alloca[%arg9] : memref<2xf32>
          %21 = arith.divf %19, %20 : f32
          scf.yield %21 : f32
        }
        memref.store %18, %alloca_6[%arg9, %arg10] : memref<2x16xf32>
        scf.reduce 
      }
      memref.copy %alloca_6, %alloca_9 : memref<2x16xf32> to memref<2x16xf32>
      %13 = arith.cmpi sge, %11, %c0 : index
      %14 = arith.cmpi slt, %11, %c4 : index
      %15 = arith.andi %13, %14 : i1
      scf.for %arg9 = %c0 to %c2 step %c1 {
        scf.for %arg10 = %c0 to %c16 step %c1 {
          scf.if %15 {
            %16 = memref.load %alloca_9[%arg9, %arg10] : memref<2x16xf32>
            memref.store %16, %arg3[%11, %arg9, %arg10] : memref<4x2x16xf32>
          }
        }
      }
    }
    return
  }
}

