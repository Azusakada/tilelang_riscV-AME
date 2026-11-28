module {
  func.func @tilelang_entry(%arg0: memref<2x4x4xf32>, %arg1: memref<2x2x2xf32>, %arg2: memref<2x2x2xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xi32>
    %alloca_0 = memref.alloca() : memref<128xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_2 = arith.constant 0 : index
      %c1_i32_3 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg4 = %c0_2 to %1 step %c1_4 {
        %c0_5 = arith.constant 0 : index
        %c128_i32 = arith.constant 128 : i32
        %2 = arith.index_cast %c128_i32 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg5 = %c0_5 to %2 step %c1_6 {
          %cst = arith.constant 0.000000e+00 : f32
          memref.store %cst, %alloca_0[%arg5] : memref<128xf32>
        }
        %3 = arith.index_cast %c0_i32_1 : i32 to index
        %subview = memref.subview %alloca_0[%3] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_7 = arith.constant 0 : index
        %c128_i32_8 = arith.constant 128 : i32
        %4 = arith.index_cast %c128_i32_8 : i32 to index
        %c1_9 = arith.constant 1 : index
        scf.for %arg5 = %c0_7 to %4 step %c1_9 {
          %c0_i32_13 = arith.constant 0 : i32
          memref.store %c0_i32_13, %alloca[%arg5] : memref<128xi32>
        }
        %5 = arith.index_cast %c0_i32_1 : i32 to index
        %subview_10 = memref.subview %alloca[%5] [1] [1] : memref<128xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_i32_11 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_11 : i32 to index
        %c512_i32 = arith.constant 512 : i32
        %7 = arith.index_cast %c512_i32 : i32 to index
        %c1_12 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg5) = (%6) to (%8) step (%c1_12) {
          %9 = arith.index_cast %arg5 : index to i32
          %c8_i32 = arith.constant 8 : i32
          %10 = arith.cmpi slt, %9, %c8_i32 : i32
          scf.if %10 {
            %c0_i32_13 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_13 : i32 to index
            %cst = arith.constant 0x7F800000 : f32
            %cst_14 = arith.constant -1.000000e+00 : f32
            %12 = arith.mulf %cst, %cst_14 : f32
            memref.store %12, %subview[%11] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_15 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_15 : i32 to index
            %14 = arith.index_cast %arg5 : index to i32
            %c2_i32 = arith.constant 2 : i32
            %15 = arith.floordivsi %14, %c2_i32 : i32
            %c2_i32_16 = arith.constant 2 : i32
            %16 = arith.muli %15, %c2_i32_16 : i32
            %17 = arith.index_cast %arg5 : index to i32
            %c4_i32 = arith.constant 4 : i32
            %18 = arith.floordivsi %17, %c4_i32 : i32
            %c4_i32_17 = arith.constant 4 : i32
            %19 = arith.muli %18, %c4_i32_17 : i32
            %20 = arith.subi %16, %19 : i32
            %c0_i32_18 = arith.constant 0 : i32
            %21 = arith.cmpi sgt, %20, %c0_i32_18 : i32
            %22 = arith.select %21, %20, %c0_i32_18 : i32
            %c4_i32_19 = arith.constant 4 : i32
            %23 = arith.muli %22, %c4_i32_19 : i32
            %24 = arith.index_cast %arg5 : index to i32
            %c2_i32_20 = arith.constant 2 : i32
            %25 = arith.floordivsi %24, %c2_i32_20 : i32
            %26 = arith.muli %25, %c2_i32_20 : i32
            %27 = arith.subi %24, %26 : i32
            %c2_i32_21 = arith.constant 2 : i32
            %28 = arith.muli %27, %c2_i32_21 : i32
            %29 = arith.addi %23, %28 : i32
            memref.store %29, %subview_10[%13] : memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_22 = arith.constant 0 : i32
            %30 = arith.index_cast %c0_i32_22 : i32 to index
            %c2_i32_23 = arith.constant 2 : i32
            %31 = arith.index_cast %c2_i32_23 : i32 to index
            %c1_24 = arith.constant 1 : index
            %32 = arith.addi %30, %31 : index
            scf.for %arg6 = %30 to %32 step %c1_24 {
              %c0_i32_37 = arith.constant 0 : i32
              %68 = arith.index_cast %c0_i32_37 : i32 to index
              %c2_i32_38 = arith.constant 2 : i32
              %69 = arith.index_cast %c2_i32_38 : i32 to index
              %c1_39 = arith.constant 1 : index
              %70 = arith.addi %68, %69 : index
              scf.for %arg7 = %68 to %70 step %c1_39 {
                %71 = arith.index_cast %arg5 : index to i32
                %c4_i32_40 = arith.constant 4 : i32
                %72 = arith.floordivsi %71, %c4_i32_40 : i32
                %73 = arith.index_cast %72 : i32 to index
                %74 = arith.index_cast %arg5 : index to i32
                %c2_i32_41 = arith.constant 2 : i32
                %75 = arith.floordivsi %74, %c2_i32_41 : i32
                %c2_i32_42 = arith.constant 2 : i32
                %76 = arith.muli %75, %c2_i32_42 : i32
                %77 = arith.index_cast %arg6 : index to i32
                %78 = arith.addi %76, %77 : i32
                %79 = arith.index_cast %arg5 : index to i32
                %c4_i32_43 = arith.constant 4 : i32
                %80 = arith.floordivsi %79, %c4_i32_43 : i32
                %c4_i32_44 = arith.constant 4 : i32
                %81 = arith.muli %80, %c4_i32_44 : i32
                %82 = arith.subi %78, %81 : i32
                %83 = arith.index_cast %82 : i32 to index
                %84 = arith.index_cast %arg5 : index to i32
                %c2_i32_45 = arith.constant 2 : i32
                %85 = arith.floordivsi %84, %c2_i32_45 : i32
                %86 = arith.muli %85, %c2_i32_45 : i32
                %87 = arith.subi %84, %86 : i32
                %c2_i32_46 = arith.constant 2 : i32
                %88 = arith.muli %87, %c2_i32_46 : i32
                %89 = arith.index_cast %arg7 : index to i32
                %90 = arith.addi %88, %89 : i32
                %91 = arith.index_cast %90 : i32 to index
                %92 = memref.load %arg0[%73, %83, %91] : memref<2x4x4xf32>
                %93 = arith.cmpf uno, %92, %92 : f32
                %c0_i32_47 = arith.constant 0 : i32
                %94 = arith.index_cast %c0_i32_47 : i32 to index
                %95 = memref.load %subview[%94] : memref<1xf32, strided<[1], offset: ?>>
                %96 = arith.cmpf olt, %95, %92 : f32
                %97 = arith.ori %93, %96 : i1
                %c0_i32_48 = arith.constant 0 : i32
                %98 = arith.index_cast %c0_i32_48 : i32 to index
                %99 = scf.if %97 -> (f32) {
                  scf.yield %92 : f32
                } else {
                  %c0_i32_50 = arith.constant 0 : i32
                  %102 = arith.index_cast %c0_i32_50 : i32 to index
                  %103 = memref.load %subview[%102] : memref<1xf32, strided<[1], offset: ?>>
                  scf.yield %103 : f32
                }
                memref.store %99, %subview[%98] : memref<1xf32, strided<[1], offset: ?>>
                %c0_i32_49 = arith.constant 0 : i32
                %100 = arith.index_cast %c0_i32_49 : i32 to index
                %101 = scf.if %97 -> (i32) {
                  %102 = arith.index_cast %arg5 : index to i32
                  %c2_i32_50 = arith.constant 2 : i32
                  %103 = arith.floordivsi %102, %c2_i32_50 : i32
                  %c8_i32_51 = arith.constant 8 : i32
                  %104 = arith.muli %103, %c8_i32_51 : i32
                  %105 = arith.index_cast %arg6 : index to i32
                  %c4_i32_52 = arith.constant 4 : i32
                  %106 = arith.muli %105, %c4_i32_52 : i32
                  %107 = arith.addi %104, %106 : i32
                  %108 = arith.index_cast %arg5 : index to i32
                  %c2_i32_53 = arith.constant 2 : i32
                  %109 = arith.floordivsi %108, %c2_i32_53 : i32
                  %110 = arith.muli %109, %c2_i32_53 : i32
                  %111 = arith.subi %108, %110 : i32
                  %c2_i32_54 = arith.constant 2 : i32
                  %112 = arith.muli %111, %c2_i32_54 : i32
                  %113 = arith.addi %107, %112 : i32
                  %114 = arith.index_cast %arg7 : index to i32
                  %115 = arith.addi %113, %114 : i32
                  %116 = arith.index_cast %arg5 : index to i32
                  %c4_i32_55 = arith.constant 4 : i32
                  %117 = arith.floordivsi %116, %c4_i32_55 : i32
                  %c16_i32 = arith.constant 16 : i32
                  %118 = arith.muli %117, %c16_i32 : i32
                  %119 = arith.subi %115, %118 : i32
                  scf.yield %119 : i32
                } else {
                  %c0_i32_50 = arith.constant 0 : i32
                  %102 = arith.index_cast %c0_i32_50 : i32 to index
                  %103 = memref.load %subview_10[%102] : memref<1xi32, strided<[1], offset: ?>>
                  scf.yield %103 : i32
                }
                memref.store %101, %subview_10[%100] : memref<1xi32, strided<[1], offset: ?>>
              }
            }
            %33 = arith.index_cast %arg5 : index to i32
            %c4_i32_25 = arith.constant 4 : i32
            %34 = arith.floordivsi %33, %c4_i32_25 : i32
            %35 = arith.index_cast %34 : i32 to index
            %36 = arith.index_cast %arg5 : index to i32
            %c2_i32_26 = arith.constant 2 : i32
            %37 = arith.floordivsi %36, %c2_i32_26 : i32
            %38 = arith.index_cast %arg5 : index to i32
            %c4_i32_27 = arith.constant 4 : i32
            %39 = arith.floordivsi %38, %c4_i32_27 : i32
            %c2_i32_28 = arith.constant 2 : i32
            %40 = arith.muli %39, %c2_i32_28 : i32
            %41 = arith.subi %37, %40 : i32
            %42 = arith.index_cast %41 : i32 to index
            %43 = arith.index_cast %arg5 : index to i32
            %c2_i32_29 = arith.constant 2 : i32
            %44 = arith.floordivsi %43, %c2_i32_29 : i32
            %45 = arith.muli %44, %c2_i32_29 : i32
            %46 = arith.subi %43, %45 : i32
            %47 = arith.index_cast %46 : i32 to index
            %c0_i32_30 = arith.constant 0 : i32
            %48 = arith.index_cast %c0_i32_30 : i32 to index
            %49 = memref.load %subview[%48] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %49, %arg1[%35, %42, %47] : memref<2x2x2xf32>
            %50 = arith.index_cast %arg5 : index to i32
            %c4_i32_31 = arith.constant 4 : i32
            %51 = arith.floordivsi %50, %c4_i32_31 : i32
            %52 = arith.index_cast %51 : i32 to index
            %53 = arith.index_cast %arg5 : index to i32
            %c2_i32_32 = arith.constant 2 : i32
            %54 = arith.floordivsi %53, %c2_i32_32 : i32
            %55 = arith.index_cast %arg5 : index to i32
            %c4_i32_33 = arith.constant 4 : i32
            %56 = arith.floordivsi %55, %c4_i32_33 : i32
            %c2_i32_34 = arith.constant 2 : i32
            %57 = arith.muli %56, %c2_i32_34 : i32
            %58 = arith.subi %54, %57 : i32
            %59 = arith.index_cast %58 : i32 to index
            %60 = arith.index_cast %arg5 : index to i32
            %c2_i32_35 = arith.constant 2 : i32
            %61 = arith.floordivsi %60, %c2_i32_35 : i32
            %62 = arith.muli %61, %c2_i32_35 : i32
            %63 = arith.subi %60, %62 : i32
            %64 = arith.index_cast %63 : i32 to index
            %c0_i32_36 = arith.constant 0 : i32
            %65 = arith.index_cast %c0_i32_36 : i32 to index
            %66 = memref.load %subview_10[%65] : memref<1xi32, strided<[1], offset: ?>>
            %67 = arith.extsi %66 : i32 to i64
            memref.store %67, %arg2[%52, %59, %64] : memref<2x2x2xi64>
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
