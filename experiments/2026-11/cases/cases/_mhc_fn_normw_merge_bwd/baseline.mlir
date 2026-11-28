module {
  func.func @tilelang_entry(%arg0: memref<4x256xf32>, %arg1: memref<256xf32>, %arg2: memref<4x256xf32>, %arg3: memref<4x256xf32>, %arg4: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<256xf32>
    %alloca_0 = memref.alloca() : memref<256xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg5 = %c0 to %0 step %c1 {
      %c0_2 = arith.constant 0 : index
      %c1_i32_3 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg6 = %c0_2 to %1 step %c1_4 {
        %cst = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<256xf32>)
        %cst_5 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_5 : f32) outs(%alloca : memref<256xf32>)
        %subview = memref.subview %arg1[0] [256] [1] : memref<256xf32> to memref<256xf32, strided<[1]>>
        %subview_6 = memref.subview %alloca_0[0] [256] [1] : memref<256xf32> to memref<256xf32, strided<[1]>>
        memref.copy %subview, %subview_6 : memref<256xf32, strided<[1]>> to memref<256xf32, strided<[1]>>
        %c0_i32_7 = arith.constant 0 : i32
        %c0_8 = arith.constant 0 : index
        %c256_i32 = arith.constant 256 : i32
        %2 = arith.index_cast %c256_i32 : i32 to index
        %c1_9 = arith.constant 1 : index
        scf.for %arg7 = %c0_8 to %2 step %c1_9 {
          %9 = arith.sitofp %c0_i32_7 : i32 to f32
          memref.store %9, %alloca[%arg7] : memref<256xf32>
        }
        %c0_i32_10 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_10 : i32 to index
        %c4_i32 = arith.constant 4 : i32
        %4 = arith.index_cast %c4_i32 : i32 to index
        %c1_11 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.for %arg7 = %3 to %5 step %c1_11 {
          %c0_i32_15 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_15 : i32 to index
          %c256_i32_16 = arith.constant 256 : i32
          %10 = arith.index_cast %c256_i32_16 : i32 to index
          %c1_17 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.parallel (%arg8) = (%9) to (%11) step (%c1_17) {
            %12 = memref.load %arg3[%arg7, %arg8] : memref<4x256xf32>
            %13 = memref.load %arg2[%arg7, %arg8] : memref<4x256xf32>
            %14 = memref.load %alloca_0[%arg8] : memref<256xf32>
            %15 = arith.mulf %13, %14 : f32
            %16 = arith.addf %12, %15 : f32
            memref.store %16, %arg3[%arg7, %arg8] : memref<4x256xf32>
            %17 = memref.load %alloca[%arg8] : memref<256xf32>
            %18 = memref.load %arg2[%arg7, %arg8] : memref<4x256xf32>
            %19 = memref.load %arg0[%arg7, %arg8] : memref<4x256xf32>
            %20 = arith.mulf %18, %19 : f32
            %21 = arith.addf %17, %20 : f32
            memref.store %21, %alloca[%arg8] : memref<256xf32>
            scf.reduce 
          }
        }
        %c0_i32_12 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_12 : i32 to index
        %c256_i32_13 = arith.constant 256 : i32
        %7 = arith.index_cast %c256_i32_13 : i32 to index
        %c1_14 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg7) = (%6) to (%8) step (%c1_14) {
          %9 = memref.load %arg4[%arg7] : memref<256xf32>
          %10 = memref.load %alloca[%arg7] : memref<256xf32>
          %11 = arith.addf %9, %10 : f32
          memref.store %11, %arg4[%arg7] : memref<256xf32>
          scf.reduce 
        }
      }
    }
    return
  }
}
