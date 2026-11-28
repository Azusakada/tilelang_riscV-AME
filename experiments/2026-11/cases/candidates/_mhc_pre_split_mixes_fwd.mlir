module {
  func.func @tilelang_entry(%arg0: memref<?x24xf32>, %arg1: memref<3xf32>, %arg2: memref<24xf32>, %arg3: memref<?x4xf32>, %arg4: memref<?x4xf32>, %arg5: memref<?x16xf32>) attributes {llvm.emit_c_interface} {
    %c16 = arith.constant 16 : index
    %c4 = arith.constant 4 : index
    %c24 = arith.constant 24 : index
    %c2 = arith.constant 2 : index
    %c8_i32 = arith.constant 8 : i32
    %cst = arith.constant 2.000000e+00 : f32
    %cst_0 = arith.constant 9.99999997E-7 : f32
    %cst_1 = arith.constant 1.000000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_2 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c2_i32 = arith.constant 2 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<2x16xf32>
    %alloca_3 = memref.alloca() : memref<2x4xf32>
    %alloca_4 = memref.alloca() : memref<2x4xf32>
    %alloca_5 = memref.alloca() : memref<2x24xf32>
    %dim = memref.dim %arg0, %c0 : memref<?x24xf32>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c1_i32 : i32
    %2 = arith.floordivsi %1, %c2_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    scf.for %arg6 = %c0 to %3 step %c1 {
      linalg.fill ins(%cst_2 : f32) outs(%alloca_5 : memref<2x24xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_4 : memref<2x4xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca_3 : memref<2x4xf32>)
      linalg.fill ins(%cst_2 : f32) outs(%alloca : memref<2x16xf32>)
      %4 = arith.index_cast %arg6 : index to i32
      %5 = arith.muli %4, %c2_i32 : i32
      %6 = arith.index_cast %5 : i32 to index
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %7 = arith.addi %arg7, %6 : index
        scf.for %arg8 = %c0 to %c24 step %c1 {
          %8 = arith.cmpi slt, %7, %dim : index
          %9 = scf.if %8 -> (f32) {
            %10 = memref.load %arg0[%7, %arg8] : memref<?x24xf32>
            scf.yield %10 : f32
          } else {
            scf.yield %cst_2 : f32
          }
          memref.store %9, %alloca_5[%arg7, %arg8] : memref<2x24xf32>
        }
      }
      scf.parallel (%arg7, %arg8) = (%c0, %c0) to (%c2, %c4) step (%c1, %c1) {
        %7 = memref.load %alloca_5[%arg7, %arg8] : memref<2x24xf32>
        %8 = memref.load %arg1[%c0] : memref<3xf32>
        %9 = arith.mulf %7, %8 : f32
        %10 = memref.load %arg2[%arg8] : memref<24xf32>
        %11 = arith.addf %9, %10 : f32
        %12 = arith.subf %cst_2, %11 : f32
        %13 = math.exp %12 : f32
        %14 = arith.addf %13, %cst_1 : f32
        %15 = arith.divf %cst_1, %14 : f32
        %16 = arith.addf %15, %cst_0 : f32
        memref.store %16, %alloca_4[%arg7, %arg8] : memref<2x4xf32>
        scf.reduce 
      }
      scf.parallel (%arg7, %arg8) = (%c0, %c0) to (%c2, %c4) step (%c1, %c1) {
        %7 = arith.index_cast %arg8 : index to i32
        %8 = arith.addi %7, %c4_i32 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %alloca_5[%arg7, %9] : memref<2x24xf32>
        %11 = memref.load %arg1[%c1] : memref<3xf32>
        %12 = arith.mulf %10, %11 : f32
        %13 = memref.load %arg2[%9] : memref<24xf32>
        %14 = arith.addf %12, %13 : f32
        %15 = arith.subf %cst_2, %14 : f32
        %16 = math.exp %15 : f32
        %17 = arith.addf %16, %cst_1 : f32
        %18 = arith.divf %cst_1, %17 : f32
        %19 = arith.mulf %18, %cst : f32
        memref.store %19, %alloca_3[%arg7, %arg8] : memref<2x4xf32>
        scf.reduce 
      }
      scf.parallel (%arg7, %arg8) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
        %7 = arith.index_cast %arg8 : index to i32
        %8 = arith.addi %7, %c8_i32 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %alloca_5[%arg7, %9] : memref<2x24xf32>
        %11 = memref.load %arg1[%c2] : memref<3xf32>
        %12 = arith.mulf %10, %11 : f32
        %13 = memref.load %arg2[%9] : memref<24xf32>
        %14 = arith.addf %12, %13 : f32
        memref.store %14, %alloca[%arg7, %arg8] : memref<2x16xf32>
        scf.reduce 
      }
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %7 = arith.addi %arg7, %6 : index
        %8 = arith.cmpi slt, %7, %dim : index
        scf.for %arg8 = %c0 to %c4 step %c1 {
          scf.if %8 {
            %9 = memref.load %alloca_4[%arg7, %arg8] : memref<2x4xf32>
            memref.store %9, %arg3[%7, %arg8] : memref<?x4xf32>
          }
        }
      }
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %7 = arith.addi %arg7, %6 : index
        %8 = arith.cmpi slt, %7, %dim : index
        scf.for %arg8 = %c0 to %c4 step %c1 {
          scf.if %8 {
            %9 = memref.load %alloca_3[%arg7, %arg8] : memref<2x4xf32>
            memref.store %9, %arg4[%7, %arg8] : memref<?x4xf32>
          }
        }
      }
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %7 = arith.addi %arg7, %6 : index
        %8 = arith.cmpi slt, %7, %dim : index
        scf.for %arg8 = %c0 to %c16 step %c1 {
          scf.if %8 {
            %9 = memref.load %alloca[%arg7, %arg8] : memref<2x16xf32>
            memref.store %9, %arg5[%7, %arg8] : memref<?x16xf32>
          }
        }
      }
    }
    return
  }
}

