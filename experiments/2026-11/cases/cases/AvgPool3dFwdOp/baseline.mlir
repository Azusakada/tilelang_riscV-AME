module {
  func.func @tilelang_entry(%arg0: memref<2x4x4x2xf32>, %arg1: memref<2x2x2x1xf32>) attributes {llvm.emit_c_interface} {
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
          %c8_i32 = arith.constant 8 : i32
          %8 = arith.cmpi slt, %7, %c8_i32 : i32
          scf.if %8 {
            %c0_i32_9 = arith.constant 0 : i32
            %9 = arith.index_cast %c0_i32_9 : i32 to index
            %cst = arith.constant 0.000000e+00 : f32
            memref.store %cst, %subview[%9] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_10 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_10 : i32 to index
            %c2_i32 = arith.constant 2 : i32
            %11 = arith.index_cast %c2_i32 : i32 to index
            %c1_11 = arith.constant 1 : index
            %12 = arith.addi %10, %11 : index
            scf.for %arg5 = %10 to %12 step %c1_11 {
              %c0_i32_19 = arith.constant 0 : i32
              %32 = arith.index_cast %c0_i32_19 : i32 to index
              %c2_i32_20 = arith.constant 2 : i32
              %33 = arith.index_cast %c2_i32_20 : i32 to index
              %c1_21 = arith.constant 1 : index
              %34 = arith.addi %32, %33 : index
              scf.for %arg6 = %32 to %34 step %c1_21 {
                %c0_i32_22 = arith.constant 0 : i32
                %35 = arith.index_cast %c0_i32_22 : i32 to index
                %c2_i32_23 = arith.constant 2 : i32
                %36 = arith.index_cast %c2_i32_23 : i32 to index
                %c1_24 = arith.constant 1 : index
                %37 = arith.addi %35, %36 : index
                scf.for %arg7 = %35 to %37 step %c1_24 {
                  %c0_i32_25 = arith.constant 0 : i32
                  %38 = arith.index_cast %c0_i32_25 : i32 to index
                  %c0_i32_26 = arith.constant 0 : i32
                  %39 = arith.index_cast %c0_i32_26 : i32 to index
                  %40 = memref.load %subview[%39] : memref<1xf32, strided<[1], offset: ?>>
                  %41 = arith.index_cast %arg4 : index to i32
                  %c4_i32_27 = arith.constant 4 : i32
                  %42 = arith.floordivsi %41, %c4_i32_27 : i32
                  %43 = arith.index_cast %42 : i32 to index
                  %44 = arith.index_cast %arg4 : index to i32
                  %c2_i32_28 = arith.constant 2 : i32
                  %45 = arith.floordivsi %44, %c2_i32_28 : i32
                  %c2_i32_29 = arith.constant 2 : i32
                  %46 = arith.muli %45, %c2_i32_29 : i32
                  %47 = arith.index_cast %arg5 : index to i32
                  %48 = arith.addi %46, %47 : i32
                  %49 = arith.index_cast %arg4 : index to i32
                  %c4_i32_30 = arith.constant 4 : i32
                  %50 = arith.floordivsi %49, %c4_i32_30 : i32
                  %c4_i32_31 = arith.constant 4 : i32
                  %51 = arith.muli %50, %c4_i32_31 : i32
                  %52 = arith.subi %48, %51 : i32
                  %53 = arith.index_cast %52 : i32 to index
                  %54 = arith.index_cast %arg4 : index to i32
                  %c2_i32_32 = arith.constant 2 : i32
                  %55 = arith.floordivsi %54, %c2_i32_32 : i32
                  %56 = arith.muli %55, %c2_i32_32 : i32
                  %57 = arith.subi %54, %56 : i32
                  %c2_i32_33 = arith.constant 2 : i32
                  %58 = arith.muli %57, %c2_i32_33 : i32
                  %59 = arith.index_cast %arg6 : index to i32
                  %60 = arith.addi %58, %59 : i32
                  %61 = arith.index_cast %60 : i32 to index
                  %62 = memref.load %arg0[%43, %53, %61, %arg7] : memref<2x4x4x2xf32>
                  %63 = arith.addf %40, %62 : f32
                  memref.store %63, %subview[%38] : memref<1xf32, strided<[1], offset: ?>>
                }
              }
            }
            %c0_i32_12 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_12 : i32 to index
            %14 = memref.load %subview[%13] : memref<1xf32, strided<[1], offset: ?>>
            %15 = arith.index_cast %arg4 : index to i32
            %c4_i32 = arith.constant 4 : i32
            %16 = arith.floordivsi %15, %c4_i32 : i32
            %17 = arith.index_cast %16 : i32 to index
            %18 = arith.index_cast %arg4 : index to i32
            %c2_i32_13 = arith.constant 2 : i32
            %19 = arith.floordivsi %18, %c2_i32_13 : i32
            %20 = arith.index_cast %arg4 : index to i32
            %c4_i32_14 = arith.constant 4 : i32
            %21 = arith.floordivsi %20, %c4_i32_14 : i32
            %c2_i32_15 = arith.constant 2 : i32
            %22 = arith.muli %21, %c2_i32_15 : i32
            %23 = arith.subi %19, %22 : i32
            %24 = arith.index_cast %23 : i32 to index
            %25 = arith.index_cast %arg4 : index to i32
            %c2_i32_16 = arith.constant 2 : i32
            %26 = arith.floordivsi %25, %c2_i32_16 : i32
            %27 = arith.muli %26, %c2_i32_16 : i32
            %28 = arith.subi %25, %27 : i32
            %29 = arith.index_cast %28 : i32 to index
            %c0_i32_17 = arith.constant 0 : i32
            %30 = arith.index_cast %c0_i32_17 : i32 to index
            %cst_18 = arith.constant 8.000000e+00 : f32
            %31 = arith.divf %14, %cst_18 : f32
            memref.store %31, %arg1[%17, %24, %29, %30] : memref<2x2x2x1xf32>
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
