module {
  func.func @tilelang_entry(%arg0: memref<1x2x256xf32>, %arg1: memref<2xi64>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c5 = arith.constant 5 : index
    %c2 = arith.constant 2 : index
    %c32_i32 = arith.constant 32 : i32
    %c128 = arith.constant 128 : index
    %c16_i32 = arith.constant 16 : i32
    %c32 = arith.constant 32 : index
    %cst = arith.constant 0.000000e+00 : f32
    %c1_i32 = arith.constant 1 : i32
    %c128_i32 = arith.constant 128 : i32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_0 = memref.alloca() : memref<128x1xi32>
    %alloca_1 = memref.alloca() : memref<1xf32>
    %alloca_2 = memref.alloca() : memref<128x1xi32>
    %alloca_3 = memref.alloca() : memref<4xi32>
    scf.for %arg2 = %c0 to %c2 step %c1 {
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_3 : memref<4xi32>)
      scf.for %arg3 = %c0 to %c128 step %c1 {
        memref.store %c0_i32, %alloca_2[%arg3, %c0] : memref<128x1xi32>
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        memref.store %c0_i32, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        scf.for %arg4 = %c0 to %c2 step %c1 {
          %1 = arith.index_cast %arg4 : index to i32
          %2 = arith.muli %1, %c128_i32 : i32
          %3 = arith.addi %2, %0 : i32
          %4 = arith.index_cast %3 : i32 to index
          %5 = memref.load %arg0[%c0, %arg2, %4] : memref<1x2x256xf32>
          memref.store %5, %alloca_1[%c0] : memref<1xf32>
          %6 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %7 = memref.load %alloca_1[%c0] : memref<1xf32>
          %8 = arith.cmpf une, %7, %cst : f32
          %9 = arith.extui %8 : i1 to i32
          %10 = arith.addi %6, %9 : i32
          memref.store %10, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c5 step %c1 {
        memref.copy %alloca_2, %alloca_0 : memref<128x1xi32> to memref<128x1xi32>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.shrsi %c16_i32, %0 : i32
        scf.for %arg4 = %c0 to %c128 step %c1 {
          %subview = memref.subview %alloca_2[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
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
          memref.store %2, %alloca[%c0] : memref<1xi32>
          scf.if %12 {
            %subview_4 = memref.subview %alloca_0[%8, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
            %15 = memref.load %subview_4[%c0] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %15, %alloca[%c0] : memref<1xi32>
          }
          %13 = memref.load %alloca[%c0] : memref<1xi32>
          %14 = arith.addi %2, %13 : i32
          memref.store %14, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.floordivsi %0, %c32_i32 : i32
        %2 = arith.muli %1, %c32_i32 : i32
        %3 = arith.subi %0, %2 : i32
        %4 = arith.cmpi eq, %3, %c0_i32 : i32
        scf.if %4 {
          %5 = arith.index_cast %1 : i32 to index
          %6 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          memref.store %6, %alloca_3[%5] : memref<4xi32>
        }
      }
      scf.for %arg3 = %c0 to %c128 step %c1 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi eq, %0, %c0_i32 : i32
        scf.if %1 {
          scf.for %arg4 = %c1 to %c4 step %c1 {
            %4 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
            %5 = memref.load %alloca_3[%arg4] : memref<4xi32>
            %6 = arith.addi %4, %5 : i32
            memref.store %6, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          }
          %2 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %3 = arith.extsi %2 : i32 to i64
          memref.store %3, %arg1[%arg2] : memref<2xi64>
        }
      }
    }
    return
  }
}

