module {
  func.func @tilelang_entry(%arg0: memref<2x256xf32>, %arg1: memref<2xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_0 = memref.alloca() : memref<128x1xf32>
    %alloca_1 = memref.alloca() : memref<128x8xf32>
    %alloca_2 = memref.alloca() : memref<128x1xf32>
    %alloca_3 = memref.alloca() : memref<1024xf32>
    %alloca_4 = memref.alloca() : memref<4xf32>
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_4 : memref<4xf32>)
      %cst_5 = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst_5 : f32) outs(%alloca_3 : memref<1024xf32>)
      %c0_6 = arith.constant 0 : index
      %c128_i32 = arith.constant 128 : i32
      %1 = arith.index_cast %c128_i32 : i32 to index
      %c1_7 = arith.constant 1 : index
      scf.for %arg3 = %c0_6 to %1 step %c1_7 {
        %c0_42 = arith.constant 0 : index
        %cst_43 = arith.constant 0.000000e+00 : f32
        memref.store %cst_43, %alloca_2[%arg3, %c0_42] : memref<128x1xf32>
      }
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_8 = arith.constant 0 : i32
      %c0_9 = arith.constant 0 : index
      %c128_i32_10 = arith.constant 128 : i32
      %2 = arith.index_cast %c128_i32_10 : i32 to index
      %c1_11 = arith.constant 1 : index
      scf.for %arg3 = %c0_9 to %2 step %c1_11 {
        %c0_42 = arith.constant 0 : index
        %cst_43 = arith.constant 0.000000e+00 : f32
        memref.store %cst_43, %alloca_1[%arg3, %c0_42] : memref<128x8xf32>
      }
      %c0_12 = arith.constant 0 : index
      %c128_i32_13 = arith.constant 128 : i32
      %3 = arith.index_cast %c128_i32_13 : i32 to index
      %c1_14 = arith.constant 1 : index
      scf.for %arg3 = %c0_12 to %3 step %c1_14 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_42 = memref.subview %alloca_1[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %c0_i32_43 = arith.constant 0 : i32
        %15 = arith.index_cast %c0_i32_43 : i32 to index
        %c8_i32 = arith.constant 8 : i32
        %16 = arith.index_cast %c8_i32 : i32 to index
        %c1_44 = arith.constant 1 : index
        %17 = arith.addi %15, %16 : index
        scf.for %arg4 = %15 to %17 step %c1_44 {
          %cst_45 = arith.constant 1.000000e+00 : f32
          memref.store %cst_45, %subview_42[%arg4] : memref<8xf32, strided<[1], offset: ?>>
        }
      }
      %c0_i32_15 = arith.constant 0 : i32
      %4 = arith.index_cast %c0_i32_15 : i32 to index
      %c1_i32 = arith.constant 1 : i32
      %5 = arith.index_cast %c1_i32 : i32 to index
      %c1_16 = arith.constant 1 : index
      %6 = arith.addi %4, %5 : index
      scf.for %arg3 = %4 to %6 step %c1_16 {
        %c0_i32_42 = arith.constant 0 : i32
        %15 = arith.index_cast %c0_i32_42 : i32 to index
        %subview = memref.subview %alloca_2[%15, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %16 = arith.index_cast %c0_i32_42 : i32 to index
        %subview_43 = memref.subview %alloca_1[%16, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %c0_i32_44 = arith.constant 0 : i32
        %17 = arith.index_cast %c0_i32_44 : i32 to index
        %c1024_i32 = arith.constant 1024 : i32
        %18 = arith.index_cast %c1024_i32 : i32 to index
        %c1_45 = arith.constant 1 : index
        %19 = arith.addi %17, %18 : index
        scf.parallel (%arg4) = (%17) to (%19) step (%c1_45) {
          %21 = arith.index_cast %arg4 : index to i32
          %c256_i32 = arith.constant 256 : i32
          %22 = arith.cmpi slt, %21, %c256_i32 : i32
          %23 = scf.if %22 -> (f32) {
            %24 = memref.load %arg0[%arg2, %arg4] : memref<2x256xf32>
            scf.yield %24 : f32
          } else {
            %cst_49 = arith.constant 0.000000e+00 : f32
            scf.yield %cst_49 : f32
          }
          memref.store %23, %alloca_3[%arg4] : memref<1024xf32>
          scf.reduce 
        }
        %c0_46 = arith.constant 0 : index
        %c128_i32_47 = arith.constant 128 : i32
        %20 = arith.index_cast %c128_i32_47 : i32 to index
        %c1_48 = arith.constant 1 : index
        scf.for %arg4 = %c0_46 to %20 step %c1_48 {
          %subview_49 = memref.subview %alloca_2[%arg4, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
          %subview_50 = memref.subview %alloca_1[%arg4, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
          %c0_i32_51 = arith.constant 0 : i32
          %21 = arith.index_cast %c0_i32_51 : i32 to index
          %c8_i32 = arith.constant 8 : i32
          %22 = arith.index_cast %c8_i32 : i32 to index
          %c1_52 = arith.constant 1 : index
          %23 = arith.addi %21, %22 : index
          scf.for %arg5 = %21 to %23 step %c1_52 {
            %24 = arith.index_cast %arg4 : index to i32
            %c8_i32_53 = arith.constant 8 : i32
            %25 = arith.muli %24, %c8_i32_53 : i32
            %26 = arith.index_cast %arg5 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %29 = memref.load %alloca_3[%28] : memref<1024xf32>
            %30 = memref.load %subview_50[%arg5] : memref<8xf32, strided<[1], offset: ?>>
            %31 = arith.index_cast %arg4 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %32 = arith.cmpi slt, %31, %c32_i32 : i32
            %33 = scf.if %32 -> (f32) {
              scf.yield %29 : f32
            } else {
              %cst_54 = arith.constant 1.000000e+00 : f32
              scf.yield %cst_54 : f32
            }
            %34 = arith.mulf %30, %33 : f32
            memref.store %34, %subview_50[%arg5] : memref<8xf32, strided<[1], offset: ?>>
          }
        }
      }
      %c0_17 = arith.constant 0 : index
      %c128_i32_18 = arith.constant 128 : i32
      %7 = arith.index_cast %c128_i32_18 : i32 to index
      %c1_19 = arith.constant 1 : index
      scf.for %arg3 = %c0_17 to %7 step %c1_19 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_42 = memref.subview %alloca_1[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %c0_i32_43 = arith.constant 0 : i32
        %15 = arith.index_cast %c0_i32_43 : i32 to index
        %c0_i32_44 = arith.constant 0 : i32
        %16 = arith.index_cast %c0_i32_44 : i32 to index
        %17 = memref.load %subview_42[%16] : memref<8xf32, strided<[1], offset: ?>>
        memref.store %17, %subview[%15] : memref<1xf32, strided<[1], offset: ?>>
      }
      %c0_20 = arith.constant 0 : index
      %c128_i32_21 = arith.constant 128 : i32
      %8 = arith.index_cast %c128_i32_21 : i32 to index
      %c1_22 = arith.constant 1 : index
      scf.for %arg3 = %c0_20 to %8 step %c1_22 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_42 = memref.subview %alloca_1[%arg3, 0] [1, 8] [1, 1] : memref<128x8xf32> to memref<8xf32, strided<[1], offset: ?>>
        %c1_i32_43 = arith.constant 1 : i32
        %15 = arith.index_cast %c1_i32_43 : i32 to index
        %c7_i32 = arith.constant 7 : i32
        %16 = arith.index_cast %c7_i32 : i32 to index
        %c1_44 = arith.constant 1 : index
        %17 = arith.addi %15, %16 : index
        scf.for %arg4 = %15 to %17 step %c1_44 {
          %c0_i32_45 = arith.constant 0 : i32
          %18 = arith.index_cast %c0_i32_45 : i32 to index
          %c0_i32_46 = arith.constant 0 : i32
          %19 = arith.index_cast %c0_i32_46 : i32 to index
          %20 = memref.load %subview[%19] : memref<1xf32, strided<[1], offset: ?>>
          %21 = memref.load %subview_42[%arg4] : memref<8xf32, strided<[1], offset: ?>>
          %22 = arith.mulf %20, %21 : f32
          memref.store %22, %subview[%18] : memref<1xf32, strided<[1], offset: ?>>
        }
      }
      %c0_i32_23 = arith.constant 0 : i32
      %c0_i32_24 = arith.constant 0 : i32
      %c0_i32_25 = arith.constant 0 : i32
      %9 = arith.index_cast %c0_i32_25 : i32 to index
      %c5_i32 = arith.constant 5 : i32
      %10 = arith.index_cast %c5_i32 : i32 to index
      %c1_26 = arith.constant 1 : index
      %11 = arith.addi %9, %10 : index
      scf.for %arg3 = %9 to %11 step %c1_26 {
        memref.copy %alloca_2, %alloca_0 : memref<128x1xf32> to memref<128x1xf32>
        %c0_42 = arith.constant 0 : index
        %c128_i32_43 = arith.constant 128 : i32
        %15 = arith.index_cast %c128_i32_43 : i32 to index
        %c1_44 = arith.constant 1 : index
        scf.for %arg4 = %c0_42 to %15 step %c1_44 {
          %subview = memref.subview %alloca_2[%arg4, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_45 = arith.constant 0 : i32
          %16 = arith.index_cast %c0_i32_45 : i32 to index
          %c0_i32_46 = arith.constant 0 : i32
          %17 = arith.index_cast %c0_i32_46 : i32 to index
          %18 = memref.load %subview[%17] : memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_47 = arith.constant 0 : i32
          %19 = arith.index_cast %c0_i32_47 : i32 to index
          %20 = memref.load %subview[%19] : memref<1xf32, strided<[1], offset: ?>>
          %c-1_i32 = arith.constant -1 : i32
          %c32 = arith.constant 32 : index
          %21 = arith.remui %arg4, %c32 : index
          %22 = arith.subi %arg4, %21 : index
          %c16_i32 = arith.constant 16 : i32
          %23 = arith.index_cast %arg3 : index to i32
          %24 = arith.shrsi %c16_i32, %23 : i32
          %25 = arith.index_cast %24 : i32 to index
          %c32_48 = arith.constant 32 : index
          %c0_49 = arith.constant 0 : index
          %26 = arith.subi %21, %c0_49 : index
          %27 = arith.remui %25, %c32_48 : index
          %true = arith.constant true
          %28 = arith.index_cast %26 : index to i32
          %29 = arith.index_cast %25 : index to i32
          %30 = arith.xori %28, %29 : i32
          %31 = arith.index_cast %30 : i32 to index
          %32 = arith.cmpi ult, %31, %c32_48 : index
          %33 = arith.addi %c0_49, %31 : index
          %34 = arith.addi %22, %33 : index
          %c128 = arith.constant 128 : index
          %35 = arith.cmpi ult, %34, %c128 : index
          %36 = arith.index_cast %33 : index to i32
          %c1_i32_50 = arith.constant 1 : i32
          %37 = arith.shli %c1_i32_50, %36 : i32
          %c0_i32_51 = arith.constant 0 : i32
          %38 = arith.andi %c-1_i32, %37 : i32
          %39 = arith.cmpi ne, %38, %c0_i32_51 : i32
          %40 = arith.andi %35, %32 : i1
          %41 = arith.andi %40, %39 : i1
          %c0_52 = arith.constant 0 : index
          memref.store %20, %alloca[%c0_52] : memref<1xf32>
          scf.if %41 {
            %subview_53 = memref.subview %alloca_0[%34, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_54 = arith.constant 0 : i32
            %44 = arith.index_cast %c0_i32_54 : i32 to index
            %45 = memref.load %subview_53[%44] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %45, %alloca[%c0_52] : memref<1xf32>
          }
          %42 = memref.load %alloca[%c0_52] : memref<1xf32>
          %43 = arith.mulf %18, %42 : f32
          memref.store %43, %subview[%16] : memref<1xf32, strided<[1], offset: ?>>
        }
      }
      %c0_i32_27 = arith.constant 0 : i32
      %c0_i32_28 = arith.constant 0 : i32
      %c0_29 = arith.constant 0 : index
      %c128_i32_30 = arith.constant 128 : i32
      %12 = arith.index_cast %c128_i32_30 : i32 to index
      %c1_31 = arith.constant 1 : index
      scf.for %arg3 = %c0_29 to %12 step %c1_31 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_42 = arith.constant 0 : index
        %c1_i32_43 = arith.constant 1 : i32
        %15 = arith.index_cast %c1_i32_43 : i32 to index
        %c1_44 = arith.constant 1 : index
        scf.for %arg4 = %c0_42 to %15 step %c1_44 {
          %c0_45 = arith.constant 0 : index
          %c1_i32_46 = arith.constant 1 : i32
          %16 = arith.index_cast %c1_i32_46 : i32 to index
          %c1_47 = arith.constant 1 : index
          scf.for %arg5 = %c0_45 to %16 step %c1_47 {
            %17 = arith.index_cast %arg3 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %18 = arith.floordivsi %17, %c32_i32 : i32
            %19 = arith.muli %18, %c32_i32 : i32
            %20 = arith.subi %17, %19 : i32
            %c0_i32_48 = arith.constant 0 : i32
            %21 = arith.cmpi eq, %20, %c0_i32_48 : i32
            scf.if %21 {
              %22 = arith.index_cast %arg3 : index to i32
              %c32_i32_49 = arith.constant 32 : i32
              %23 = arith.floordivsi %22, %c32_i32_49 : i32
              %24 = arith.index_cast %23 : i32 to index
              %c0_i32_50 = arith.constant 0 : i32
              %25 = arith.index_cast %c0_i32_50 : i32 to index
              %26 = memref.load %subview[%25] : memref<1xf32, strided<[1], offset: ?>>
              memref.store %26, %alloca_4[%24] : memref<4xf32>
            }
          }
        }
      }
      %c0_i32_32 = arith.constant 0 : i32
      %c0_i32_33 = arith.constant 0 : i32
      %c0_34 = arith.constant 0 : index
      %c128_i32_35 = arith.constant 128 : i32
      %13 = arith.index_cast %c128_i32_35 : i32 to index
      %c1_36 = arith.constant 1 : index
      scf.for %arg3 = %c0_34 to %13 step %c1_36 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_42 = arith.constant 0 : index
        %c1_i32_43 = arith.constant 1 : i32
        %15 = arith.index_cast %c1_i32_43 : i32 to index
        %c1_44 = arith.constant 1 : index
        scf.for %arg4 = %c0_42 to %15 step %c1_44 {
          %c0_45 = arith.constant 0 : index
          %c1_i32_46 = arith.constant 1 : i32
          %16 = arith.index_cast %c1_i32_46 : i32 to index
          %c1_47 = arith.constant 1 : index
          scf.for %arg5 = %c0_45 to %16 step %c1_47 {
            %17 = arith.index_cast %arg3 : index to i32
            %c0_i32_48 = arith.constant 0 : i32
            %18 = arith.cmpi eq, %17, %c0_i32_48 : i32
            scf.if %18 {
              %c1_i32_49 = arith.constant 1 : i32
              %19 = arith.index_cast %c1_i32_49 : i32 to index
              %c3_i32 = arith.constant 3 : i32
              %20 = arith.index_cast %c3_i32 : i32 to index
              %c1_50 = arith.constant 1 : index
              %21 = arith.addi %19, %20 : index
              scf.for %arg6 = %19 to %21 step %c1_50 {
                %c0_i32_51 = arith.constant 0 : i32
                %22 = arith.index_cast %c0_i32_51 : i32 to index
                %c0_i32_52 = arith.constant 0 : i32
                %23 = arith.index_cast %c0_i32_52 : i32 to index
                %24 = memref.load %alloca_4[%23] : memref<4xf32>
                %25 = memref.load %alloca_4[%arg6] : memref<4xf32>
                %26 = arith.mulf %24, %25 : f32
                memref.store %26, %alloca_4[%22] : memref<4xf32>
              }
            }
          }
        }
      }
      %c0_i32_37 = arith.constant 0 : i32
      %c0_i32_38 = arith.constant 0 : i32
      %c0_39 = arith.constant 0 : index
      %c128_i32_40 = arith.constant 128 : i32
      %14 = arith.index_cast %c128_i32_40 : i32 to index
      %c1_41 = arith.constant 1 : index
      scf.for %arg3 = %c0_39 to %14 step %c1_41 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_42 = arith.constant 0 : index
        %c1_i32_43 = arith.constant 1 : i32
        %15 = arith.index_cast %c1_i32_43 : i32 to index
        %c1_44 = arith.constant 1 : index
        scf.for %arg4 = %c0_42 to %15 step %c1_44 {
          %c0_45 = arith.constant 0 : index
          %c1_i32_46 = arith.constant 1 : i32
          %16 = arith.index_cast %c1_i32_46 : i32 to index
          %c1_47 = arith.constant 1 : index
          scf.for %arg5 = %c0_45 to %16 step %c1_47 {
            %17 = arith.index_cast %arg3 : index to i32
            %c0_i32_48 = arith.constant 0 : i32
            %18 = arith.cmpi eq, %17, %c0_i32_48 : i32
            scf.if %18 {
              %c0_i32_49 = arith.constant 0 : i32
              %19 = arith.index_cast %c0_i32_49 : i32 to index
              %20 = memref.load %alloca_4[%19] : memref<4xf32>
              memref.store %20, %arg1[%arg2] : memref<2xf32>
            }
          }
        }
      }
    }
    return
  }
}
