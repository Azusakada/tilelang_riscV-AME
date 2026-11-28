module {
  func.func @tilelang_entry(%arg0: memref<1x2x256xf32>, %arg1: memref<2xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_0 = memref.alloca() : memref<128x1xi32>
    %alloca_1 = memref.alloca() : memref<1xf32>
    %alloca_2 = memref.alloca() : memref<128x1xi32>
    %alloca_3 = memref.alloca() : memref<4xi32>
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_3 : memref<4xi32>)
      %c0_4 = arith.constant 0 : index
      %c128_i32 = arith.constant 128 : i32
      %1 = arith.index_cast %c128_i32 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg3 = %c0_4 to %1 step %c1_5 {
        %c0_25 = arith.constant 0 : index
        %c0_i32_26 = arith.constant 0 : i32
        memref.store %c0_i32_26, %alloca_2[%arg3, %c0_25] : memref<128x1xi32>
      }
      %c0_i32_6 = arith.constant 0 : i32
      %c0_i32_7 = arith.constant 0 : i32
      %c0_8 = arith.constant 0 : index
      %c128_i32_9 = arith.constant 128 : i32
      %2 = arith.index_cast %c128_i32_9 : i32 to index
      %c1_10 = arith.constant 1 : index
      scf.for %arg3 = %c0_8 to %2 step %c1_10 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_25 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %8 = arith.index_cast %c1_i32 : i32 to index
        %c1_26 = arith.constant 1 : index
        scf.for %arg4 = %c0_25 to %8 step %c1_26 {
          %c0_27 = arith.constant 0 : index
          %c1_i32_28 = arith.constant 1 : i32
          %9 = arith.index_cast %c1_i32_28 : i32 to index
          %c1_29 = arith.constant 1 : index
          scf.for %arg5 = %c0_27 to %9 step %c1_29 {
            %c0_i32_30 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_30 : i32 to index
            %c0_i32_31 = arith.constant 0 : i32
            memref.store %c0_i32_31, %subview[%10] : memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_32 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_32 : i32 to index
            %c1_i32_33 = arith.constant 1 : i32
            %12 = arith.index_cast %c1_i32_33 : i32 to index
            %c1_34 = arith.constant 1 : index
            %13 = arith.addi %11, %12 : index
            scf.for %arg6 = %11 to %13 step %c1_34 {
              %c0_i32_35 = arith.constant 0 : i32
              %14 = arith.index_cast %c0_i32_35 : i32 to index
              %c2_i32_36 = arith.constant 2 : i32
              %15 = arith.index_cast %c2_i32_36 : i32 to index
              %c1_37 = arith.constant 1 : index
              %16 = arith.addi %14, %15 : index
              scf.for %arg7 = %14 to %16 step %c1_37 {
                %c0_i32_38 = arith.constant 0 : i32
                %17 = arith.index_cast %c0_i32_38 : i32 to index
                %c1_i32_39 = arith.constant 1 : i32
                %18 = arith.index_cast %c1_i32_39 : i32 to index
                %c1_40 = arith.constant 1 : index
                %19 = arith.addi %17, %18 : index
                scf.for %arg8 = %17 to %19 step %c1_40 {
                  %c0_i32_44 = arith.constant 0 : i32
                  %23 = arith.index_cast %c0_i32_44 : i32 to index
                  %c0_i32_45 = arith.constant 0 : i32
                  %24 = arith.index_cast %c0_i32_45 : i32 to index
                  %25 = arith.index_cast %arg7 : index to i32
                  %c128_i32_46 = arith.constant 128 : i32
                  %26 = arith.muli %25, %c128_i32_46 : i32
                  %27 = arith.index_cast %arg3 : index to i32
                  %28 = arith.addi %26, %27 : i32
                  %29 = arith.index_cast %28 : i32 to index
                  %30 = memref.load %arg0[%24, %arg2, %29] : memref<1x2x256xf32>
                  memref.store %30, %alloca_1[%23] : memref<1xf32>
                }
                %c0_i32_41 = arith.constant 0 : i32
                %20 = arith.index_cast %c0_i32_41 : i32 to index
                %c1_i32_42 = arith.constant 1 : i32
                %21 = arith.index_cast %c1_i32_42 : i32 to index
                %c1_43 = arith.constant 1 : index
                %22 = arith.addi %20, %21 : index
                scf.for %arg8 = %20 to %22 step %c1_43 {
                  %c0_i32_44 = arith.constant 0 : i32
                  %23 = arith.index_cast %c0_i32_44 : i32 to index
                  %c0_i32_45 = arith.constant 0 : i32
                  %24 = arith.index_cast %c0_i32_45 : i32 to index
                  %25 = memref.load %subview[%24] : memref<1xi32, strided<[1], offset: ?>>
                  %c0_i32_46 = arith.constant 0 : i32
                  %26 = arith.index_cast %c0_i32_46 : i32 to index
                  %27 = memref.load %alloca_1[%26] : memref<1xf32>
                  %cst = arith.constant 0.000000e+00 : f32
                  %28 = arith.cmpf une, %27, %cst : f32
                  %29 = arith.extui %28 : i1 to i32
                  %30 = arith.addi %25, %29 : i32
                  memref.store %30, %subview[%23] : memref<1xi32, strided<[1], offset: ?>>
                }
              }
            }
          }
        }
      }
      %c0_i32_11 = arith.constant 0 : i32
      %c0_i32_12 = arith.constant 0 : i32
      %c0_i32_13 = arith.constant 0 : i32
      %3 = arith.index_cast %c0_i32_13 : i32 to index
      %c5_i32 = arith.constant 5 : i32
      %4 = arith.index_cast %c5_i32 : i32 to index
      %c1_14 = arith.constant 1 : index
      %5 = arith.addi %3, %4 : index
      scf.for %arg3 = %3 to %5 step %c1_14 {
        memref.copy %alloca_2, %alloca_0 : memref<128x1xi32> to memref<128x1xi32>
        %c0_25 = arith.constant 0 : index
        %c128_i32_26 = arith.constant 128 : i32
        %8 = arith.index_cast %c128_i32_26 : i32 to index
        %c1_27 = arith.constant 1 : index
        scf.for %arg4 = %c0_25 to %8 step %c1_27 {
          %subview = memref.subview %alloca_2[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %c0_i32_28 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_28 : i32 to index
          %c0_i32_29 = arith.constant 0 : i32
          %10 = arith.index_cast %c0_i32_29 : i32 to index
          %11 = memref.load %subview[%10] : memref<1xi32, strided<[1], offset: ?>>
          %c0_i32_30 = arith.constant 0 : i32
          %12 = arith.index_cast %c0_i32_30 : i32 to index
          %13 = memref.load %subview[%12] : memref<1xi32, strided<[1], offset: ?>>
          %c-1_i32 = arith.constant -1 : i32
          %c32 = arith.constant 32 : index
          %14 = arith.remui %arg4, %c32 : index
          %15 = arith.subi %arg4, %14 : index
          %c16_i32 = arith.constant 16 : i32
          %16 = arith.index_cast %arg3 : index to i32
          %17 = arith.shrsi %c16_i32, %16 : i32
          %18 = arith.index_cast %17 : i32 to index
          %c32_31 = arith.constant 32 : index
          %c0_32 = arith.constant 0 : index
          %19 = arith.subi %14, %c0_32 : index
          %20 = arith.remui %18, %c32_31 : index
          %true = arith.constant true
          %21 = arith.index_cast %19 : index to i32
          %22 = arith.index_cast %18 : index to i32
          %23 = arith.xori %21, %22 : i32
          %24 = arith.index_cast %23 : i32 to index
          %25 = arith.cmpi ult, %24, %c32_31 : index
          %26 = arith.addi %c0_32, %24 : index
          %27 = arith.addi %15, %26 : index
          %c128 = arith.constant 128 : index
          %28 = arith.cmpi ult, %27, %c128 : index
          %29 = arith.index_cast %26 : index to i32
          %c1_i32 = arith.constant 1 : i32
          %30 = arith.shli %c1_i32, %29 : i32
          %c0_i32_33 = arith.constant 0 : i32
          %31 = arith.andi %c-1_i32, %30 : i32
          %32 = arith.cmpi ne, %31, %c0_i32_33 : i32
          %33 = arith.andi %28, %25 : i1
          %34 = arith.andi %33, %32 : i1
          %c0_34 = arith.constant 0 : index
          memref.store %13, %alloca[%c0_34] : memref<1xi32>
          scf.if %34 {
            %subview_35 = memref.subview %alloca_0[%27, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_36 = arith.constant 0 : i32
            %37 = arith.index_cast %c0_i32_36 : i32 to index
            %38 = memref.load %subview_35[%37] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %38, %alloca[%c0_34] : memref<1xi32>
          }
          %35 = memref.load %alloca[%c0_34] : memref<1xi32>
          %36 = arith.addi %11, %35 : i32
          memref.store %36, %subview[%9] : memref<1xi32, strided<[1], offset: ?>>
        }
      }
      %c0_i32_15 = arith.constant 0 : i32
      %c0_i32_16 = arith.constant 0 : i32
      %c0_17 = arith.constant 0 : index
      %c128_i32_18 = arith.constant 128 : i32
      %6 = arith.index_cast %c128_i32_18 : i32 to index
      %c1_19 = arith.constant 1 : index
      scf.for %arg3 = %c0_17 to %6 step %c1_19 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_25 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %8 = arith.index_cast %c1_i32 : i32 to index
        %c1_26 = arith.constant 1 : index
        scf.for %arg4 = %c0_25 to %8 step %c1_26 {
          %c0_27 = arith.constant 0 : index
          %c1_i32_28 = arith.constant 1 : i32
          %9 = arith.index_cast %c1_i32_28 : i32 to index
          %c1_29 = arith.constant 1 : index
          scf.for %arg5 = %c0_27 to %9 step %c1_29 {
            %10 = arith.index_cast %arg3 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %11 = arith.floordivsi %10, %c32_i32 : i32
            %12 = arith.muli %11, %c32_i32 : i32
            %13 = arith.subi %10, %12 : i32
            %c0_i32_30 = arith.constant 0 : i32
            %14 = arith.cmpi eq, %13, %c0_i32_30 : i32
            scf.if %14 {
              %15 = arith.index_cast %arg3 : index to i32
              %c32_i32_31 = arith.constant 32 : i32
              %16 = arith.floordivsi %15, %c32_i32_31 : i32
              %17 = arith.index_cast %16 : i32 to index
              %c0_i32_32 = arith.constant 0 : i32
              %18 = arith.index_cast %c0_i32_32 : i32 to index
              %19 = memref.load %subview[%18] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %19, %alloca_3[%17] : memref<4xi32>
            }
          }
        }
      }
      %c0_i32_20 = arith.constant 0 : i32
      %c0_i32_21 = arith.constant 0 : i32
      %c0_22 = arith.constant 0 : index
      %c128_i32_23 = arith.constant 128 : i32
      %7 = arith.index_cast %c128_i32_23 : i32 to index
      %c1_24 = arith.constant 1 : index
      scf.for %arg3 = %c0_22 to %7 step %c1_24 {
        %subview = memref.subview %alloca_2[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_25 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %8 = arith.index_cast %c1_i32 : i32 to index
        %c1_26 = arith.constant 1 : index
        scf.for %arg4 = %c0_25 to %8 step %c1_26 {
          %c0_27 = arith.constant 0 : index
          %c1_i32_28 = arith.constant 1 : i32
          %9 = arith.index_cast %c1_i32_28 : i32 to index
          %c1_29 = arith.constant 1 : index
          scf.for %arg5 = %c0_27 to %9 step %c1_29 {
            %10 = arith.index_cast %arg3 : index to i32
            %c0_i32_30 = arith.constant 0 : i32
            %11 = arith.cmpi eq, %10, %c0_i32_30 : i32
            scf.if %11 {
              %c1_i32_32 = arith.constant 1 : i32
              %14 = arith.index_cast %c1_i32_32 : i32 to index
              %c3_i32 = arith.constant 3 : i32
              %15 = arith.index_cast %c3_i32 : i32 to index
              %c1_33 = arith.constant 1 : index
              %16 = arith.addi %14, %15 : index
              scf.for %arg6 = %14 to %16 step %c1_33 {
                %c0_i32_34 = arith.constant 0 : i32
                %17 = arith.index_cast %c0_i32_34 : i32 to index
                %c0_i32_35 = arith.constant 0 : i32
                %18 = arith.index_cast %c0_i32_35 : i32 to index
                %19 = memref.load %subview[%18] : memref<1xi32, strided<[1], offset: ?>>
                %20 = memref.load %alloca_3[%arg6] : memref<4xi32>
                %21 = arith.addi %19, %20 : i32
                memref.store %21, %subview[%17] : memref<1xi32, strided<[1], offset: ?>>
              }
            }
            %12 = arith.index_cast %arg3 : index to i32
            %c0_i32_31 = arith.constant 0 : i32
            %13 = arith.cmpi eq, %12, %c0_i32_31 : i32
            scf.if %13 {
              %c0_i32_32 = arith.constant 0 : i32
              %14 = arith.index_cast %c0_i32_32 : i32 to index
              %15 = memref.load %subview[%14] : memref<1xi32, strided<[1], offset: ?>>
              %16 = arith.extsi %15 : i32 to i64
              memref.store %16, %arg1[%arg2] : memref<2xi64>
            }
          }
        }
      }
    }
    return
  }
}
