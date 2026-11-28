module {
  func.func @tilelang_entry(%arg0: memref<1x4x4xf32>, %arg1: memref<1x2x4xf32>, %arg2: memref<2xi32>, %arg3: memref<2x2xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<4xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg4 = %c0 to %0 step %c1 {
      %c0_i32_0 = arith.constant 0 : i32
      %c0_i32_1 = arith.constant 0 : i32
      %c0_2 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg5 = %c0_2 to %1 step %c1_3 {
        %c0_4 = arith.constant 0 : index
        %c1_i32_5 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_5 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg6 = %c0_4 to %2 step %c1_6 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca : memref<4xf32>)
          %c0_i32_7 = arith.constant 0 : i32
          %c0_8 = arith.constant 0 : index
          %c4_i32 = arith.constant 4 : i32
          %3 = arith.index_cast %c4_i32 : i32 to index
          %c1_9 = arith.constant 1 : index
          scf.for %arg7 = %c0_8 to %3 step %c1_9 {
            %10 = arith.sitofp %c0_i32_7 : i32 to f32
            memref.store %10, %alloca[%arg7] : memref<4xf32>
          }
          %c0_i32_10 = arith.constant 0 : i32
          %4 = arith.index_cast %c0_i32_10 : i32 to index
          %c2_i32_11 = arith.constant 2 : i32
          %5 = arith.index_cast %c2_i32_11 : i32 to index
          %c1_12 = arith.constant 1 : index
          %6 = arith.addi %4, %5 : index
          scf.for %arg7 = %4 to %6 step %c1_12 {
            %c0_i32_16 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_16 : i32 to index
            %c4_i32_17 = arith.constant 4 : i32
            %11 = arith.index_cast %c4_i32_17 : i32 to index
            %c1_18 = arith.constant 1 : index
            %12 = arith.addi %10, %11 : index
            scf.parallel (%arg8) = (%10) to (%12) step (%c1_18) {
              %13 = memref.load %alloca[%arg8] : memref<4xf32>
              %c0_i32_19 = arith.constant 0 : i32
              %14 = arith.index_cast %c0_i32_19 : i32 to index
              %15 = arith.index_cast %arg4 : index to i32
              %c2_i32_20 = arith.constant 2 : i32
              %16 = arith.muli %15, %c2_i32_20 : i32
              %17 = arith.index_cast %arg7 : index to i32
              %18 = arith.addi %16, %17 : i32
              %19 = arith.index_cast %18 : i32 to index
              %20 = memref.load %arg0[%14, %19, %arg8] : memref<1x4x4xf32>
              %21 = arith.addf %13, %20 : f32
              memref.store %21, %alloca[%arg8] : memref<4xf32>
              scf.reduce 
            }
          }
          %c0_i32_13 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_13 : i32 to index
          %c4_i32_14 = arith.constant 4 : i32
          %8 = arith.index_cast %c4_i32_14 : i32 to index
          %c1_15 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.parallel (%arg7) = (%7) to (%9) step (%c1_15) {
            %c0_i32_16 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_16 : i32 to index
            %11 = memref.load %alloca[%arg7] : memref<4xf32>
            %cst_17 = arith.constant 5.000000e-01 : f32
            %12 = arith.mulf %11, %cst_17 : f32
            memref.store %12, %arg1[%10, %arg4, %arg7] : memref<1x2x4xf32>
            scf.reduce 
          }
        }
      }
    }
    return
  }
}
