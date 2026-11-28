module {
  func.func @tilelang_entry(%arg0: memref<1x8x16xf32>, %arg1: memref<1x16x8xf32>, %arg2: memref<1x8x8xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<8x8xf32>
    %alloca_0 = memref.alloca() : memref<8x8xf32>
    %alloca_1 = memref.alloca() : memref<16x8xf32>
    %alloca_2 = memref.alloca() : memref<8x16xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<8x16xf32>)
    %cst_5 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_5 : f32) outs(%alloca_1 : memref<16x8xf32>)
    %cst_6 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_6 : f32) outs(%alloca_0 : memref<8x8xf32>)
    %c0_i32_7 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_8 = arith.constant 0 : index
      %c1_i32_9 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_9 : i32 to index
      %c1_10 = arith.constant 1 : index
      scf.for %arg4 = %c0_8 to %1 step %c1_10 {
        %cst_11 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_11 : f32) outs(%alloca : memref<8x8xf32>)
        %c0_i32_12 = arith.constant 0 : i32
        %c0_13 = arith.constant 0 : index
        %c8_i32 = arith.constant 8 : i32
        %2 = arith.index_cast %c8_i32 : i32 to index
        %c1_14 = arith.constant 1 : index
        scf.for %arg5 = %c0_13 to %2 step %c1_14 {
          %c0_22 = arith.constant 0 : index
          %c8_i32_23 = arith.constant 8 : i32
          %9 = arith.index_cast %c8_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          scf.for %arg6 = %c0_22 to %9 step %c1_24 {
            %10 = arith.sitofp %c0_i32_12 : i32 to f32
            memref.store %10, %alloca[%arg5, %arg6] : memref<8x8xf32>
          }
        }
        %c0_i32_15 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_15 : i32 to index
        %c1_i32_16 = arith.constant 1 : i32
        %4 = arith.index_cast %c1_i32_16 : i32 to index
        %c1_17 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.for %arg5 = %3 to %5 step %c1_17 {
          %subview_22 = memref.subview %arg0[0, 0, 0] [1, 8, 16] [1, 1, 1] : memref<1x8x16xf32> to memref<8x16xf32, strided<[16, 1]>>
          %subview_23 = memref.subview %alloca_2[0, 0] [8, 16] [1, 1] : memref<8x16xf32> to memref<8x16xf32, strided<[16, 1]>>
          memref.copy %subview_22, %subview_23 : memref<8x16xf32, strided<[16, 1]>> to memref<8x16xf32, strided<[16, 1]>>
          %subview_24 = memref.subview %arg1[0, 0, 0] [1, 16, 8] [1, 1, 1] : memref<1x16x8xf32> to memref<16x8xf32, strided<[8, 1]>>
          %subview_25 = memref.subview %alloca_1[0, 0] [16, 8] [1, 1] : memref<16x8xf32> to memref<16x8xf32, strided<[8, 1]>>
          memref.copy %subview_24, %subview_25 : memref<16x8xf32, strided<[8, 1]>> to memref<16x8xf32, strided<[8, 1]>>
          %subview_26 = memref.subview %alloca_2[0, 0] [8, 16] [1, 1] : memref<8x16xf32> to memref<8x16xf32, strided<[16, 1]>>
          %subview_27 = memref.subview %alloca_1[0, 0] [16, 8] [1, 1] : memref<16x8xf32> to memref<16x8xf32, strided<[8, 1]>>
          %subview_28 = memref.subview %alloca[0, 0] [8, 8] [1, 1] : memref<8x8xf32> to memref<8x8xf32, strided<[8, 1]>>
          linalg.matmul ins(%subview_26, %subview_27 : memref<8x16xf32, strided<[16, 1]>>, memref<16x8xf32, strided<[8, 1]>>) outs(%subview_28 : memref<8x8xf32, strided<[8, 1]>>)
        }
        %subview = memref.subview %alloca[0, 0] [8, 8] [1, 1] : memref<8x8xf32> to memref<8x8xf32, strided<[8, 1]>>
        %subview_18 = memref.subview %alloca_0[0, 0] [8, 8] [1, 1] : memref<8x8xf32> to memref<8x8xf32, strided<[8, 1]>>
        memref.copy %subview, %subview_18 : memref<8x8xf32, strided<[8, 1]>> to memref<8x8xf32, strided<[8, 1]>>
        %c0_i32_19 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_19 : i32 to index
        %c8_i32_20 = arith.constant 8 : i32
        %7 = arith.index_cast %c8_i32_20 : i32 to index
        %c1_21 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg5) = (%6) to (%8) step (%c1_21) {
          %c0_i32_22 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_22 : i32 to index
          %c8_i32_23 = arith.constant 8 : i32
          %10 = arith.index_cast %c8_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.parallel (%arg6) = (%9) to (%11) step (%c1_24) {
            %c0_i32_25 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_25 : i32 to index
            %13 = memref.load %alloca_0[%arg5, %arg6] : memref<8x8xf32>
            memref.store %13, %arg2[%12, %arg5, %arg6] : memref<1x8x8xf32>
            scf.reduce 
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
