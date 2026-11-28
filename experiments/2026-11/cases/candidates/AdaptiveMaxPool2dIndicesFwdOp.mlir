module {
  func.func @tilelang_entry(%arg0: memref<2x5x7xf16>, %arg1: memref<2x3x2xf16>, %arg2: memref<2x3x2xi64>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c3 = arith.constant 3 : index
    %cst = arith.constant 0xFF800000 : f32
    %c12 = arith.constant 12 : index
    %c128 = arith.constant 128 : index
    %c7_i32 = arith.constant 7 : i32
    %c3_i32 = arith.constant 3 : i32
    %c5_i32 = arith.constant 5 : i32
    %c2_i32 = arith.constant 2 : i32
    %c6_i32 = arith.constant 6 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 0.000000e+00 : f16
    %c0_i32 = arith.constant 0 : i32
    %alloca = memref.alloca() : memref<128xi32>
    %alloca_2 = memref.alloca() : memref<128xf32>
    %alloca_3 = memref.alloca() : memref<2x5x7xf16>
    linalg.fill ins(%cst_1 : f16) outs(%alloca_3 : memref<2x5x7xf16>)
    scf.for %arg3 = %c0 to %c128 step %c1 {
      memref.store %cst_0, %alloca_2[%arg3] : memref<128xf32>
    }
    %subview = memref.subview %alloca_2[0] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg3 = %c0 to %c128 step %c1 {
      memref.store %c0_i32, %alloca[%arg3] : memref<128xi32>
    }
    %subview_4 = memref.subview %alloca[0] [1] [1] : memref<128xi32> to memref<1xi32, strided<[1]>>
    memref.copy %arg0, %alloca_3 : memref<2x5x7xf16> to memref<2x5x7xf16>
    scf.parallel (%arg3) = (%c0) to (%c12) step (%c1) {
      memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1]>>
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.floordivsi %0, %c6_i32 : i32
      %2 = arith.muli %1, %c6_i32 : i32
      %3 = arith.subi %0, %2 : i32
      %4 = arith.floordivsi %3, %c2_i32 : i32
      %5 = arith.muli %4, %c5_i32 : i32
      %6 = arith.floordivsi %5, %c3_i32 : i32
      %7 = arith.muli %6, %c7_i32 : i32
      %8 = arith.floordivsi %0, %c2_i32 : i32
      %9 = arith.muli %8, %c2_i32 : i32
      %10 = arith.subi %0, %9 : i32
      %11 = arith.muli %10, %c3_i32 : i32
      %12 = arith.addi %7, %11 : i32
      memref.store %12, %subview_4[%c0] : memref<1xi32, strided<[1]>>
      %13 = arith.addi %5, %c7_i32 : i32
      %14 = arith.floordivsi %13, %c3_i32 : i32
      scf.for %arg4 = %c0 to %c3 step %c1 {
        %22 = arith.index_cast %arg4 : index to i32
        %23 = arith.addi %6, %22 : i32
        %24 = arith.cmpi slt, %23, %14 : i32
        scf.if %24 {
          %25 = arith.index_cast %1 : i32 to index
          %26 = arith.index_cast %23 : i32 to index
          scf.for %arg5 = %c0 to %c4 step %c1 {
            %27 = arith.index_cast %arg5 : index to i32
            %28 = arith.addi %11, %27 : i32
            %29 = arith.index_cast %28 : i32 to index
            %30 = memref.load %alloca_3[%25, %26, %29] : memref<2x5x7xf16>
            %31 = arith.extf %30 : f16 to f32
            %32 = arith.cmpf uno, %31, %31 : f32
            %33 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
            %34 = arith.cmpf olt, %33, %31 : f32
            %35 = arith.ori %32, %34 : i1
            %36 = scf.if %35 -> (f32) {
              scf.yield %31 : f32
            } else {
              %38 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
              scf.yield %38 : f32
            }
            memref.store %36, %subview[%c0] : memref<1xf32, strided<[1]>>
            %37 = scf.if %35 -> (i32) {
              %38 = arith.muli %22, %c7_i32 : i32
              %39 = arith.addi %7, %38 : i32
              %40 = arith.addi %39, %11 : i32
              %41 = arith.addi %40, %27 : i32
              scf.yield %41 : i32
            } else {
              %38 = memref.load %subview_4[%c0] : memref<1xi32, strided<[1]>>
              scf.yield %38 : i32
            }
            memref.store %37, %subview_4[%c0] : memref<1xi32, strided<[1]>>
          }
        }
      }
      %15 = arith.index_cast %1 : i32 to index
      %16 = arith.index_cast %4 : i32 to index
      %17 = arith.index_cast %10 : i32 to index
      %18 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
      %19 = arith.truncf %18 : f32 to f16
      memref.store %19, %arg1[%15, %16, %17] : memref<2x3x2xf16>
      %20 = memref.load %subview_4[%c0] : memref<1xi32, strided<[1]>>
      %21 = arith.extsi %20 : i32 to i64
      memref.store %21, %arg2[%15, %16, %17] : memref<2x3x2xi64>
      scf.reduce 
    }
    return
  }
}

