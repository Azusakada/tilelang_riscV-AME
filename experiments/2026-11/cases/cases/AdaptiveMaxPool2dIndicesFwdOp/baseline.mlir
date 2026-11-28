module {
  func.func @tilelang_entry(%arg0: memref<2x5x7xf16>, %arg1: memref<2x3x2xf16>, %arg2: memref<2x3x2xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xi32>
    %alloca_0 = memref.alloca() : memref<128xf32>
    %alloca_1 = memref.alloca() : memref<2x5x7xf16>
    %c0_i32 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f16
    linalg.fill ins(%cst : f16) outs(%alloca_1 : memref<2x5x7xf16>)
    %c0_i32_2 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_3 = arith.constant 0 : index
      %c1_i32_4 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_4 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg4 = %c0_3 to %1 step %c1_5 {
        %c0_6 = arith.constant 0 : index
        %c128_i32 = arith.constant 128 : i32
        %2 = arith.index_cast %c128_i32 : i32 to index
        %c1_7 = arith.constant 1 : index
        scf.for %arg5 = %c0_6 to %2 step %c1_7 {
          %cst_16 = arith.constant 0.000000e+00 : f32
          memref.store %cst_16, %alloca_0[%arg5] : memref<128xf32>
        }
        %3 = arith.index_cast %c0_i32_2 : i32 to index
        %subview = memref.subview %alloca_0[%3] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_8 = arith.constant 0 : index
        %c128_i32_9 = arith.constant 128 : i32
        %4 = arith.index_cast %c128_i32_9 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg5 = %c0_8 to %4 step %c1_10 {
          %c0_i32_16 = arith.constant 0 : i32
          memref.store %c0_i32_16, %alloca[%arg5] : memref<128xi32>
        }
        %5 = arith.index_cast %c0_i32_2 : i32 to index
        %subview_11 = memref.subview %alloca[%5] [1] [1] : memref<128xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_12 = memref.subview %arg0[0, 0, 0] [2, 5, 7] [1, 1, 1] : memref<2x5x7xf16> to memref<2x5x7xf16, strided<[35, 7, 1]>>
        %subview_13 = memref.subview %alloca_1[0, 0, 0] [2, 5, 7] [1, 1, 1] : memref<2x5x7xf16> to memref<2x5x7xf16, strided<[35, 7, 1]>>
        memref.copy %subview_12, %subview_13 : memref<2x5x7xf16, strided<[35, 7, 1]>> to memref<2x5x7xf16, strided<[35, 7, 1]>>
        %c0_i32_14 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_14 : i32 to index
        %c12_i32 = arith.constant 12 : i32
        %7 = arith.index_cast %c12_i32 : i32 to index
        %c1_15 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg5) = (%6) to (%8) step (%c1_15) {
          %c0_i32_16 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_16 : i32 to index
          %cst_17 = arith.constant 0x7F800000 : f32
          %cst_18 = arith.constant -1.000000e+00 : f32
          %10 = arith.mulf %cst_17, %cst_18 : f32
          memref.store %10, %subview[%9] : memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_19 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_19 : i32 to index
          %12 = arith.index_cast %arg5 : index to i32
          %c6_i32 = arith.constant 6 : i32
          %13 = arith.floordivsi %12, %c6_i32 : i32
          %14 = arith.muli %13, %c6_i32 : i32
          %15 = arith.subi %12, %14 : i32
          %c2_i32 = arith.constant 2 : i32
          %16 = arith.floordivsi %15, %c2_i32 : i32
          %c5_i32 = arith.constant 5 : i32
          %17 = arith.muli %16, %c5_i32 : i32
          %c3_i32 = arith.constant 3 : i32
          %18 = arith.floordivsi %17, %c3_i32 : i32
          %c7_i32 = arith.constant 7 : i32
          %19 = arith.muli %18, %c7_i32 : i32
          %20 = arith.index_cast %arg5 : index to i32
          %c2_i32_20 = arith.constant 2 : i32
          %21 = arith.floordivsi %20, %c2_i32_20 : i32
          %22 = arith.muli %21, %c2_i32_20 : i32
          %23 = arith.subi %20, %22 : i32
          %c3_i32_21 = arith.constant 3 : i32
          %24 = arith.muli %23, %c3_i32_21 : i32
          %25 = arith.addi %19, %24 : i32
          memref.store %25, %subview_11[%11] : memref<1xi32, strided<[1], offset: ?>>
          %c0_i32_22 = arith.constant 0 : i32
          %26 = arith.index_cast %c0_i32_22 : i32 to index
          %c3_i32_23 = arith.constant 3 : i32
          %27 = arith.index_cast %c3_i32_23 : i32 to index
          %c1_24 = arith.constant 1 : index
          %28 = arith.addi %26, %27 : index
          scf.for %arg6 = %26 to %28 step %c1_24 {
            %63 = arith.index_cast %arg5 : index to i32
            %c6_i32_35 = arith.constant 6 : i32
            %64 = arith.floordivsi %63, %c6_i32_35 : i32
            %65 = arith.muli %64, %c6_i32_35 : i32
            %66 = arith.subi %63, %65 : i32
            %c2_i32_36 = arith.constant 2 : i32
            %67 = arith.floordivsi %66, %c2_i32_36 : i32
            %c5_i32_37 = arith.constant 5 : i32
            %68 = arith.muli %67, %c5_i32_37 : i32
            %c3_i32_38 = arith.constant 3 : i32
            %69 = arith.floordivsi %68, %c3_i32_38 : i32
            %70 = arith.index_cast %arg6 : index to i32
            %71 = arith.addi %69, %70 : i32
            %72 = arith.index_cast %arg5 : index to i32
            %c6_i32_39 = arith.constant 6 : i32
            %73 = arith.floordivsi %72, %c6_i32_39 : i32
            %74 = arith.muli %73, %c6_i32_39 : i32
            %75 = arith.subi %72, %74 : i32
            %c2_i32_40 = arith.constant 2 : i32
            %76 = arith.floordivsi %75, %c2_i32_40 : i32
            %c5_i32_41 = arith.constant 5 : i32
            %77 = arith.muli %76, %c5_i32_41 : i32
            %c7_i32_42 = arith.constant 7 : i32
            %78 = arith.addi %77, %c7_i32_42 : i32
            %c3_i32_43 = arith.constant 3 : i32
            %79 = arith.floordivsi %78, %c3_i32_43 : i32
            %80 = arith.cmpi slt, %71, %79 : i32
            scf.if %80 {
              %c0_i32_44 = arith.constant 0 : i32
              %81 = arith.index_cast %c0_i32_44 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %82 = arith.index_cast %c4_i32 : i32 to index
              %c1_45 = arith.constant 1 : index
              %83 = arith.addi %81, %82 : index
              scf.for %arg7 = %81 to %83 step %c1_45 {
                %84 = arith.index_cast %arg5 : index to i32
                %c6_i32_46 = arith.constant 6 : i32
                %85 = arith.floordivsi %84, %c6_i32_46 : i32
                %86 = arith.index_cast %85 : i32 to index
                %87 = arith.index_cast %arg5 : index to i32
                %c6_i32_47 = arith.constant 6 : i32
                %88 = arith.floordivsi %87, %c6_i32_47 : i32
                %89 = arith.muli %88, %c6_i32_47 : i32
                %90 = arith.subi %87, %89 : i32
                %c2_i32_48 = arith.constant 2 : i32
                %91 = arith.floordivsi %90, %c2_i32_48 : i32
                %c5_i32_49 = arith.constant 5 : i32
                %92 = arith.muli %91, %c5_i32_49 : i32
                %c3_i32_50 = arith.constant 3 : i32
                %93 = arith.floordivsi %92, %c3_i32_50 : i32
                %94 = arith.index_cast %arg6 : index to i32
                %95 = arith.addi %93, %94 : i32
                %96 = arith.index_cast %95 : i32 to index
                %97 = arith.index_cast %arg5 : index to i32
                %c2_i32_51 = arith.constant 2 : i32
                %98 = arith.floordivsi %97, %c2_i32_51 : i32
                %99 = arith.muli %98, %c2_i32_51 : i32
                %100 = arith.subi %97, %99 : i32
                %c3_i32_52 = arith.constant 3 : i32
                %101 = arith.muli %100, %c3_i32_52 : i32
                %102 = arith.index_cast %arg7 : index to i32
                %103 = arith.addi %101, %102 : i32
                %104 = arith.index_cast %103 : i32 to index
                %105 = memref.load %alloca_1[%86, %96, %104] : memref<2x5x7xf16>
                %106 = arith.extf %105 : f16 to f32
                %107 = arith.cmpf uno, %106, %106 : f32
                %c0_i32_53 = arith.constant 0 : i32
                %108 = arith.index_cast %c0_i32_53 : i32 to index
                %109 = memref.load %subview[%108] : memref<1xf32, strided<[1], offset: ?>>
                %110 = arith.cmpf olt, %109, %106 : f32
                %111 = arith.ori %107, %110 : i1
                %c0_i32_54 = arith.constant 0 : i32
                %112 = arith.index_cast %c0_i32_54 : i32 to index
                %113 = scf.if %111 -> (f32) {
                  scf.yield %106 : f32
                } else {
                  %c0_i32_56 = arith.constant 0 : i32
                  %116 = arith.index_cast %c0_i32_56 : i32 to index
                  %117 = memref.load %subview[%116] : memref<1xf32, strided<[1], offset: ?>>
                  scf.yield %117 : f32
                }
                memref.store %113, %subview[%112] : memref<1xf32, strided<[1], offset: ?>>
                %c0_i32_55 = arith.constant 0 : i32
                %114 = arith.index_cast %c0_i32_55 : i32 to index
                %115 = scf.if %111 -> (i32) {
                  %116 = arith.index_cast %arg5 : index to i32
                  %c6_i32_56 = arith.constant 6 : i32
                  %117 = arith.floordivsi %116, %c6_i32_56 : i32
                  %118 = arith.muli %117, %c6_i32_56 : i32
                  %119 = arith.subi %116, %118 : i32
                  %c2_i32_57 = arith.constant 2 : i32
                  %120 = arith.floordivsi %119, %c2_i32_57 : i32
                  %c5_i32_58 = arith.constant 5 : i32
                  %121 = arith.muli %120, %c5_i32_58 : i32
                  %c3_i32_59 = arith.constant 3 : i32
                  %122 = arith.floordivsi %121, %c3_i32_59 : i32
                  %c7_i32_60 = arith.constant 7 : i32
                  %123 = arith.muli %122, %c7_i32_60 : i32
                  %124 = arith.index_cast %arg6 : index to i32
                  %c7_i32_61 = arith.constant 7 : i32
                  %125 = arith.muli %124, %c7_i32_61 : i32
                  %126 = arith.addi %123, %125 : i32
                  %127 = arith.index_cast %arg5 : index to i32
                  %c2_i32_62 = arith.constant 2 : i32
                  %128 = arith.floordivsi %127, %c2_i32_62 : i32
                  %129 = arith.muli %128, %c2_i32_62 : i32
                  %130 = arith.subi %127, %129 : i32
                  %c3_i32_63 = arith.constant 3 : i32
                  %131 = arith.muli %130, %c3_i32_63 : i32
                  %132 = arith.addi %126, %131 : i32
                  %133 = arith.index_cast %arg7 : index to i32
                  %134 = arith.addi %132, %133 : i32
                  scf.yield %134 : i32
                } else {
                  %c0_i32_56 = arith.constant 0 : i32
                  %116 = arith.index_cast %c0_i32_56 : i32 to index
                  %117 = memref.load %subview_11[%116] : memref<1xi32, strided<[1], offset: ?>>
                  scf.yield %117 : i32
                }
                memref.store %115, %subview_11[%114] : memref<1xi32, strided<[1], offset: ?>>
              }
            }
          }
          %29 = arith.index_cast %arg5 : index to i32
          %c6_i32_25 = arith.constant 6 : i32
          %30 = arith.floordivsi %29, %c6_i32_25 : i32
          %31 = arith.index_cast %30 : i32 to index
          %32 = arith.index_cast %arg5 : index to i32
          %c6_i32_26 = arith.constant 6 : i32
          %33 = arith.floordivsi %32, %c6_i32_26 : i32
          %34 = arith.muli %33, %c6_i32_26 : i32
          %35 = arith.subi %32, %34 : i32
          %c2_i32_27 = arith.constant 2 : i32
          %36 = arith.floordivsi %35, %c2_i32_27 : i32
          %37 = arith.index_cast %36 : i32 to index
          %38 = arith.index_cast %arg5 : index to i32
          %c2_i32_28 = arith.constant 2 : i32
          %39 = arith.floordivsi %38, %c2_i32_28 : i32
          %40 = arith.muli %39, %c2_i32_28 : i32
          %41 = arith.subi %38, %40 : i32
          %42 = arith.index_cast %41 : i32 to index
          %c0_i32_29 = arith.constant 0 : i32
          %43 = arith.index_cast %c0_i32_29 : i32 to index
          %44 = memref.load %subview[%43] : memref<1xf32, strided<[1], offset: ?>>
          %45 = arith.truncf %44 : f32 to f16
          memref.store %45, %arg1[%31, %37, %42] : memref<2x3x2xf16>
          %46 = arith.index_cast %arg5 : index to i32
          %c6_i32_30 = arith.constant 6 : i32
          %47 = arith.floordivsi %46, %c6_i32_30 : i32
          %48 = arith.index_cast %47 : i32 to index
          %49 = arith.index_cast %arg5 : index to i32
          %c6_i32_31 = arith.constant 6 : i32
          %50 = arith.floordivsi %49, %c6_i32_31 : i32
          %51 = arith.muli %50, %c6_i32_31 : i32
          %52 = arith.subi %49, %51 : i32
          %c2_i32_32 = arith.constant 2 : i32
          %53 = arith.floordivsi %52, %c2_i32_32 : i32
          %54 = arith.index_cast %53 : i32 to index
          %55 = arith.index_cast %arg5 : index to i32
          %c2_i32_33 = arith.constant 2 : i32
          %56 = arith.floordivsi %55, %c2_i32_33 : i32
          %57 = arith.muli %56, %c2_i32_33 : i32
          %58 = arith.subi %55, %57 : i32
          %59 = arith.index_cast %58 : i32 to index
          %c0_i32_34 = arith.constant 0 : i32
          %60 = arith.index_cast %c0_i32_34 : i32 to index
          %61 = memref.load %subview_11[%60] : memref<1xi32, strided<[1], offset: ?>>
          %62 = arith.extsi %61 : i32 to i64
          memref.store %62, %arg2[%48, %54, %59] : memref<2x3x2xi64>
          scf.reduce 
        }
      }
    }
    return
  }
}
