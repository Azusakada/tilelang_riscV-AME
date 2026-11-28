module {
  func.func @tilelang_entry(%arg0: memref<2x4x4x2xf32>, %arg1: memref<2x2x2x1xf32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %c256 = arith.constant 256 : index
    %cst = arith.constant 8.000000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %c2_i32 = arith.constant 2 : i32
    %c8_i32 = arith.constant 8 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<256xf32>
    scf.for %arg2 = %c0 to %c256 step %c1 {
      memref.store %cst_0, %alloca[%arg2] : memref<256xf32>
    }
    %subview = memref.subview %alloca[0] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1]>>
    scf.parallel (%arg2) = (%c0) to (%c256) step (%c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.cmpi slt, %0, %c8_i32 : i32
      scf.if %1 {
        memref.store %cst_0, %subview[%c0] : memref<1xf32, strided<[1]>>
        %2 = arith.floordivsi %0, %c4_i32 : i32
        %3 = arith.index_cast %2 : i32 to index
        %4 = arith.floordivsi %0, %c2_i32 : i32
        %5 = arith.muli %4, %c2_i32 : i32
        %6 = arith.muli %2, %c4_i32 : i32
        %7 = arith.subi %0, %5 : i32
        %8 = arith.muli %7, %c2_i32 : i32
        scf.for %arg3 = %c0 to %c2 step %c1 {
          %15 = arith.index_cast %arg3 : index to i32
          %16 = arith.addi %5, %15 : i32
          %17 = arith.subi %16, %6 : i32
          %18 = arith.index_cast %17 : i32 to index
          scf.for %arg4 = %c0 to %c2 step %c1 {
            %19 = arith.index_cast %arg4 : index to i32
            %20 = arith.addi %8, %19 : i32
            %21 = arith.index_cast %20 : i32 to index
            scf.for %arg5 = %c0 to %c2 step %c1 {
              %22 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
              %23 = memref.load %arg0[%3, %18, %21, %arg5] : memref<2x4x4x2xf32>
              %24 = arith.addf %22, %23 : f32
              memref.store %24, %subview[%c0] : memref<1xf32, strided<[1]>>
            }
          }
        }
        %9 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        %10 = arith.muli %2, %c2_i32 : i32
        %11 = arith.subi %4, %10 : i32
        %12 = arith.index_cast %11 : i32 to index
        %13 = arith.index_cast %7 : i32 to index
        %14 = arith.divf %9, %cst : f32
        memref.store %14, %arg1[%3, %12, %13, %c0] : memref<2x2x2x1xf32>
      }
      scf.reduce 
    }
    return
  }
}

