module {
  func.func @tilelang_entry(%arg0: memref<2x5x7xf16>, %arg1: memref<2x3x2xf16>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c3 = arith.constant 3 : index
    %cst = arith.constant 0xFF800000 : f32
    %c12 = arith.constant 12 : index
    %c128 = arith.constant 128 : index
    %c7_i32 = arith.constant 7 : i32
    %c5_i32 = arith.constant 5 : i32
    %c2_i32 = arith.constant 2 : i32
    %c6_i32 = arith.constant 6 : i32
    %c3_i32 = arith.constant 3 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 0.000000e+00 : f16
    %alloca = memref.alloca() : memref<128xf32>
    %alloca_2 = memref.alloca() : memref<2x5x7xf16>
    linalg.fill ins(%cst_1 : f16) outs(%alloca_2 : memref<2x5x7xf16>)
    scf.for %arg2 = %c0 to %c128 step %c1 {
      memref.store %cst_0, %alloca[%arg2] : memref<128xf32>
    }
    %subview = memref.subview %alloca[0] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1]>>
    memref.copy %arg0, %alloca_2 : memref<2x5x7xf16> to memref<2x5x7xf16>
    scf.parallel (%arg2) = (%c0) to (%c12) step (%c1) {
      memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1]>>
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.floordivsi %0, %c6_i32 : i32
      %2 = arith.muli %1, %c6_i32 : i32
      %3 = arith.subi %0, %2 : i32
      %4 = arith.floordivsi %3, %c2_i32 : i32
      %5 = arith.muli %4, %c5_i32 : i32
      %6 = arith.floordivsi %5, %c3_i32 : i32
      %7 = arith.addi %5, %c7_i32 : i32
      %8 = arith.floordivsi %7, %c3_i32 : i32
      scf.for %arg3 = %c0 to %c3 step %c1 {
        %17 = arith.index_cast %arg3 : index to i32
        %18 = arith.addi %6, %17 : i32
        %19 = arith.cmpi slt, %18, %8 : i32
        scf.if %19 {
          %20 = arith.index_cast %1 : i32 to index
          %21 = arith.index_cast %18 : i32 to index
          %22 = arith.floordivsi %0, %c2_i32 : i32
          %23 = arith.muli %22, %c2_i32 : i32
          %24 = arith.subi %0, %23 : i32
          %25 = arith.muli %24, %c3_i32 : i32
          scf.for %arg4 = %c0 to %c4 step %c1 {
            %26 = arith.index_cast %arg4 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %29 = memref.load %alloca_2[%20, %21, %28] : memref<2x5x7xf16>
            %30 = arith.extf %29 : f16 to f32
            %31 = arith.cmpf uno, %30, %30 : f32
            %32 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
            %33 = arith.cmpf olt, %32, %30 : f32
            %34 = arith.ori %31, %33 : i1
            %35 = scf.if %34 -> (f32) {
              scf.yield %30 : f32
            } else {
              %36 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
              scf.yield %36 : f32
            }
            memref.store %35, %subview[%c0] : memref<1xf32, strided<[1]>>
          }
        }
      }
      %9 = arith.index_cast %1 : i32 to index
      %10 = arith.index_cast %4 : i32 to index
      %11 = arith.floordivsi %0, %c2_i32 : i32
      %12 = arith.muli %11, %c2_i32 : i32
      %13 = arith.subi %0, %12 : i32
      %14 = arith.index_cast %13 : i32 to index
      %15 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
      %16 = arith.truncf %15 : f32 to f16
      memref.store %16, %arg1[%9, %10, %14] : memref<2x3x2xf16>
      scf.reduce 
    }
    return
  }
}

