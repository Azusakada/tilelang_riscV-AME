module {
  func.func @tilelang_entry(%arg0: memref<2x3x3x3xf32>, %arg1: memref<2x2x2x2xf32>) attributes {llvm.emit_c_interface} {
    %c3 = arith.constant 3 : index
    %cst = arith.constant 0xFF800000 : f32
    %c8 = arith.constant 8 : index
    %c32 = arith.constant 32 : index
    %c2 = arith.constant 2 : index
    %c4_i32 = arith.constant 4 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1_i32 = arith.constant 1 : i32
    %c1 = arith.constant 1 : index
    %c2_i32 = arith.constant 2 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<32xf32>
    %subview = memref.subview %alloca[0] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg2 = %c0 to %c2 step %c1 {
      scf.for %arg3 = %c0 to %c32 step %c1 {
        memref.store %cst_0, %alloca[%arg3] : memref<32xf32>
      }
      scf.parallel (%arg3) = (%c0) to (%c8) step (%c1) {
        memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1]>>
        %0 = arith.index_cast %arg3 : index to i32
        %1 = arith.floordivsi %0, %c4_i32 : i32
        %2 = arith.muli %1, %c2_i32 : i32
        %3 = arith.floordivsi %0, %c2_i32 : i32
        %4 = arith.muli %3, %c2_i32 : i32
        %5 = arith.muli %1, %c4_i32 : i32
        %6 = arith.subi %0, %4 : i32
        %7 = arith.muli %6, %c2_i32 : i32
        scf.for %arg4 = %c0 to %c3 step %c1 {
          %13 = arith.index_cast %arg4 : index to i32
          %14 = arith.addi %2, %13 : i32
          %15 = arith.cmpi sge, %14, %c1_i32 : i32
          %16 = arith.cmpi slt, %14, %c4_i32 : i32
          %17 = arith.andi %15, %16 : i1
          scf.for %arg5 = %c0 to %c3 step %c1 {
            %18 = arith.index_cast %arg5 : index to i32
            %19 = arith.addi %4, %18 : i32
            %20 = arith.subi %19, %5 : i32
            %21 = arith.cmpi sge, %20, %c1_i32 : i32
            %22 = arith.andi %17, %21 : i1
            %23 = arith.cmpi slt, %20, %c4_i32 : i32
            %24 = arith.andi %22, %23 : i1
            scf.for %arg6 = %c0 to %c3 step %c1 {
              %25 = arith.index_cast %arg6 : index to i32
              %26 = arith.addi %7, %25 : i32
              %27 = arith.cmpi sge, %26, %c1_i32 : i32
              %28 = arith.andi %24, %27 : i1
              %29 = arith.cmpi slt, %26, %c4_i32 : i32
              %30 = arith.andi %28, %29 : i1
              scf.if %30 {
                %31 = arith.subi %14, %c1_i32 : i32
                %32 = arith.index_cast %31 : i32 to index
                %33 = arith.subi %20, %c1_i32 : i32
                %34 = arith.index_cast %33 : i32 to index
                %35 = arith.subi %26, %c1_i32 : i32
                %36 = arith.index_cast %35 : i32 to index
                %37 = memref.load %arg0[%arg2, %32, %34, %36] : memref<2x3x3x3xf32>
                %38 = arith.cmpf uno, %37, %37 : f32
                %39 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
                %40 = arith.cmpf olt, %39, %37 : f32
                %41 = arith.ori %38, %40 : i1
                %42 = scf.if %41 -> (f32) {
                  scf.yield %37 : f32
                } else {
                  %43 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
                  scf.yield %43 : f32
                }
                memref.store %42, %subview[%c0] : memref<1xf32, strided<[1]>>
              }
            }
          }
        }
        %8 = arith.index_cast %1 : i32 to index
        %9 = arith.subi %3, %2 : i32
        %10 = arith.index_cast %9 : i32 to index
        %11 = arith.index_cast %6 : i32 to index
        %12 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        memref.store %12, %arg1[%arg2, %8, %10, %11] : memref<2x2x2x2xf32>
        scf.reduce 
      }
    }
    return
  }
}

