module {
  func.func @tilelang_entry(%arg0: memref<2x3x3x3xf32>, %arg1: memref<2x2x2x2xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<32xf32>
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_0 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_1 = arith.constant 1 : index
      scf.for %arg3 = %c0_0 to %1 step %c1_1 {
        %c0_2 = arith.constant 0 : index
        %c1_i32_3 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_3 : i32 to index
        %c1_4 = arith.constant 1 : index
        scf.for %arg4 = %c0_2 to %2 step %c1_4 {
          %c0_5 = arith.constant 0 : index
          %c32_i32 = arith.constant 32 : i32
          %3 = arith.index_cast %c32_i32 : i32 to index
          %c1_6 = arith.constant 1 : index
          scf.for %arg5 = %c0_5 to %3 step %c1_6 {
            %cst = arith.constant 0.000000e+00 : f32
            memref.store %cst, %alloca[%arg5] : memref<32xf32>
          }
          %4 = arith.index_cast %c0_i32 : i32 to index
          %subview = memref.subview %alloca[%4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_7 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_7 : i32 to index
          %c8_i32 = arith.constant 8 : i32
          %6 = arith.index_cast %c8_i32 : i32 to index
          %c1_8 = arith.constant 1 : index
          %7 = arith.addi %5, %6 : index
          scf.parallel (%arg5) = (%5) to (%7) step (%c1_8) {
            %c0_i32_9 = arith.constant 0 : i32
            %8 = arith.index_cast %c0_i32_9 : i32 to index
            %cst = arith.constant 0x7F800000 : f32
            %cst_10 = arith.constant -1.000000e+00 : f32
            %9 = arith.mulf %cst, %cst_10 : f32
            memref.store %9, %subview[%8] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_11 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_11 : i32 to index
            %c3_i32 = arith.constant 3 : i32
            %11 = arith.index_cast %c3_i32 : i32 to index
            %c1_12 = arith.constant 1 : index
            %12 = arith.addi %10, %11 : index
            scf.for %arg6 = %10 to %12 step %c1_12 {
              %c0_i32_18 = arith.constant 0 : i32
              %30 = arith.index_cast %c0_i32_18 : i32 to index
              %c3_i32_19 = arith.constant 3 : i32
              %31 = arith.index_cast %c3_i32_19 : i32 to index
              %c1_20 = arith.constant 1 : index
              %32 = arith.addi %30, %31 : index
              scf.for %arg7 = %30 to %32 step %c1_20 {
                %c0_i32_21 = arith.constant 0 : i32
                %33 = arith.index_cast %c0_i32_21 : i32 to index
                %c3_i32_22 = arith.constant 3 : i32
                %34 = arith.index_cast %c3_i32_22 : i32 to index
                %c1_23 = arith.constant 1 : index
                %35 = arith.addi %33, %34 : index
                scf.for %arg8 = %33 to %35 step %c1_23 {
                  %c1_i32_24 = arith.constant 1 : i32
                  %36 = arith.index_cast %arg5 : index to i32
                  %c4_i32_25 = arith.constant 4 : i32
                  %37 = arith.floordivsi %36, %c4_i32_25 : i32
                  %c2_i32_26 = arith.constant 2 : i32
                  %38 = arith.muli %37, %c2_i32_26 : i32
                  %39 = arith.index_cast %arg6 : index to i32
                  %40 = arith.addi %38, %39 : i32
                  %41 = arith.cmpi sle, %c1_i32_24, %40 : i32
                  %42 = arith.index_cast %arg5 : index to i32
                  %c4_i32_27 = arith.constant 4 : i32
                  %43 = arith.floordivsi %42, %c4_i32_27 : i32
                  %c2_i32_28 = arith.constant 2 : i32
                  %44 = arith.muli %43, %c2_i32_28 : i32
                  %45 = arith.index_cast %arg6 : index to i32
                  %46 = arith.addi %44, %45 : i32
                  %c4_i32_29 = arith.constant 4 : i32
                  %47 = arith.cmpi slt, %46, %c4_i32_29 : i32
                  %48 = arith.andi %41, %47 : i1
                  %c1_i32_30 = arith.constant 1 : i32
                  %49 = arith.index_cast %arg5 : index to i32
                  %c2_i32_31 = arith.constant 2 : i32
                  %50 = arith.floordivsi %49, %c2_i32_31 : i32
                  %c2_i32_32 = arith.constant 2 : i32
                  %51 = arith.muli %50, %c2_i32_32 : i32
                  %52 = arith.index_cast %arg7 : index to i32
                  %53 = arith.addi %51, %52 : i32
                  %54 = arith.index_cast %arg5 : index to i32
                  %c4_i32_33 = arith.constant 4 : i32
                  %55 = arith.floordivsi %54, %c4_i32_33 : i32
                  %c4_i32_34 = arith.constant 4 : i32
                  %56 = arith.muli %55, %c4_i32_34 : i32
                  %57 = arith.subi %53, %56 : i32
                  %58 = arith.cmpi sle, %c1_i32_30, %57 : i32
                  %59 = arith.andi %48, %58 : i1
                  %60 = arith.index_cast %arg5 : index to i32
                  %c2_i32_35 = arith.constant 2 : i32
                  %61 = arith.floordivsi %60, %c2_i32_35 : i32
                  %c2_i32_36 = arith.constant 2 : i32
                  %62 = arith.muli %61, %c2_i32_36 : i32
                  %63 = arith.index_cast %arg7 : index to i32
                  %64 = arith.addi %62, %63 : i32
                  %65 = arith.index_cast %arg5 : index to i32
                  %c4_i32_37 = arith.constant 4 : i32
                  %66 = arith.floordivsi %65, %c4_i32_37 : i32
                  %c4_i32_38 = arith.constant 4 : i32
                  %67 = arith.muli %66, %c4_i32_38 : i32
                  %68 = arith.subi %64, %67 : i32
                  %c4_i32_39 = arith.constant 4 : i32
                  %69 = arith.cmpi slt, %68, %c4_i32_39 : i32
                  %70 = arith.andi %59, %69 : i1
                  %c1_i32_40 = arith.constant 1 : i32
                  %71 = arith.index_cast %arg5 : index to i32
                  %c2_i32_41 = arith.constant 2 : i32
                  %72 = arith.floordivsi %71, %c2_i32_41 : i32
                  %73 = arith.muli %72, %c2_i32_41 : i32
                  %74 = arith.subi %71, %73 : i32
                  %c2_i32_42 = arith.constant 2 : i32
                  %75 = arith.muli %74, %c2_i32_42 : i32
                  %76 = arith.index_cast %arg8 : index to i32
                  %77 = arith.addi %75, %76 : i32
                  %78 = arith.cmpi sle, %c1_i32_40, %77 : i32
                  %79 = arith.andi %70, %78 : i1
                  %80 = arith.index_cast %arg5 : index to i32
                  %c2_i32_43 = arith.constant 2 : i32
                  %81 = arith.floordivsi %80, %c2_i32_43 : i32
                  %82 = arith.muli %81, %c2_i32_43 : i32
                  %83 = arith.subi %80, %82 : i32
                  %c2_i32_44 = arith.constant 2 : i32
                  %84 = arith.muli %83, %c2_i32_44 : i32
                  %85 = arith.index_cast %arg8 : index to i32
                  %86 = arith.addi %84, %85 : i32
                  %c4_i32_45 = arith.constant 4 : i32
                  %87 = arith.cmpi slt, %86, %c4_i32_45 : i32
                  %88 = arith.andi %79, %87 : i1
                  scf.if %88 {
                    %89 = arith.index_cast %arg5 : index to i32
                    %c4_i32_46 = arith.constant 4 : i32
                    %90 = arith.floordivsi %89, %c4_i32_46 : i32
                    %c2_i32_47 = arith.constant 2 : i32
                    %91 = arith.muli %90, %c2_i32_47 : i32
                    %92 = arith.index_cast %arg6 : index to i32
                    %93 = arith.addi %91, %92 : i32
                    %c1_i32_48 = arith.constant 1 : i32
                    %94 = arith.subi %93, %c1_i32_48 : i32
                    %95 = arith.index_cast %94 : i32 to index
                    %96 = arith.index_cast %arg5 : index to i32
                    %c2_i32_49 = arith.constant 2 : i32
                    %97 = arith.floordivsi %96, %c2_i32_49 : i32
                    %c2_i32_50 = arith.constant 2 : i32
                    %98 = arith.muli %97, %c2_i32_50 : i32
                    %99 = arith.index_cast %arg7 : index to i32
                    %100 = arith.addi %98, %99 : i32
                    %101 = arith.index_cast %arg5 : index to i32
                    %c4_i32_51 = arith.constant 4 : i32
                    %102 = arith.floordivsi %101, %c4_i32_51 : i32
                    %c4_i32_52 = arith.constant 4 : i32
                    %103 = arith.muli %102, %c4_i32_52 : i32
                    %104 = arith.subi %100, %103 : i32
                    %c1_i32_53 = arith.constant 1 : i32
                    %105 = arith.subi %104, %c1_i32_53 : i32
                    %106 = arith.index_cast %105 : i32 to index
                    %107 = arith.index_cast %arg5 : index to i32
                    %c2_i32_54 = arith.constant 2 : i32
                    %108 = arith.floordivsi %107, %c2_i32_54 : i32
                    %109 = arith.muli %108, %c2_i32_54 : i32
                    %110 = arith.subi %107, %109 : i32
                    %c2_i32_55 = arith.constant 2 : i32
                    %111 = arith.muli %110, %c2_i32_55 : i32
                    %112 = arith.index_cast %arg8 : index to i32
                    %113 = arith.addi %111, %112 : i32
                    %c1_i32_56 = arith.constant 1 : i32
                    %114 = arith.subi %113, %c1_i32_56 : i32
                    %115 = arith.index_cast %114 : i32 to index
                    %116 = memref.load %arg0[%arg2, %95, %106, %115] : memref<2x3x3x3xf32>
                    %c0_i32_57 = arith.constant 0 : i32
                    %117 = arith.index_cast %c0_i32_57 : i32 to index
                    %118 = arith.cmpf uno, %116, %116 : f32
                    %c0_i32_58 = arith.constant 0 : i32
                    %119 = arith.index_cast %c0_i32_58 : i32 to index
                    %120 = memref.load %subview[%119] : memref<1xf32, strided<[1], offset: ?>>
                    %121 = arith.cmpf olt, %120, %116 : f32
                    %122 = arith.ori %118, %121 : i1
                    %123 = scf.if %122 -> (f32) {
                      scf.yield %116 : f32
                    } else {
                      %c0_i32_59 = arith.constant 0 : i32
                      %124 = arith.index_cast %c0_i32_59 : i32 to index
                      %125 = memref.load %subview[%124] : memref<1xf32, strided<[1], offset: ?>>
                      scf.yield %125 : f32
                    }
                    memref.store %123, %subview[%117] : memref<1xf32, strided<[1], offset: ?>>
                  }
                }
              }
            }
            %13 = arith.index_cast %arg5 : index to i32
            %c4_i32 = arith.constant 4 : i32
            %14 = arith.floordivsi %13, %c4_i32 : i32
            %15 = arith.index_cast %14 : i32 to index
            %16 = arith.index_cast %arg5 : index to i32
            %c2_i32_13 = arith.constant 2 : i32
            %17 = arith.floordivsi %16, %c2_i32_13 : i32
            %18 = arith.index_cast %arg5 : index to i32
            %c4_i32_14 = arith.constant 4 : i32
            %19 = arith.floordivsi %18, %c4_i32_14 : i32
            %c2_i32_15 = arith.constant 2 : i32
            %20 = arith.muli %19, %c2_i32_15 : i32
            %21 = arith.subi %17, %20 : i32
            %22 = arith.index_cast %21 : i32 to index
            %23 = arith.index_cast %arg5 : index to i32
            %c2_i32_16 = arith.constant 2 : i32
            %24 = arith.floordivsi %23, %c2_i32_16 : i32
            %25 = arith.muli %24, %c2_i32_16 : i32
            %26 = arith.subi %23, %25 : i32
            %27 = arith.index_cast %26 : i32 to index
            %c0_i32_17 = arith.constant 0 : i32
            %28 = arith.index_cast %c0_i32_17 : i32 to index
            %29 = memref.load %subview[%28] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %29, %arg1[%arg2, %15, %22, %27] : memref<2x2x2x2xf32>
            scf.reduce 
          }
        }
      }
    }
    return
  }
}
