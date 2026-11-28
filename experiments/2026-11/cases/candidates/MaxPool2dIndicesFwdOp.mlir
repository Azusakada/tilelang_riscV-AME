module {
  func.func @tilelang_entry(%arg0: memref<2x4x4xf32>, %arg1: memref<2x2x2xf32>, %arg2: memref<2x2x2xi64>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %cst = arith.constant 0xFF800000 : f32
    %c512 = arith.constant 512 : index
    %c128 = arith.constant 128 : index
    %c16_i32 = arith.constant 16 : i32
    %c4_i32 = arith.constant 4 : i32
    %c2_i32 = arith.constant 2 : i32
    %c8_i32 = arith.constant 8 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %c0_i32 = arith.constant 0 : i32
    %alloca = memref.alloca() : memref<128xi32>
    %alloca_1 = memref.alloca() : memref<128xf32>
    scf.for %arg3 = %c0 to %c128 step %c1 {
      memref.store %cst_0, %alloca_1[%arg3] : memref<128xf32>
    }
    %subview = memref.subview %alloca_1[0] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg3 = %c0 to %c128 step %c1 {
      memref.store %c0_i32, %alloca[%arg3] : memref<128xi32>
    }
    %subview_2 = memref.subview %alloca[0] [1] [1] : memref<128xi32> to memref<1xi32, strided<[1]>>
    scf.parallel (%arg3) = (%c0) to (%c512) step (%c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.cmpi slt, %0, %c8_i32 : i32
      scf.if %1 {
        memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1]>>
        %2 = arith.floordivsi %0, %c2_i32 : i32
        %3 = arith.muli %2, %c2_i32 : i32
        %4 = arith.floordivsi %0, %c4_i32 : i32
        %5 = arith.muli %4, %c4_i32 : i32
        %6 = arith.subi %3, %5 : i32
        %7 = arith.cmpi sgt, %6, %c0_i32 : i32
        %8 = arith.select %7, %6, %c0_i32 : i32
        %9 = arith.muli %8, %c4_i32 : i32
        %10 = arith.subi %0, %3 : i32
        %11 = arith.muli %10, %c2_i32 : i32
        %12 = arith.addi %9, %11 : i32
        memref.store %12, %subview_2[%c0] : memref<1xi32, strided<[1]>>
        %13 = arith.index_cast %4 : i32 to index
        scf.for %arg4 = %c0 to %c2 step %c1 {
          %21 = arith.index_cast %arg4 : index to i32
          %22 = arith.addi %3, %21 : i32
          %23 = arith.subi %22, %5 : i32
          %24 = arith.index_cast %23 : i32 to index
          scf.for %arg5 = %c0 to %c2 step %c1 {
            %25 = arith.index_cast %arg5 : index to i32
            %26 = arith.addi %11, %25 : i32
            %27 = arith.index_cast %26 : i32 to index
            %28 = memref.load %arg0[%13, %24, %27] : memref<2x4x4xf32>
            %29 = arith.cmpf uno, %28, %28 : f32
            %30 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
            %31 = arith.cmpf olt, %30, %28 : f32
            %32 = arith.ori %29, %31 : i1
            %33 = scf.if %32 -> (f32) {
              scf.yield %28 : f32
            } else {
              %35 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
              scf.yield %35 : f32
            }
            memref.store %33, %subview[%c0] : memref<1xf32, strided<[1]>>
            %34 = scf.if %32 -> (i32) {
              %35 = arith.muli %2, %c8_i32 : i32
              %36 = arith.muli %21, %c4_i32 : i32
              %37 = arith.addi %35, %36 : i32
              %38 = arith.addi %37, %11 : i32
              %39 = arith.addi %38, %25 : i32
              %40 = arith.muli %4, %c16_i32 : i32
              %41 = arith.subi %39, %40 : i32
              scf.yield %41 : i32
            } else {
              %35 = memref.load %subview_2[%c0] : memref<1xi32, strided<[1]>>
              scf.yield %35 : i32
            }
            memref.store %34, %subview_2[%c0] : memref<1xi32, strided<[1]>>
          }
        }
        %14 = arith.muli %4, %c2_i32 : i32
        %15 = arith.subi %2, %14 : i32
        %16 = arith.index_cast %15 : i32 to index
        %17 = arith.index_cast %10 : i32 to index
        %18 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        memref.store %18, %arg1[%13, %16, %17] : memref<2x2x2xf32>
        %19 = memref.load %subview_2[%c0] : memref<1xi32, strided<[1]>>
        %20 = arith.extsi %19 : i32 to i64
        memref.store %20, %arg2[%13, %16, %17] : memref<2x2x2xi64>
      }
      scf.reduce 
    }
    return
  }
}

