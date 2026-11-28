module {
  func.func @tilelang_entry(%arg0: memref<1x2x5x7xf16>, %arg1: memref<1x2x3x2xf16>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c3 = arith.constant 3 : index
    %c256 = arith.constant 256 : index
    %c7_i32 = arith.constant 7 : i32
    %c5_i32 = arith.constant 5 : i32
    %c2_i32 = arith.constant 2 : i32
    %c6_i32 = arith.constant 6 : i32
    %c4_i32 = arith.constant 4 : i32
    %c3_i32 = arith.constant 3 : i32
    %c12_i32 = arith.constant 12 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<256xf32>
    scf.for %arg2 = %c0 to %c256 step %c1 {
      memref.store %cst, %alloca[%arg2] : memref<256xf32>
    }
    %subview = memref.subview %alloca[0] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1]>>
    scf.parallel (%arg2) = (%c0) to (%c256) step (%c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.cmpi slt, %0, %c12_i32 : i32
      scf.if %1 {
        memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1]>>
        %2 = arith.floordivsi %0, %c6_i32 : i32
        %3 = arith.muli %2, %c6_i32 : i32
        %4 = arith.subi %0, %3 : i32
        %5 = arith.floordivsi %4, %c2_i32 : i32
        %6 = arith.muli %5, %c5_i32 : i32
        %7 = arith.floordivsi %6, %c3_i32 : i32
        %8 = arith.addi %6, %c7_i32 : i32
        %9 = arith.floordivsi %8, %c3_i32 : i32
        scf.for %arg3 = %c0 to %c3 step %c1 {
          %27 = arith.index_cast %arg3 : index to i32
          %28 = arith.addi %7, %27 : i32
          %29 = arith.cmpi slt, %28, %9 : i32
          scf.for %arg4 = %c0 to %c4 step %c1 {
            scf.if %29 {
              %30 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
              %31 = arith.index_cast %2 : i32 to index
              %32 = arith.index_cast %28 : i32 to index
              %33 = arith.floordivsi %0, %c2_i32 : i32
              %34 = arith.muli %33, %c2_i32 : i32
              %35 = arith.subi %0, %34 : i32
              %36 = arith.muli %35, %c3_i32 : i32
              %37 = arith.index_cast %arg4 : index to i32
              %38 = arith.addi %36, %37 : i32
              %39 = arith.index_cast %38 : i32 to index
              %40 = memref.load %arg0[%c0, %31, %32, %39] : memref<1x2x5x7xf16>
              %41 = arith.extf %40 : f16 to f32
              %42 = arith.addf %30, %41 : f32
              memref.store %42, %subview[%c0] : memref<1xf32, strided<[1]>>
            }
          }
        }
        %10 = arith.index_cast %2 : i32 to index
        %11 = arith.index_cast %5 : i32 to index
        %12 = arith.floordivsi %0, %c2_i32 : i32
        %13 = arith.muli %12, %c2_i32 : i32
        %14 = arith.subi %0, %13 : i32
        %15 = arith.index_cast %14 : i32 to index
        %16 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        %17 = arith.muli %5, %c2_i32 : i32
        %18 = arith.floordivsi %17, %c3_i32 : i32
        %19 = arith.muli %18, %c3_i32 : i32
        %20 = arith.subi %17, %19 : i32
        %21 = arith.addi %20, %c7_i32 : i32
        %22 = arith.floordivsi %21, %c3_i32 : i32
        %23 = arith.muli %22, %c4_i32 : i32
        %24 = arith.sitofp %23 : i32 to f32
        %25 = arith.divf %16, %24 : f32
        %26 = arith.truncf %25 : f32 to f16
        memref.store %26, %arg1[%c0, %10, %11, %15] : memref<1x2x3x2xf16>
      }
      scf.reduce 
    }
    return
  }
}

