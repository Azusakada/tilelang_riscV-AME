module {
  func.func @tilelang_entry(%arg0: memref<2x4x4xf32>, %arg1: memref<2x2x2xf32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %c256 = arith.constant 256 : index
    %c4_i32 = arith.constant 4 : i32
    %c2_i32 = arith.constant 2 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c1_i32 = arith.constant 1 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<256xf32>
    %alloca_0 = memref.alloca() : memref<256xf32>
    %alloca_1 = memref.alloca() : memref<8xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    scf.for %arg2 = %c0 to %c256 step %c1 {
      memref.store %cst, %alloca_0[%arg2] : memref<256xf32>
    }
    %subview = memref.subview %alloca_0[0] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg2 = %c0 to %c256 step %c1 {
      memref.store %cst, %alloca[%arg2] : memref<256xf32>
    }
    %subview_3 = memref.subview %alloca[0] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1]>>
    scf.parallel (%arg2) = (%c0) to (%c256) step (%c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.cmpi slt, %0, %c2_i32 : i32
      scf.if %1 {
        scf.for %arg3 = %c0 to %c4 step %c1 {
          scf.for %arg4 = %c0 to %c4 step %c1 {
            %4 = memref.load %arg0[%arg2, %arg3, %arg4] : memref<2x4x4xf32>
            memref.store %4, %alloca_2[%arg4] : memref<4xf32>
          }
          %2 = arith.index_cast %arg3 : index to i32
          %3 = arith.muli %2, %c2_i32 : i32
          scf.for %arg4 = %c0 to %c2 step %c1 {
            %4 = arith.index_cast %arg4 : index to i32
            %5 = arith.muli %4, %c2_i32 : i32
            %6 = arith.index_cast %5 : i32 to index
            %7 = memref.load %alloca_2[%6] : memref<4xf32>
            memref.store %7, %subview[%c0] : memref<1xf32, strided<[1]>>
            %8 = arith.addi %5, %c1_i32 : i32
            %9 = arith.index_cast %8 : i32 to index
            %10 = memref.load %alloca_2[%9] : memref<4xf32>
            %11 = arith.cmpf uno, %10, %10 : f32
            %12 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
            %13 = arith.cmpf olt, %12, %10 : f32
            %14 = arith.ori %11, %13 : i1
            %15 = scf.if %14 -> (f32) {
              scf.yield %10 : f32
            } else {
              %19 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
              scf.yield %19 : f32
            }
            memref.store %15, %subview[%c0] : memref<1xf32, strided<[1]>>
            %16 = arith.addi %3, %4 : i32
            %17 = arith.index_cast %16 : i32 to index
            %18 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
            memref.store %18, %alloca_1[%17] : memref<8xf32>
          }
        }
        scf.for %arg3 = %c0 to %c2 step %c1 {
          %2 = arith.index_cast %arg3 : index to i32
          %3 = arith.muli %2, %c4_i32 : i32
          scf.for %arg4 = %c0 to %c2 step %c1 {
            %4 = arith.index_cast %arg4 : index to i32
            %5 = arith.addi %3, %4 : i32
            %6 = arith.index_cast %5 : i32 to index
            %7 = memref.load %alloca_1[%6] : memref<8xf32>
            memref.store %7, %subview_3[%c0] : memref<1xf32, strided<[1]>>
            %8 = arith.addi %5, %c2_i32 : i32
            %9 = arith.index_cast %8 : i32 to index
            %10 = memref.load %alloca_1[%9] : memref<8xf32>
            %11 = arith.cmpf uno, %10, %10 : f32
            %12 = memref.load %subview_3[%c0] : memref<1xf32, strided<[1]>>
            %13 = arith.cmpf olt, %12, %10 : f32
            %14 = arith.ori %11, %13 : i1
            %15 = scf.if %14 -> (f32) {
              scf.yield %10 : f32
            } else {
              %17 = memref.load %subview_3[%c0] : memref<1xf32, strided<[1]>>
              scf.yield %17 : f32
            }
            memref.store %15, %subview_3[%c0] : memref<1xf32, strided<[1]>>
            %16 = memref.load %subview_3[%c0] : memref<1xf32, strided<[1]>>
            memref.store %16, %arg1[%arg2, %arg3, %arg4] : memref<2x2x2xf32>
          }
        }
      }
      scf.reduce 
    }
    return
  }
}

