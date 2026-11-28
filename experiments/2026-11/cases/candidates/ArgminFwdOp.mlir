module {
  func.func @tilelang_entry(%arg0: memref<4x256xf32>, %arg1: memref<4xi64>) attributes {llvm.emit_c_interface} {
    %c5 = arith.constant 5 : index
    %c256 = arith.constant 256 : index
    %c4 = arith.constant 4 : index
    %c32_i32 = arith.constant 32 : i32
    %c128 = arith.constant 128 : index
    %c16_i32 = arith.constant 16 : i32
    %c32 = arith.constant 32 : index
    %c31_i32 = arith.constant 31 : i32
    %c2147483647_i32 = arith.constant 2147483647 : i32
    %cst = arith.constant -1.000000e+00 : f32
    %c256_i32 = arith.constant 256 : i32
    %c-2147483648_i32 = arith.constant -2147483648 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c4_i32 = arith.constant 4 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_1 = memref.alloca() : memref<1xi32>
    %alloca_2 = memref.alloca() : memref<128x1xi32>
    %alloca_3 = memref.alloca() : memref<128x1xi32>
    %alloca_4 = memref.alloca() : memref<1xi32>
    %alloca_5 = memref.alloca() : memref<1xi32>
    %alloca_6 = memref.alloca() : memref<128x1xi32>
    %alloca_7 = memref.alloca() : memref<128x1xi32>
    %alloca_8 = memref.alloca() : memref<1xi32>
    %alloca_9 = memref.alloca() : memref<4xi32>
    %alloca_10 = memref.alloca() : memref<4xi32>
    %alloca_11 = memref.alloca() : memref<1x256xf32>
    %alloca_12 = memref.alloca() : memref<128x1xi32>
    %alloca_13 = memref.alloca() : memref<128x1xi32>
    %alloca_14 = memref.alloca() : memref<4xi32>
    %alloca_15 = memref.alloca() : memref<4xi32>
    scf.for %arg2 = %c0 to %c4 step %c1 {
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_15 : memref<4xi32>)
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_14 : memref<4xi32>)
      scf.for %arg3 = %c0 to %c128 step %c1 {
        memref.store %c0_i32, %alloca_13[%arg3, %c0] : memref<128x1xi32>
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        memref.store %c0_i32, %alloca_12[%arg3, %c0] : memref<128x1xi32>
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_13[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_16 = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        linalg.fill ins(%cst_0 : f32) outs(%alloca_11 : memref<1x256xf32>)
        scf.for %arg4 = %c0 to %c4 step %c1 {
          memref.store %c-2147483648_i32, %alloca_10[%arg4] : memref<4xi32>
          memref.store %c256_i32, %alloca_9[%arg4] : memref<4xi32>
        }
        scf.for %arg4 = %c0 to %c256 step %c1 {
          %2 = memref.load %arg0[%arg2, %arg4] : memref<4x256xf32>
          memref.store %2, %alloca_11[%c0, %arg4] : memref<1x256xf32>
        }
        scf.parallel (%arg4) = (%c0) to (%c256) step (%c1) {
          %2 = memref.load %alloca_11[%c0, %arg4] : memref<1x256xf32>
          %3 = arith.mulf %2, %cst : f32
          %4 = arith.bitcast %3 : f32 to i32
          %5 = arith.andi %4, %c2147483647_i32 : i32
          %6 = arith.shrsi %4, %c31_i32 : i32
          %7 = arith.xori %5, %6 : i32
          %8 = arith.subi %7, %6 : i32
          memref.store %8, %alloca_8[%c0] : memref<1xi32>
          %9 = memref.load %alloca_8[%c0] : memref<1xi32>
          %10 = memref.load %alloca_10[%c0] : memref<4xi32>
          %11 = arith.cmpi slt, %10, %9 : i32
          %12 = arith.cmpi eq, %9, %10 : i32
          %13 = arith.index_cast %arg4 : index to i32
          %14 = memref.load %alloca_9[%c0] : memref<4xi32>
          %15 = arith.cmpi slt, %13, %14 : i32
          %16 = arith.andi %12, %15 : i1
          %17 = arith.ori %11, %16 : i1
          scf.if %17 {
            memref.store %9, %alloca_10[%c0] : memref<4xi32>
            memref.store %13, %alloca_9[%c0] : memref<4xi32>
          }
          scf.reduce 
        }
        %0 = memref.load %alloca_10[%c0] : memref<4xi32>
        memref.store %0, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        %1 = memref.load %alloca_9[%c0] : memref<4xi32>
        memref.store %1, %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
        scf.for %arg4 = %c1 to %c4 step %c1 {
          %2 = memref.load %alloca_10[%arg4] : memref<4xi32>
          %3 = memref.load %alloca_9[%arg4] : memref<4xi32>
          %4 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %5 = arith.cmpi slt, %4, %2 : i32
          %6 = arith.cmpi eq, %2, %4 : i32
          %7 = memref.load %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %8 = arith.cmpi slt, %3, %7 : i32
          %9 = arith.andi %6, %8 : i1
          %10 = arith.ori %5, %9 : i1
          scf.if %10 {
            memref.store %2, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %3, %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
          }
        }
      }
      scf.for %arg3 = %c0 to %c5 step %c1 {
        memref.copy %alloca_13, %alloca_7 : memref<128x1xi32> to memref<128x1xi32>
        memref.copy %alloca_12, %alloca_6 : memref<128x1xi32> to memref<128x1xi32>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.shrsi %c16_i32, %0 : i32
        scf.for %arg4 = %c0 to %c128 step %c1 {
          %subview = memref.subview %alloca_13[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %subview_16 = memref.subview %alloca_12[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %2 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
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
          memref.store %2, %alloca_5[%c0] : memref<1xi32>
          scf.if %12 {
            %subview_17 = memref.subview %alloca_7[%8, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
            %23 = memref.load %subview_17[%c0] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %23, %alloca_5[%c0] : memref<1xi32>
          }
          %13 = memref.load %alloca_5[%c0] : memref<1xi32>
          %14 = memref.load %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
          memref.store %14, %alloca_4[%c0] : memref<1xi32>
          scf.if %12 {
            %subview_17 = memref.subview %alloca_6[%8, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
            %23 = memref.load %subview_17[%c0] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %23, %alloca_4[%c0] : memref<1xi32>
          }
          %15 = memref.load %alloca_4[%c0] : memref<1xi32>
          %16 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %17 = arith.cmpi slt, %16, %13 : i32
          %18 = arith.cmpi eq, %13, %16 : i32
          %19 = memref.load %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %20 = arith.cmpi slt, %15, %19 : i32
          %21 = arith.andi %18, %20 : i1
          %22 = arith.ori %17, %21 : i1
          scf.if %22 {
            memref.store %13, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %15, %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
          }
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_13[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_16 = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.floordivsi %0, %c32_i32 : i32
        %2 = arith.muli %1, %c32_i32 : i32
        %3 = arith.subi %0, %2 : i32
        %4 = arith.cmpi eq, %3, %c0_i32 : i32
        scf.if %4 {
          %5 = arith.index_cast %1 : i32 to index
          %6 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          memref.store %6, %alloca_15[%5] : memref<4xi32>
          %7 = memref.load %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
          memref.store %7, %alloca_14[%5] : memref<4xi32>
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_13[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_16 = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        memref.store %c-2147483648_i32, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        memref.store %c256_i32, %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.floordivsi %0, %c32_i32 : i32
        %2 = arith.muli %1, %c32_i32 : i32
        %3 = arith.subi %0, %2 : i32
        %4 = arith.cmpi slt, %3, %c4_i32 : i32
        scf.if %4 {
          %5 = arith.index_cast %3 : i32 to index
          %6 = memref.load %alloca_15[%5] : memref<4xi32>
          memref.store %6, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %7 = memref.load %alloca_14[%5] : memref<4xi32>
          memref.store %7, %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c5 step %c1 {
        memref.copy %alloca_13, %alloca_3 : memref<128x1xi32> to memref<128x1xi32>
        memref.copy %alloca_12, %alloca_2 : memref<128x1xi32> to memref<128x1xi32>
        scf.for %arg4 = %c0 to %c128 step %c1 {
          %subview = memref.subview %alloca_13[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %subview_16 = memref.subview %alloca_12[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %0 = arith.index_cast %arg4 : index to i32
          %1 = arith.floordivsi %0, %c32_i32 : i32
          %2 = arith.cmpi eq, %1, %c0_i32 : i32
          scf.if %2 {
            %3 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
            %4 = arith.remui %arg4, %c32 : index
            %5 = arith.subi %arg4, %4 : index
            %6 = arith.index_cast %arg3 : index to i32
            %7 = arith.shrsi %c16_i32, %6 : i32
            %8 = arith.index_cast %4 : index to i32
            %9 = arith.xori %8, %7 : i32
            %10 = arith.index_cast %9 : i32 to index
            %11 = arith.addi %5, %10 : index
            %12 = arith.cmpi ult, %11, %c128 : index
            %13 = arith.shli %c1_i32, %9 : i32
            %14 = arith.cmpi ne, %13, %c0_i32 : i32
            %15 = arith.andi %12, %14 : i1
            memref.store %3, %alloca_1[%c0] : memref<1xi32>
            scf.if %15 {
              %subview_17 = memref.subview %alloca_3[%11, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
              %26 = memref.load %subview_17[%c0] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %26, %alloca_1[%c0] : memref<1xi32>
            }
            %16 = memref.load %alloca_1[%c0] : memref<1xi32>
            %17 = memref.load %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %17, %alloca[%c0] : memref<1xi32>
            scf.if %15 {
              %subview_17 = memref.subview %alloca_2[%11, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
              %26 = memref.load %subview_17[%c0] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %26, %alloca[%c0] : memref<1xi32>
            }
            %18 = memref.load %alloca[%c0] : memref<1xi32>
            %19 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
            %20 = arith.cmpi slt, %19, %16 : i32
            %21 = arith.cmpi eq, %16, %19 : i32
            %22 = memref.load %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
            %23 = arith.cmpi slt, %18, %22 : i32
            %24 = arith.andi %21, %23 : i1
            %25 = arith.ori %20, %24 : i1
            scf.if %25 {
              memref.store %16, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %18, %subview_16[%c0] : memref<1xi32, strided<[1], offset: ?>>
            }
          }
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi eq, %0, %c0_i32 : i32
        scf.if %1 {
          %2 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %3 = arith.extsi %2 : i32 to i64
          memref.store %3, %arg1[%arg2] : memref<4xi64>
        }
      }
    }
    return
  }
}

