module {
  func.func @tilelang_entry(%arg0: memref<2x5x7xf16>, %arg1: memref<2x3x2xf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xf32>
    %alloca_0 = memref.alloca() : memref<2x5x7xf16>
    %c0_i32 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f16
    linalg.fill ins(%cst : f16) outs(%alloca_0 : memref<2x5x7xf16>)
    %c0_i32_1 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_2 = arith.constant 0 : index
      %c1_i32_3 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg3 = %c0_2 to %1 step %c1_4 {
        %c0_5 = arith.constant 0 : index
        %c128_i32 = arith.constant 128 : i32
        %2 = arith.index_cast %c128_i32 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg4 = %c0_5 to %2 step %c1_6 {
          %cst_11 = arith.constant 0.000000e+00 : f32
          memref.store %cst_11, %alloca[%arg4] : memref<128xf32>
        }
        %3 = arith.index_cast %c0_i32_1 : i32 to index
        %subview = memref.subview %alloca[%3] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_7 = memref.subview %arg0[0, 0, 0] [2, 5, 7] [1, 1, 1] : memref<2x5x7xf16> to memref<2x5x7xf16, strided<[35, 7, 1]>>
        %subview_8 = memref.subview %alloca_0[0, 0, 0] [2, 5, 7] [1, 1, 1] : memref<2x5x7xf16> to memref<2x5x7xf16, strided<[35, 7, 1]>>
        memref.copy %subview_7, %subview_8 : memref<2x5x7xf16, strided<[35, 7, 1]>> to memref<2x5x7xf16, strided<[35, 7, 1]>>
        %c0_i32_9 = arith.constant 0 : i32
        %4 = arith.index_cast %c0_i32_9 : i32 to index
        %c12_i32 = arith.constant 12 : i32
        %5 = arith.index_cast %c12_i32 : i32 to index
        %c1_10 = arith.constant 1 : index
        %6 = arith.addi %4, %5 : index
        scf.parallel (%arg4) = (%4) to (%6) step (%c1_10) {
          %c0_i32_11 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_11 : i32 to index
          %cst_12 = arith.constant 0x7F800000 : f32
          %cst_13 = arith.constant -1.000000e+00 : f32
          %8 = arith.mulf %cst_12, %cst_13 : f32
          memref.store %8, %subview[%7] : memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_14 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_14 : i32 to index
          %c3_i32 = arith.constant 3 : i32
          %10 = arith.index_cast %c3_i32 : i32 to index
          %c1_15 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.for %arg5 = %9 to %11 step %c1_15 {
            %29 = arith.index_cast %arg4 : index to i32
            %c6_i32_19 = arith.constant 6 : i32
            %30 = arith.floordivsi %29, %c6_i32_19 : i32
            %31 = arith.muli %30, %c6_i32_19 : i32
            %32 = arith.subi %29, %31 : i32
            %c2_i32_20 = arith.constant 2 : i32
            %33 = arith.floordivsi %32, %c2_i32_20 : i32
            %c5_i32 = arith.constant 5 : i32
            %34 = arith.muli %33, %c5_i32 : i32
            %c3_i32_21 = arith.constant 3 : i32
            %35 = arith.floordivsi %34, %c3_i32_21 : i32
            %36 = arith.index_cast %arg5 : index to i32
            %37 = arith.addi %35, %36 : i32
            %38 = arith.index_cast %arg4 : index to i32
            %c6_i32_22 = arith.constant 6 : i32
            %39 = arith.floordivsi %38, %c6_i32_22 : i32
            %40 = arith.muli %39, %c6_i32_22 : i32
            %41 = arith.subi %38, %40 : i32
            %c2_i32_23 = arith.constant 2 : i32
            %42 = arith.floordivsi %41, %c2_i32_23 : i32
            %c5_i32_24 = arith.constant 5 : i32
            %43 = arith.muli %42, %c5_i32_24 : i32
            %c7_i32 = arith.constant 7 : i32
            %44 = arith.addi %43, %c7_i32 : i32
            %c3_i32_25 = arith.constant 3 : i32
            %45 = arith.floordivsi %44, %c3_i32_25 : i32
            %46 = arith.cmpi slt, %37, %45 : i32
            scf.if %46 {
              %c0_i32_26 = arith.constant 0 : i32
              %47 = arith.index_cast %c0_i32_26 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %48 = arith.index_cast %c4_i32 : i32 to index
              %c1_27 = arith.constant 1 : index
              %49 = arith.addi %47, %48 : index
              scf.for %arg6 = %47 to %49 step %c1_27 {
                %50 = arith.index_cast %arg4 : index to i32
                %c6_i32_28 = arith.constant 6 : i32
                %51 = arith.floordivsi %50, %c6_i32_28 : i32
                %52 = arith.index_cast %51 : i32 to index
                %53 = arith.index_cast %arg4 : index to i32
                %c6_i32_29 = arith.constant 6 : i32
                %54 = arith.floordivsi %53, %c6_i32_29 : i32
                %55 = arith.muli %54, %c6_i32_29 : i32
                %56 = arith.subi %53, %55 : i32
                %c2_i32_30 = arith.constant 2 : i32
                %57 = arith.floordivsi %56, %c2_i32_30 : i32
                %c5_i32_31 = arith.constant 5 : i32
                %58 = arith.muli %57, %c5_i32_31 : i32
                %c3_i32_32 = arith.constant 3 : i32
                %59 = arith.floordivsi %58, %c3_i32_32 : i32
                %60 = arith.index_cast %arg5 : index to i32
                %61 = arith.addi %59, %60 : i32
                %62 = arith.index_cast %61 : i32 to index
                %63 = arith.index_cast %arg4 : index to i32
                %c2_i32_33 = arith.constant 2 : i32
                %64 = arith.floordivsi %63, %c2_i32_33 : i32
                %65 = arith.muli %64, %c2_i32_33 : i32
                %66 = arith.subi %63, %65 : i32
                %c3_i32_34 = arith.constant 3 : i32
                %67 = arith.muli %66, %c3_i32_34 : i32
                %68 = arith.index_cast %arg6 : index to i32
                %69 = arith.addi %67, %68 : i32
                %70 = arith.index_cast %69 : i32 to index
                %71 = memref.load %alloca_0[%52, %62, %70] : memref<2x5x7xf16>
                %72 = arith.extf %71 : f16 to f32
                %c0_i32_35 = arith.constant 0 : i32
                %73 = arith.index_cast %c0_i32_35 : i32 to index
                %74 = arith.cmpf uno, %72, %72 : f32
                %c0_i32_36 = arith.constant 0 : i32
                %75 = arith.index_cast %c0_i32_36 : i32 to index
                %76 = memref.load %subview[%75] : memref<1xf32, strided<[1], offset: ?>>
                %77 = arith.cmpf olt, %76, %72 : f32
                %78 = arith.ori %74, %77 : i1
                %79 = scf.if %78 -> (f32) {
                  scf.yield %72 : f32
                } else {
                  %c0_i32_37 = arith.constant 0 : i32
                  %80 = arith.index_cast %c0_i32_37 : i32 to index
                  %81 = memref.load %subview[%80] : memref<1xf32, strided<[1], offset: ?>>
                  scf.yield %81 : f32
                }
                memref.store %79, %subview[%73] : memref<1xf32, strided<[1], offset: ?>>
              }
            }
          }
          %12 = arith.index_cast %arg4 : index to i32
          %c6_i32 = arith.constant 6 : i32
          %13 = arith.floordivsi %12, %c6_i32 : i32
          %14 = arith.index_cast %13 : i32 to index
          %15 = arith.index_cast %arg4 : index to i32
          %c6_i32_16 = arith.constant 6 : i32
          %16 = arith.floordivsi %15, %c6_i32_16 : i32
          %17 = arith.muli %16, %c6_i32_16 : i32
          %18 = arith.subi %15, %17 : i32
          %c2_i32 = arith.constant 2 : i32
          %19 = arith.floordivsi %18, %c2_i32 : i32
          %20 = arith.index_cast %19 : i32 to index
          %21 = arith.index_cast %arg4 : index to i32
          %c2_i32_17 = arith.constant 2 : i32
          %22 = arith.floordivsi %21, %c2_i32_17 : i32
          %23 = arith.muli %22, %c2_i32_17 : i32
          %24 = arith.subi %21, %23 : i32
          %25 = arith.index_cast %24 : i32 to index
          %c0_i32_18 = arith.constant 0 : i32
          %26 = arith.index_cast %c0_i32_18 : i32 to index
          %27 = memref.load %subview[%26] : memref<1xf32, strided<[1], offset: ?>>
          %28 = arith.truncf %27 : f32 to f16
          memref.store %28, %arg1[%14, %20, %25] : memref<2x3x2xf16>
          scf.reduce 
        }
      }
    }
    return
  }
}
