module {
  func.func @tilelang_entry(%arg0: memref<1x2x5x7xf16>, %arg1: memref<1x2x3x2xf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<256xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_0 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_1 = arith.constant 0 : index
      %c1_i32_2 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_2 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg3 = %c0_1 to %1 step %c1_3 {
        %c0_4 = arith.constant 0 : index
        %c256_i32 = arith.constant 256 : i32
        %2 = arith.index_cast %c256_i32 : i32 to index
        %c1_5 = arith.constant 1 : index
        scf.for %arg4 = %c0_4 to %2 step %c1_5 {
          %cst = arith.constant 0.000000e+00 : f32
          memref.store %cst, %alloca[%arg4] : memref<256xf32>
        }
        %3 = arith.index_cast %c0_i32_0 : i32 to index
        %subview = memref.subview %alloca[%3] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_i32_6 = arith.constant 0 : i32
        %4 = arith.index_cast %c0_i32_6 : i32 to index
        %c256_i32_7 = arith.constant 256 : i32
        %5 = arith.index_cast %c256_i32_7 : i32 to index
        %c1_8 = arith.constant 1 : index
        %6 = arith.addi %4, %5 : index
        scf.parallel (%arg4) = (%4) to (%6) step (%c1_8) {
          %7 = arith.index_cast %arg4 : index to i32
          %c12_i32 = arith.constant 12 : i32
          %8 = arith.cmpi slt, %7, %c12_i32 : i32
          scf.if %8 {
            %c0_i32_9 = arith.constant 0 : i32
            %9 = arith.index_cast %c0_i32_9 : i32 to index
            %cst = arith.constant 0.000000e+00 : f32
            memref.store %cst, %subview[%9] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_10 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_10 : i32 to index
            %c3_i32 = arith.constant 3 : i32
            %11 = arith.index_cast %c3_i32 : i32 to index
            %c1_11 = arith.constant 1 : index
            %12 = arith.addi %10, %11 : index
            scf.for %arg5 = %10 to %12 step %c1_11 {
              %c0_i32_21 = arith.constant 0 : i32
              %45 = arith.index_cast %c0_i32_21 : i32 to index
              %c4_i32_22 = arith.constant 4 : i32
              %46 = arith.index_cast %c4_i32_22 : i32 to index
              %c1_23 = arith.constant 1 : index
              %47 = arith.addi %45, %46 : index
              scf.for %arg6 = %45 to %47 step %c1_23 {
                %48 = arith.index_cast %arg4 : index to i32
                %c6_i32_24 = arith.constant 6 : i32
                %49 = arith.floordivsi %48, %c6_i32_24 : i32
                %50 = arith.muli %49, %c6_i32_24 : i32
                %51 = arith.subi %48, %50 : i32
                %c2_i32_25 = arith.constant 2 : i32
                %52 = arith.floordivsi %51, %c2_i32_25 : i32
                %c5_i32 = arith.constant 5 : i32
                %53 = arith.muli %52, %c5_i32 : i32
                %c3_i32_26 = arith.constant 3 : i32
                %54 = arith.floordivsi %53, %c3_i32_26 : i32
                %55 = arith.index_cast %arg5 : index to i32
                %56 = arith.addi %54, %55 : i32
                %57 = arith.index_cast %arg4 : index to i32
                %c6_i32_27 = arith.constant 6 : i32
                %58 = arith.floordivsi %57, %c6_i32_27 : i32
                %59 = arith.muli %58, %c6_i32_27 : i32
                %60 = arith.subi %57, %59 : i32
                %c2_i32_28 = arith.constant 2 : i32
                %61 = arith.floordivsi %60, %c2_i32_28 : i32
                %c5_i32_29 = arith.constant 5 : i32
                %62 = arith.muli %61, %c5_i32_29 : i32
                %c7_i32_30 = arith.constant 7 : i32
                %63 = arith.addi %62, %c7_i32_30 : i32
                %c3_i32_31 = arith.constant 3 : i32
                %64 = arith.floordivsi %63, %c3_i32_31 : i32
                %65 = arith.cmpi slt, %56, %64 : i32
                scf.if %65 {
                  %c0_i32_32 = arith.constant 0 : i32
                  %66 = arith.index_cast %c0_i32_32 : i32 to index
                  %c0_i32_33 = arith.constant 0 : i32
                  %67 = arith.index_cast %c0_i32_33 : i32 to index
                  %68 = memref.load %subview[%67] : memref<1xf32, strided<[1], offset: ?>>
                  %c0_i32_34 = arith.constant 0 : i32
                  %69 = arith.index_cast %c0_i32_34 : i32 to index
                  %70 = arith.index_cast %arg4 : index to i32
                  %c6_i32_35 = arith.constant 6 : i32
                  %71 = arith.floordivsi %70, %c6_i32_35 : i32
                  %72 = arith.index_cast %71 : i32 to index
                  %73 = arith.index_cast %arg4 : index to i32
                  %c6_i32_36 = arith.constant 6 : i32
                  %74 = arith.floordivsi %73, %c6_i32_36 : i32
                  %75 = arith.muli %74, %c6_i32_36 : i32
                  %76 = arith.subi %73, %75 : i32
                  %c2_i32_37 = arith.constant 2 : i32
                  %77 = arith.floordivsi %76, %c2_i32_37 : i32
                  %c5_i32_38 = arith.constant 5 : i32
                  %78 = arith.muli %77, %c5_i32_38 : i32
                  %c3_i32_39 = arith.constant 3 : i32
                  %79 = arith.floordivsi %78, %c3_i32_39 : i32
                  %80 = arith.index_cast %arg5 : index to i32
                  %81 = arith.addi %79, %80 : i32
                  %82 = arith.index_cast %81 : i32 to index
                  %83 = arith.index_cast %arg4 : index to i32
                  %c2_i32_40 = arith.constant 2 : i32
                  %84 = arith.floordivsi %83, %c2_i32_40 : i32
                  %85 = arith.muli %84, %c2_i32_40 : i32
                  %86 = arith.subi %83, %85 : i32
                  %c3_i32_41 = arith.constant 3 : i32
                  %87 = arith.muli %86, %c3_i32_41 : i32
                  %88 = arith.index_cast %arg6 : index to i32
                  %89 = arith.addi %87, %88 : i32
                  %90 = arith.index_cast %89 : i32 to index
                  %91 = memref.load %arg0[%69, %72, %82, %90] : memref<1x2x5x7xf16>
                  %92 = arith.extf %91 : f16 to f32
                  %93 = arith.addf %68, %92 : f32
                  memref.store %93, %subview[%66] : memref<1xf32, strided<[1], offset: ?>>
                }
              }
            }
            %c0_i32_12 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_12 : i32 to index
            %14 = arith.index_cast %arg4 : index to i32
            %c6_i32 = arith.constant 6 : i32
            %15 = arith.floordivsi %14, %c6_i32 : i32
            %16 = arith.index_cast %15 : i32 to index
            %17 = arith.index_cast %arg4 : index to i32
            %c6_i32_13 = arith.constant 6 : i32
            %18 = arith.floordivsi %17, %c6_i32_13 : i32
            %19 = arith.muli %18, %c6_i32_13 : i32
            %20 = arith.subi %17, %19 : i32
            %c2_i32 = arith.constant 2 : i32
            %21 = arith.floordivsi %20, %c2_i32 : i32
            %22 = arith.index_cast %21 : i32 to index
            %23 = arith.index_cast %arg4 : index to i32
            %c2_i32_14 = arith.constant 2 : i32
            %24 = arith.floordivsi %23, %c2_i32_14 : i32
            %25 = arith.muli %24, %c2_i32_14 : i32
            %26 = arith.subi %23, %25 : i32
            %27 = arith.index_cast %26 : i32 to index
            %c0_i32_15 = arith.constant 0 : i32
            %28 = arith.index_cast %c0_i32_15 : i32 to index
            %29 = memref.load %subview[%28] : memref<1xf32, strided<[1], offset: ?>>
            %30 = arith.index_cast %arg4 : index to i32
            %c6_i32_16 = arith.constant 6 : i32
            %31 = arith.floordivsi %30, %c6_i32_16 : i32
            %32 = arith.muli %31, %c6_i32_16 : i32
            %33 = arith.subi %30, %32 : i32
            %c2_i32_17 = arith.constant 2 : i32
            %34 = arith.floordivsi %33, %c2_i32_17 : i32
            %c2_i32_18 = arith.constant 2 : i32
            %35 = arith.muli %34, %c2_i32_18 : i32
            %c3_i32_19 = arith.constant 3 : i32
            %36 = arith.floordivsi %35, %c3_i32_19 : i32
            %37 = arith.muli %36, %c3_i32_19 : i32
            %38 = arith.subi %35, %37 : i32
            %c7_i32 = arith.constant 7 : i32
            %39 = arith.addi %38, %c7_i32 : i32
            %c3_i32_20 = arith.constant 3 : i32
            %40 = arith.floordivsi %39, %c3_i32_20 : i32
            %c4_i32 = arith.constant 4 : i32
            %41 = arith.muli %40, %c4_i32 : i32
            %42 = arith.sitofp %41 : i32 to f32
            %43 = arith.divf %29, %42 : f32
            %44 = arith.truncf %43 : f32 to f16
            memref.store %44, %arg1[%13, %16, %22, %27] : memref<1x2x3x2xf16>
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
