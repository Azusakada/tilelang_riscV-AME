module {
  func.func @tilelang_entry(%arg0: memref<2x256xf32>, %arg1: memref<2x256xf32>, %arg2: memref<256xf32>, %arg3: memref<2x256xf32>, %arg4: memref<2x256xf32>) attributes {llvm.emit_c_interface} {
    %c5 = arith.constant 5 : index
    %c8 = arith.constant 8 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 9.99999974E-6 : f32
    %cst_0 = arith.constant 3.906250e-03 : f32
    %c32 = arith.constant 32 : index
    %c8_i32 = arith.constant 8 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %cst_1 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_2 = memref.alloca() : memref<32x1xf32>
    %alloca_3 = memref.alloca() : memref<32x1xf32>
    %alloca_4 = memref.alloca() : memref<32x8xf32>
    %alloca_5 = memref.alloca() : memref<32x8xf32>
    %alloca_6 = memref.alloca() : memref<1xf32>
    %alloca_7 = memref.alloca() : memref<1xf32>
    %alloca_8 = memref.alloca() : memref<256xf32>
    scf.for %arg5 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst_1 : f32) outs(%alloca_8 : memref<256xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_7 : memref<1xf32>)
      linalg.fill ins(%cst_1 : f32) outs(%alloca_6 : memref<1xf32>)
      scf.for %arg6 = %c0 to %c32 step %c1 {
        memref.store %cst_1, %alloca_5[%arg6, %c0] : memref<32x8xf32>
      }
      scf.for %arg6 = %c0 to %c32 step %c1 {
        memref.store %cst_1, %alloca_4[%arg6, %c0] : memref<32x8xf32>
      }
      scf.for %arg6 = %c0 to %c32 step %c1 {
        memref.store %cst_1, %alloca_3[%arg6, %c0] : memref<32x1xf32>
      }
      scf.for %arg6 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_5[%arg6, 0] [1, 8] [1, 1] : memref<32x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %subview_9 = memref.subview %alloca_4[%arg6, 0] [1, 8] [1, 1] : memref<32x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %subview_10 = memref.subview %alloca_3[%arg6, 0] [1, 1] [1, 1] : memref<32x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        memref.store %cst_1, %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg6 : index to i32
        %1 = arith.muli %0, %c8_i32 : i32
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %2 = arith.index_cast %arg7 : index to i32
          %3 = arith.addi %1, %2 : i32
          %4 = arith.index_cast %3 : i32 to index
          %5 = memref.load %arg0[%arg5, %4] : memref<2x256xf32>
          memref.store %5, %subview[%arg7] : memref<8xf32, strided<[1], offset: ?>>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %2 = arith.index_cast %arg7 : index to i32
          %3 = arith.addi %1, %2 : i32
          %4 = arith.index_cast %3 : i32 to index
          %5 = memref.load %arg1[%arg5, %4] : memref<2x256xf32>
          memref.store %5, %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %2 = memref.load %subview[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          %3 = memref.load %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          %4 = arith.addf %2, %3 : f32
          memref.store %4, %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          %5 = memref.load %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          %6 = memref.load %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %7 = arith.mulf %5, %5 : f32
          %8 = arith.addf %6, %7 : f32
          memref.store %8, %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %2 = arith.index_cast %arg7 : index to i32
          %3 = arith.addi %1, %2 : i32
          %4 = arith.index_cast %3 : i32 to index
          %5 = memref.load %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          memref.store %5, %alloca_8[%4] : memref<256xf32>
        }
      }
      scf.for %arg6 = %c0 to %c5 step %c1 {
        memref.copy %alloca_3, %alloca_2 : memref<32x1xf32> to memref<32x1xf32>
        %0 = arith.index_cast %arg6 : index to i32
        %1 = arith.shli %c1_i32, %0 : i32
        scf.for %arg7 = %c0 to %c32 step %c1 {
          %subview = memref.subview %alloca_3[%arg7, 0] [1, 1] [1, 1] : memref<32x1xf32> to memref<1xf32, strided<[1], offset: ?>>
          %2 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %3 = arith.index_cast %arg7 : index to i32
          %4 = arith.xori %3, %1 : i32
          %5 = arith.index_cast %4 : i32 to index
          %6 = arith.cmpi ult, %5, %c32 : index
          %7 = arith.shli %c1_i32, %4 : i32
          %8 = arith.cmpi ne, %7, %c0_i32 : i32
          %9 = arith.andi %6, %8 : i1
          memref.store %2, %alloca[%c0] : memref<1xf32>
          scf.if %9 {
            %subview_9 = memref.subview %alloca_2[%5, 0] [1, 1] [1, 1] : memref<32x1xf32> to memref<1xf32, strided<[1], offset: ?>>
            %12 = memref.load %subview_9[%c0] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %12, %alloca[%c0] : memref<1xf32>
          }
          %10 = memref.load %alloca[%c0] : memref<1xf32>
          %11 = arith.addf %2, %10 : f32
          memref.store %11, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg6 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_3[%arg6, 0] [1, 1] [1, 1] : memref<32x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg6 : index to i32
        %1 = arith.cmpi eq, %0, %c0_i32 : i32
        scf.if %1 {
          %2 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          memref.store %2, %alloca_7[%c0] : memref<1xf32>
        }
      }
      scf.for %arg6 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_3[%arg6, 0] [1, 1] [1, 1] : memref<32x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg6 : index to i32
        %1 = arith.cmpi eq, %0, %c0_i32 : i32
        scf.if %1 {
          memref.store %cst_1, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %2 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %3 = memref.load %alloca_7[%c0] : memref<1xf32>
          %4 = arith.addf %2, %3 : f32
          memref.store %4, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %5 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %6 = arith.mulf %5, %cst_0 : f32
          %7 = arith.addf %6, %cst : f32
          %8 = math.rsqrt %7 : f32
          memref.store %8, %alloca_6[%c0] : memref<1xf32>
        }
      }
      scf.for %arg6 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_5[%arg6, 0] [1, 8] [1, 1] : memref<32x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %subview_9 = memref.subview %alloca_4[%arg6, 0] [1, 8] [1, 1] : memref<32x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %0 = memref.load %alloca_6[%c0] : memref<1xf32>
        %1 = arith.index_cast %arg6 : index to i32
        %2 = arith.muli %1, %c8_i32 : i32
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %3 = arith.index_cast %arg7 : index to i32
          %4 = arith.addi %2, %3 : i32
          %5 = arith.index_cast %4 : i32 to index
          %6 = memref.load %alloca_8[%5] : memref<256xf32>
          memref.store %6, %subview[%arg7] : memref<8xf32, strided<[1], offset: ?>>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %3 = arith.index_cast %arg7 : index to i32
          %4 = arith.addi %2, %3 : i32
          %5 = arith.index_cast %4 : i32 to index
          %6 = memref.load %arg2[%5] : memref<256xf32>
          memref.store %6, %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %3 = memref.load %subview[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          %4 = arith.mulf %3, %0 : f32
          %5 = memref.load %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          %6 = arith.mulf %4, %5 : f32
          memref.store %6, %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %3 = arith.index_cast %arg7 : index to i32
          %4 = arith.addi %2, %3 : i32
          %5 = arith.index_cast %4 : i32 to index
          %6 = memref.load %subview[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          memref.store %6, %arg4[%arg5, %5] : memref<2x256xf32>
        }
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %3 = arith.index_cast %arg7 : index to i32
          %4 = arith.addi %2, %3 : i32
          %5 = arith.index_cast %4 : i32 to index
          %6 = memref.load %subview_9[%arg7] : memref<8xf32, strided<[1], offset: ?>>
          memref.store %6, %arg3[%arg5, %5] : memref<2x256xf32>
        }
      }
    }
    return
  }
}

