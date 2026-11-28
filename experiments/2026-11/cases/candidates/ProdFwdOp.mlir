module {
  func.func @tilelang_entry(%arg0: memref<2x256xf32>, %arg1: memref<2xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c5 = arith.constant 5 : index
    %c1024 = arith.constant 1024 : index
    %c8 = arith.constant 8 : index
    %c2 = arith.constant 2 : index
    %c128 = arith.constant 128 : index
    %c16_i32 = arith.constant 16 : i32
    %c32 = arith.constant 32 : index
    %c32_i32 = arith.constant 32 : i32
    %c256_i32 = arith.constant 256 : i32
    %c1_i32 = arith.constant 1 : i32
    %cst = arith.constant 1.000000e+00 : f32
    %c8_i32 = arith.constant 8 : i32
    %c0_i32 = arith.constant 0 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_1 = memref.alloca() : memref<128x1xf32>
    %alloca_2 = memref.alloca() : memref<128x8xf32>
    %alloca_3 = memref.alloca() : memref<128x1xf32>
    %alloca_4 = memref.alloca() : memref<1024xf32>
    %alloca_5 = memref.alloca() : memref<4xf32>
    scf.for %arg2 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_5 : memref<4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_4 : memref<1024xf32>)
      scf.for %arg3 = %c0 to %c128 step %c1 {
        memref.store %cst_0, %alloca_3[%arg3, %c0] : memref<128x1xf32>
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        memref.store %cst_0, %alloca_2[%arg3, %c0] : memref<128x8xf32>
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        scf.for %arg4 = %c0 to %c8 step %c1 {
          memref.store %cst, %subview[%arg4] : memref<8xf32, strided<[1], offset: ?>>
        }
      }
      scf.parallel (%arg3) = (%c0) to (%c1024) step (%c1) {
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi slt, %0, %c256_i32 : i32
        %2 = scf.if %1 -> (f32) {
          %3 = memref.load %arg0[%arg2, %arg3] : memref<2x256xf32>
          scf.yield %3 : f32
        } else {
          scf.yield %cst_0 : f32
        }
        memref.store %2, %alloca_4[%arg3] : memref<1024xf32>
        scf.reduce 
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.muli %0, %c8_i32 : i32
        %2 = arith.cmpi slt, %0, %c32_i32 : i32
        scf.for %arg4 = %c0 to %c8 step %c1 {
          %3 = arith.index_cast %arg4 : index to i32
          %4 = arith.addi %1, %3 : i32
          %5 = arith.index_cast %4 : i32 to index
          %6 = memref.load %alloca_4[%5] : memref<1024xf32>
          %7 = memref.load %subview[%arg4] : memref<8xf32, strided<[1], offset: ?>>
          %8 = arith.select %2, %6, %cst : f32
          %9 = arith.mulf %7, %8 : f32
          memref.store %9, %subview[%arg4] : memref<8xf32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_3[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_6 = memref.subview %alloca_2[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %0 = memref.load %subview_6[%c0] : memref<8xf32, strided<[1], offset: ?>>
        memref.store %0, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_3[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_6 = memref.subview %alloca_2[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        scf.for %arg4 = %c1 to %c8 step %c1 {
          %0 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %1 = memref.load %subview_6[%arg4] : memref<8xf32, strided<[1], offset: ?>>
          %2 = arith.mulf %0, %1 : f32
          memref.store %2, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c5 step %c1 {
        memref.copy %alloca_3, %alloca_1 : memref<128x1xf32> to memref<128x1xf32>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.shrsi %c16_i32, %0 : i32
        scf.for %arg4 = %c0 to %c128 step %c1 {
          %subview = memref.subview %alloca_3[%arg4, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
          %2 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %3 = arith.remui %arg4, %c32 : index
          %4 = arith.subi %arg4, %3 : index
          %5 = arith.index_cast %3 : index to i32
          %6 = arith.xori %5, %1 : i32
          %7 = arith.index_cast %6 : i32 to index
          %8 = arith.addi %4, %7 : index
          %9 = arith.cmpi ult, %8, %c128 : index
          %10 = arith.shli %c1_i32, %6 : i32
          %11 = arith.cmpi ne, %10, %c0_i32 : i32
          %12 = arith.andi %9, %11 : i1
          memref.store %2, %alloca[%c0] : memref<1xf32>
          scf.if %12 {
            %subview_6 = memref.subview %alloca_1[%8, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
            %15 = memref.load %subview_6[%c0] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %15, %alloca[%c0] : memref<1xf32>
          }
          %13 = memref.load %alloca[%c0] : memref<1xf32>
          %14 = arith.mulf %2, %13 : f32
          memref.store %14, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_3[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.floordivsi %0, %c32_i32 : i32
        %2 = arith.muli %1, %c32_i32 : i32
        %3 = arith.subi %0, %2 : i32
        %4 = arith.cmpi eq, %3, %c0_i32 : i32
        scf.if %4 {
          %5 = arith.index_cast %1 : i32 to index
          %6 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          memref.store %6, %alloca_5[%5] : memref<4xf32>
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi eq, %0, %c0_i32 : i32
        scf.if %1 {
          scf.for %arg4 = %c1 to %c4 step %c1 {
            %2 = memref.load %alloca_5[%c0] : memref<4xf32>
            %3 = memref.load %alloca_5[%arg4] : memref<4xf32>
            %4 = arith.mulf %2, %3 : f32
            memref.store %4, %alloca_5[%c0] : memref<4xf32>
          }
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi eq, %0, %c0_i32 : i32
        scf.if %1 {
          %2 = memref.load %alloca_5[%c0] : memref<4xf32>
          memref.store %2, %arg1[%arg2] : memref<2xf32>
        }
      }
    }
    return
  }
}

