module {
  func.func @tilelang_entry(%arg0: memref<2x4x4xf32>, %arg1: memref<2x2x2xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<256xf32>
    %alloca_0 = memref.alloca() : memref<256xf32>
    %alloca_1 = memref.alloca() : memref<8xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_4 = arith.constant 0 : index
      %c1_i32_5 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_5 : i32 to index
      %c1_6 = arith.constant 1 : index
      scf.for %arg3 = %c0_4 to %1 step %c1_6 {
        %c0_7 = arith.constant 0 : index
        %c256_i32 = arith.constant 256 : i32
        %2 = arith.index_cast %c256_i32 : i32 to index
        %c1_8 = arith.constant 1 : index
        scf.for %arg4 = %c0_7 to %2 step %c1_8 {
          %cst = arith.constant 0.000000e+00 : f32
          memref.store %cst, %alloca_0[%arg4] : memref<256xf32>
        }
        %3 = arith.index_cast %c0_i32_3 : i32 to index
        %subview = memref.subview %alloca_0[%3] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_9 = arith.constant 0 : index
        %c256_i32_10 = arith.constant 256 : i32
        %4 = arith.index_cast %c256_i32_10 : i32 to index
        %c1_11 = arith.constant 1 : index
        scf.for %arg4 = %c0_9 to %4 step %c1_11 {
          %cst = arith.constant 0.000000e+00 : f32
          memref.store %cst, %alloca[%arg4] : memref<256xf32>
        }
        %5 = arith.index_cast %c0_i32_3 : i32 to index
        %subview_12 = memref.subview %alloca[%5] [1] [1] : memref<256xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_i32_13 = arith.constant 0 : i32
        %6 = arith.index_cast %c0_i32_13 : i32 to index
        %c256_i32_14 = arith.constant 256 : i32
        %7 = arith.index_cast %c256_i32_14 : i32 to index
        %c1_15 = arith.constant 1 : index
        %8 = arith.addi %6, %7 : index
        scf.parallel (%arg4) = (%6) to (%8) step (%c1_15) {
          %9 = arith.index_cast %arg4 : index to i32
          %c2_i32 = arith.constant 2 : i32
          %10 = arith.cmpi slt, %9, %c2_i32 : i32
          scf.if %10 {
            %c0_i32_16 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_16 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %12 = arith.index_cast %c4_i32 : i32 to index
            %c1_17 = arith.constant 1 : index
            %13 = arith.addi %11, %12 : index
            scf.for %arg5 = %11 to %13 step %c1_17 {
              %c0_i32_21 = arith.constant 0 : i32
              %17 = arith.index_cast %c0_i32_21 : i32 to index
              %c1_i32_22 = arith.constant 1 : i32
              %18 = arith.index_cast %c1_i32_22 : i32 to index
              %c1_23 = arith.constant 1 : index
              %19 = arith.addi %17, %18 : index
              scf.for %arg6 = %17 to %19 step %c1_23 {
                %c0_i32_27 = arith.constant 0 : i32
                %23 = arith.index_cast %c0_i32_27 : i32 to index
                %c4_i32_28 = arith.constant 4 : i32
                %24 = arith.index_cast %c4_i32_28 : i32 to index
                %c1_29 = arith.constant 1 : index
                %25 = arith.addi %23, %24 : index
                scf.for %arg7 = %23 to %25 step %c1_29 {
                  %26 = memref.load %arg0[%arg4, %arg5, %arg7] : memref<2x4x4xf32>
                  memref.store %26, %alloca_2[%arg7] : memref<4xf32>
                }
              }
              %c0_i32_24 = arith.constant 0 : i32
              %20 = arith.index_cast %c0_i32_24 : i32 to index
              %c2_i32_25 = arith.constant 2 : i32
              %21 = arith.index_cast %c2_i32_25 : i32 to index
              %c1_26 = arith.constant 1 : index
              %22 = arith.addi %20, %21 : index
              scf.for %arg6 = %20 to %22 step %c1_26 {
                %c0_i32_27 = arith.constant 0 : i32
                %23 = arith.index_cast %c0_i32_27 : i32 to index
                %24 = arith.index_cast %arg6 : index to i32
                %c2_i32_28 = arith.constant 2 : i32
                %25 = arith.muli %24, %c2_i32_28 : i32
                %26 = arith.index_cast %25 : i32 to index
                %27 = memref.load %alloca_2[%26] : memref<4xf32>
                memref.store %27, %subview[%23] : memref<1xf32, strided<[1], offset: ?>>
                %c0_i32_29 = arith.constant 0 : i32
                %28 = arith.index_cast %c0_i32_29 : i32 to index
                %c1_i32_30 = arith.constant 1 : i32
                %29 = arith.index_cast %c1_i32_30 : i32 to index
                %c1_31 = arith.constant 1 : index
                %30 = arith.addi %28, %29 : index
                scf.for %arg7 = %28 to %30 step %c1_31 {
                  %38 = arith.index_cast %arg6 : index to i32
                  %c2_i32_34 = arith.constant 2 : i32
                  %39 = arith.muli %38, %c2_i32_34 : i32
                  %c1_i32_35 = arith.constant 1 : i32
                  %40 = arith.addi %39, %c1_i32_35 : i32
                  %41 = arith.index_cast %40 : i32 to index
                  %42 = memref.load %alloca_2[%41] : memref<4xf32>
                  %c0_i32_36 = arith.constant 0 : i32
                  %43 = arith.index_cast %c0_i32_36 : i32 to index
                  %44 = arith.cmpf uno, %42, %42 : f32
                  %c0_i32_37 = arith.constant 0 : i32
                  %45 = arith.index_cast %c0_i32_37 : i32 to index
                  %46 = memref.load %subview[%45] : memref<1xf32, strided<[1], offset: ?>>
                  %47 = arith.cmpf olt, %46, %42 : f32
                  %48 = arith.ori %44, %47 : i1
                  %49 = scf.if %48 -> (f32) {
                    scf.yield %42 : f32
                  } else {
                    %c0_i32_38 = arith.constant 0 : i32
                    %50 = arith.index_cast %c0_i32_38 : i32 to index
                    %51 = memref.load %subview[%50] : memref<1xf32, strided<[1], offset: ?>>
                    scf.yield %51 : f32
                  }
                  memref.store %49, %subview[%43] : memref<1xf32, strided<[1], offset: ?>>
                }
                %31 = arith.index_cast %arg5 : index to i32
                %c2_i32_32 = arith.constant 2 : i32
                %32 = arith.muli %31, %c2_i32_32 : i32
                %33 = arith.index_cast %arg6 : index to i32
                %34 = arith.addi %32, %33 : i32
                %35 = arith.index_cast %34 : i32 to index
                %c0_i32_33 = arith.constant 0 : i32
                %36 = arith.index_cast %c0_i32_33 : i32 to index
                %37 = memref.load %subview[%36] : memref<1xf32, strided<[1], offset: ?>>
                memref.store %37, %alloca_1[%35] : memref<8xf32>
              }
            }
            %c0_i32_18 = arith.constant 0 : i32
            %14 = arith.index_cast %c0_i32_18 : i32 to index
            %c2_i32_19 = arith.constant 2 : i32
            %15 = arith.index_cast %c2_i32_19 : i32 to index
            %c1_20 = arith.constant 1 : index
            %16 = arith.addi %14, %15 : index
            scf.for %arg5 = %14 to %16 step %c1_20 {
              %c0_i32_21 = arith.constant 0 : i32
              %17 = arith.index_cast %c0_i32_21 : i32 to index
              %c2_i32_22 = arith.constant 2 : i32
              %18 = arith.index_cast %c2_i32_22 : i32 to index
              %c1_23 = arith.constant 1 : index
              %19 = arith.addi %17, %18 : index
              scf.for %arg6 = %17 to %19 step %c1_23 {
                %c0_i32_24 = arith.constant 0 : i32
                %20 = arith.index_cast %c0_i32_24 : i32 to index
                %21 = arith.index_cast %arg5 : index to i32
                %c4_i32_25 = arith.constant 4 : i32
                %22 = arith.muli %21, %c4_i32_25 : i32
                %23 = arith.index_cast %arg6 : index to i32
                %24 = arith.addi %22, %23 : i32
                %25 = arith.index_cast %24 : i32 to index
                %26 = memref.load %alloca_1[%25] : memref<8xf32>
                memref.store %26, %subview_12[%20] : memref<1xf32, strided<[1], offset: ?>>
                %c0_i32_26 = arith.constant 0 : i32
                %27 = arith.index_cast %c0_i32_26 : i32 to index
                %c1_i32_27 = arith.constant 1 : i32
                %28 = arith.index_cast %c1_i32_27 : i32 to index
                %c1_28 = arith.constant 1 : index
                %29 = arith.addi %27, %28 : index
                scf.for %arg7 = %27 to %29 step %c1_28 {
                  %32 = arith.index_cast %arg5 : index to i32
                  %c4_i32_30 = arith.constant 4 : i32
                  %33 = arith.muli %32, %c4_i32_30 : i32
                  %34 = arith.index_cast %arg6 : index to i32
                  %35 = arith.addi %33, %34 : i32
                  %c2_i32_31 = arith.constant 2 : i32
                  %36 = arith.addi %35, %c2_i32_31 : i32
                  %37 = arith.index_cast %36 : i32 to index
                  %38 = memref.load %alloca_1[%37] : memref<8xf32>
                  %c0_i32_32 = arith.constant 0 : i32
                  %39 = arith.index_cast %c0_i32_32 : i32 to index
                  %40 = arith.cmpf uno, %38, %38 : f32
                  %c0_i32_33 = arith.constant 0 : i32
                  %41 = arith.index_cast %c0_i32_33 : i32 to index
                  %42 = memref.load %subview_12[%41] : memref<1xf32, strided<[1], offset: ?>>
                  %43 = arith.cmpf olt, %42, %38 : f32
                  %44 = arith.ori %40, %43 : i1
                  %45 = scf.if %44 -> (f32) {
                    scf.yield %38 : f32
                  } else {
                    %c0_i32_34 = arith.constant 0 : i32
                    %46 = arith.index_cast %c0_i32_34 : i32 to index
                    %47 = memref.load %subview_12[%46] : memref<1xf32, strided<[1], offset: ?>>
                    scf.yield %47 : f32
                  }
                  memref.store %45, %subview_12[%39] : memref<1xf32, strided<[1], offset: ?>>
                }
                %c0_i32_29 = arith.constant 0 : i32
                %30 = arith.index_cast %c0_i32_29 : i32 to index
                %31 = memref.load %subview_12[%30] : memref<1xf32, strided<[1], offset: ?>>
                memref.store %31, %arg1[%arg4, %arg5, %arg6] : memref<2x2x2xf32>
              }
            }
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
