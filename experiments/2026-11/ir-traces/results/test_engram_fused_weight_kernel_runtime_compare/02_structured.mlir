module {
  func.func @engram_fused_weight_kernel(%arg0: memref<4x256xbf16>, %arg1: memref<4x256xbf16>, %arg2: memref<4x256xf32>) {
    %alloca = memref.alloca() : memref<8xf32>
    %alloca_0 = memref.alloca() : memref<8xf32>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_1 = arith.constant 0 : i32
      %c0_i32_2 = arith.constant 0 : i32
      %c0_3 = arith.constant 0 : index
      %c32_i32 = arith.constant 32 : i32
      %1 = arith.index_cast %c32_i32 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg4 = %c0_3 to %1 step %c1_4 {
        %c0_5 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg5 = %c0_5 to %2 step %c1_6 {
          %c0_7 = arith.constant 0 : index
          %c1_i32_8 = arith.constant 1 : i32
          %3 = arith.index_cast %c1_i32_8 : i32 to index
          %c1_9 = arith.constant 1 : index
          scf.for %arg6 = %c0_7 to %3 step %c1_9 {
            %c0_i32_10 = arith.constant 0 : i32
            %4 = arith.index_cast %c0_i32_10 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %5 = arith.index_cast %c8_i32 : i32 to index
            %c1_11 = arith.constant 1 : index
            %6 = arith.addi %4, %5 : index
            scf.for %arg7 = %4 to %6 step %c1_11 {
              %10 = arith.index_cast %arg4 : index to i32
              %c8_i32_15 = arith.constant 8 : i32
              %11 = arith.muli %10, %c8_i32_15 : i32
              %12 = arith.index_cast %arg7 : index to i32
              %13 = arith.addi %11, %12 : i32
              %14 = arith.index_cast %13 : i32 to index
              %15 = memref.load %arg0[%arg3, %14] : memref<4x256xbf16>
              %16 = arith.extf %15 : bf16 to f32
              memref.store %16, %alloca_0[%arg7] : memref<8xf32>
              %17 = arith.index_cast %arg4 : index to i32
              %c8_i32_16 = arith.constant 8 : i32
              %18 = arith.muli %17, %c8_i32_16 : i32
              %19 = arith.index_cast %arg7 : index to i32
              %20 = arith.addi %18, %19 : i32
              %21 = arith.index_cast %20 : i32 to index
              %22 = memref.load %arg1[%arg3, %21] : memref<4x256xbf16>
              %23 = arith.extf %22 : bf16 to f32
              memref.store %23, %alloca[%arg7] : memref<8xf32>
            }
            %c0_i32_12 = arith.constant 0 : i32
            %7 = arith.index_cast %c0_i32_12 : i32 to index
            %c8_i32_13 = arith.constant 8 : i32
            %8 = arith.index_cast %c8_i32_13 : i32 to index
            %c1_14 = arith.constant 1 : index
            %9 = arith.addi %7, %8 : index
            scf.for %arg7 = %7 to %9 step %c1_14 {
              %10 = arith.index_cast %arg4 : index to i32
              %c8_i32_15 = arith.constant 8 : i32
              %11 = arith.muli %10, %c8_i32_15 : i32
              %12 = arith.index_cast %arg7 : index to i32
              %13 = arith.addi %11, %12 : i32
              %14 = arith.index_cast %13 : i32 to index
              %15 = memref.load %alloca_0[%arg7] : memref<8xf32>
              %16 = memref.load %alloca[%arg7] : memref<8xf32>
              %17 = arith.mulf %15, %16 : f32
              memref.store %17, %arg2[%arg3, %14] : memref<4x256xf32>
            }
          }
        }
      }
    }
    return
  }
}
