module {
  func.func @tilelang_entry(%arg0: memref<?x32xf32>, %arg1: memref<?x2xi64>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 0xFF800000 : f32
    %c32 = arith.constant 32 : index
    %c8_i32 = arith.constant 8 : i32
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_1 = memref.alloca() : memref<32xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %alloca_3 = memref.alloca() : memref<32xf32>
    %alloca_4 = memref.alloca() : memref<32xf32>
    %alloca_5 = memref.alloca() : memref<32xi32>
    %alloca_6 = memref.alloca() : memref<32xf32>
    %alloca_7 = memref.alloca() : memref<1x2xi32>
    %alloca_8 = memref.alloca() : memref<1x32xf32>
    %dim = memref.dim %arg0, %c0 : memref<?x32xf32>
    scf.for %arg2 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_8 : memref<1x32xf32>)
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_7 : memref<1x2xi32>)
      scf.for %arg3 = %c0 to %c32 step %c1 {
        memref.store %cst_0, %alloca_6[%arg3] : memref<32xf32>
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        memref.store %c0_i32, %alloca_5[%arg3] : memref<32xi32>
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        memref.store %cst_0, %alloca_4[%arg3] : memref<32xf32>
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        memref.store %cst_0, %alloca_3[%arg3] : memref<32xf32>
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        scf.for %arg4 = %c0 to %c32 step %c1 {
          %0 = arith.cmpi sge, %arg4, %c0 : index
          %1 = arith.cmpi slt, %arg4, %c32 : index
          %2 = arith.andi %0, %1 : i1
          scf.if %2 {
            %3 = arith.cmpi sge, %arg2, %c0 : index
            %4 = arith.cmpi slt, %arg2, %dim : index
            %5 = arith.andi %3, %4 : i1
            %6 = arith.andi %5, %0 : i1
            %7 = arith.andi %6, %1 : i1
            %8 = scf.if %7 -> (f32) {
              %9 = memref.load %arg0[%arg2, %arg4] : memref<?x32xf32>
              scf.yield %9 : f32
            } else {
              scf.yield %cst_0 : f32
            }
            memref.store %8, %alloca_8[%c0, %arg4] : memref<1x32xf32>
          }
        }
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_6[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_9 = memref.subview %alloca_4[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_10 = memref.subview %alloca_3[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        memref.store %cst, %subview_9[%c0] : memref<1xf32, strided<[1], offset: ?>>
        memref.store %cst, %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
        memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi slt, %0, %c4_i32 : i32
        scf.if %1 {
          scf.for %arg4 = %c0 to %c2 step %c1 {
            scf.for %arg5 = %c0 to %c4 step %c1 {
              %5 = arith.muli %0, %c8_i32 : i32
              %6 = arith.index_cast %arg4 : index to i32
              %7 = arith.addi %6, %0 : i32
              %8 = arith.floordivsi %7, %c2_i32 : i32
              %9 = arith.muli %8, %c2_i32 : i32
              %10 = arith.subi %7, %9 : i32
              %11 = arith.muli %10, %c4_i32 : i32
              %12 = arith.addi %5, %11 : i32
              %13 = arith.index_cast %arg5 : index to i32
              %14 = arith.addi %12, %13 : i32
              %15 = arith.index_cast %14 : i32 to index
              %16 = memref.load %alloca_8[%c0, %15] : memref<1x32xf32>
              memref.store %16, %alloca_2[%arg5] : memref<4xf32>
              %17 = memref.load %subview_9[%c0] : memref<1xf32, strided<[1], offset: ?>>
              %18 = memref.load %alloca_2[%arg5] : memref<4xf32>
              %19 = arith.cmpf olt, %17, %18 : f32
              scf.if %19 {
                %20 = memref.load %subview_9[%c0] : memref<1xf32, strided<[1], offset: ?>>
                memref.store %20, %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
                %21 = memref.load %alloca_2[%arg5] : memref<4xf32>
                memref.store %21, %subview_9[%c0] : memref<1xf32, strided<[1], offset: ?>>
              } else {
                %20 = memref.load %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
                %21 = memref.load %alloca_2[%arg5] : memref<4xf32>
                %22 = arith.cmpf olt, %20, %21 : f32
                scf.if %22 {
                  %23 = memref.load %alloca_2[%arg5] : memref<4xf32>
                  memref.store %23, %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
                }
              }
            }
          }
          %2 = memref.load %subview_9[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %3 = memref.load %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %4 = arith.addf %2, %3 : f32
          memref.store %4, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
        }
      }
      scf.for %arg3 = %c0 to %c4 step %c1 {
        memref.copy %alloca_6, %alloca_1 : memref<32xf32> to memref<32xf32>
        scf.for %arg4 = %c0 to %c32 step %c1 {
          %subview = memref.subview %alloca_6[%arg4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
          %subview_9 = memref.subview %alloca_5[%arg4] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
          %0 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %1 = arith.remui %arg4, %c32 : index
          %2 = arith.subi %arg4, %1 : index
          %3 = arith.remui %arg3, %c32 : index
          %4 = arith.addi %2, %3 : index
          %5 = arith.cmpi ult, %4, %c32 : index
          %6 = arith.index_cast %3 : index to i32
          %7 = arith.shli %c1_i32, %6 : i32
          %8 = arith.cmpi ne, %7, %c0_i32 : i32
          %9 = arith.andi %5, %8 : i1
          memref.store %0, %alloca[%c0] : memref<1xf32>
          scf.if %9 {
            %subview_10 = memref.subview %alloca_1[%4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
            %19 = memref.load %subview_10[%c0] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %19, %alloca[%c0] : memref<1xf32>
          }
          %10 = memref.load %alloca[%c0] : memref<1xf32>
          %11 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
          %12 = arith.cmpf olt, %11, %10 : f32
          %13 = arith.cmpf oeq, %10, %11 : f32
          %14 = arith.index_cast %arg3 : index to i32
          %15 = arith.index_cast %arg4 : index to i32
          %16 = arith.cmpi slt, %14, %15 : i32
          %17 = arith.andi %13, %16 : i1
          %18 = arith.ori %12, %17 : i1
          scf.if %18 {
            %19 = memref.load %subview_9[%c0] : memref<1xi32, strided<[1], offset: ?>>
            %20 = arith.addi %19, %c1_i32 : i32
            memref.store %20, %subview_9[%c0] : memref<1xi32, strided<[1], offset: ?>>
          }
        }
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_5[%arg3] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
        %0 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        %1 = arith.cmpi slt, %0, %c2_i32 : i32
        scf.if %1 {
          %2 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
          %3 = arith.index_cast %2 : i32 to index
          %4 = arith.index_cast %arg3 : index to i32
          memref.store %4, %alloca_7[%c0, %3] : memref<1x2xi32>
        }
      }
      scf.for %arg3 = %c0 to %c32 step %c1 {
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.cmpi slt, %0, %c2_i32 : i32
        scf.if %1 {
          %2 = memref.load %alloca_7[%c0, %arg3] : memref<1x2xi32>
          %3 = arith.extsi %2 : i32 to i64
          memref.store %3, %arg1[%arg2, %arg3] : memref<?x2xi64>
        }
      }
    }
    return
  }
}

