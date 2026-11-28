module {
  func.func @tilelang_entry(%arg0: memref<384xf32>, %arg1: memref<384xi8>, %arg2: memref<3xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<3xf32>
    %alloca_0 = memref.alloca() : memref<4xi8>
    %alloca_1 = memref.alloca() : memref<1xi32>
    %alloca_2 = memref.alloca() : memref<32x1xi32>
    %alloca_3 = memref.alloca() : memref<32x1xi32>
    %alloca_4 = memref.alloca() : memref<32x8x4xi32>
    %c0_i32 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c32_i32 = arith.constant 32 : i32
    %0 = arith.index_cast %c32_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_22 = arith.constant 0 : index
      %c0_23 = arith.constant 0 : index
      %c0_i32_24 = arith.constant 0 : i32
      memref.store %c0_i32_24, %alloca_4[%arg3, %c0_22, %c0_23] : memref<32x8x4xi32>
    }
    %c0_5 = arith.constant 0 : index
    %c32_i32_6 = arith.constant 32 : i32
    %1 = arith.index_cast %c32_i32_6 : i32 to index
    %c1_7 = arith.constant 1 : index
    scf.for %arg3 = %c0_5 to %1 step %c1_7 {
      %c0_22 = arith.constant 0 : index
      %c0_i32_23 = arith.constant 0 : i32
      memref.store %c0_i32_23, %alloca_3[%arg3, %c0_22] : memref<32x1xi32>
    }
    %c0_i32_8 = arith.constant 0 : i32
    %c0_i32_9 = arith.constant 0 : i32
    %c0_10 = arith.constant 0 : index
    %c32_i32_11 = arith.constant 32 : i32
    %2 = arith.index_cast %c32_i32_11 : i32 to index
    %c1_12 = arith.constant 1 : index
    scf.for %arg3 = %c0_10 to %2 step %c1_12 {
      %subview = memref.subview %alloca_4[%arg3, 0, 0] [1, 8, 4] [1, 1, 1] : memref<32x8x4xi32> to memref<8x4xi32, strided<[4, 1], offset: ?>>
      %subview_22 = memref.subview %alloca_3[%arg3, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
      %c0_23 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %7 = arith.index_cast %c1_i32 : i32 to index
      %c1_24 = arith.constant 1 : index
      scf.for %arg4 = %c0_23 to %7 step %c1_24 {
        %c0_25 = arith.constant 0 : index
        %c1_i32_26 = arith.constant 1 : i32
        %8 = arith.index_cast %c1_i32_26 : i32 to index
        %c1_27 = arith.constant 1 : index
        scf.for %arg5 = %c0_25 to %8 step %c1_27 {
          %c0_i32_28 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_28 : i32 to index
          %c8_i32 = arith.constant 8 : i32
          %10 = arith.index_cast %c8_i32 : i32 to index
          %c1_29 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.for %arg6 = %9 to %11 step %c1_29 {
            %16 = arith.index_cast %arg3 : index to i32
            %c12_i32 = arith.constant 12 : i32
            %17 = arith.cmpi slt, %16, %c12_i32 : i32
            %true = arith.constant true
            %18 = arith.andi %17, %true : i1
            scf.if %18 {
              %19 = arith.index_cast %arg3 : index to i32
              %c4_i32 = arith.constant 4 : i32
              %20 = arith.floordivsi %19, %c4_i32 : i32
              %c128_i32 = arith.constant 128 : i32
              %21 = arith.muli %20, %c128_i32 : i32
              %22 = arith.index_cast %arg6 : index to i32
              %c16_i32 = arith.constant 16 : i32
              %23 = arith.muli %22, %c16_i32 : i32
              %24 = arith.addi %21, %23 : i32
              %25 = arith.index_cast %arg3 : index to i32
              %c4_i32_35 = arith.constant 4 : i32
              %26 = arith.floordivsi %25, %c4_i32_35 : i32
              %27 = arith.muli %26, %c4_i32_35 : i32
              %28 = arith.subi %25, %27 : i32
              %c4_i32_36 = arith.constant 4 : i32
              %29 = arith.muli %28, %c4_i32_36 : i32
              %30 = arith.addi %24, %29 : i32
              %31 = arith.index_cast %30 : i32 to index
              %c0_i32_37 = arith.constant 0 : i32
              %32 = arith.index_cast %c0_i32_37 : i32 to index
              %c4_i32_38 = arith.constant 4 : i32
              %33 = arith.index_cast %c4_i32_38 : i32 to index
              %34 = arith.muli %arg6, %33 : index
              %35 = arith.addi %34, %32 : index
              %c0_i128 = arith.constant 0 : i128
              %c0_39 = arith.constant 0 : index
              %36 = arith.addi %31, %c0_39 : index
              %37 = memref.load %arg0[%36] : memref<384xf32>
              %38 = arith.bitcast %37 : f32 to i32
              %39 = arith.extui %38 : i32 to i128
              %40 = arith.ori %c0_i128, %39 : i128
              %c1_40 = arith.constant 1 : index
              %41 = arith.addi %31, %c1_40 : index
              %42 = memref.load %arg0[%41] : memref<384xf32>
              %43 = arith.bitcast %42 : f32 to i32
              %44 = arith.extui %43 : i32 to i128
              %c32_i128 = arith.constant 32 : i128
              %45 = arith.shli %44, %c32_i128 : i128
              %46 = arith.ori %40, %45 : i128
              %c2 = arith.constant 2 : index
              %47 = arith.addi %31, %c2 : index
              %48 = memref.load %arg0[%47] : memref<384xf32>
              %49 = arith.bitcast %48 : f32 to i32
              %50 = arith.extui %49 : i32 to i128
              %c64_i128 = arith.constant 64 : i128
              %51 = arith.shli %50, %c64_i128 : i128
              %52 = arith.ori %46, %51 : i128
              %c3 = arith.constant 3 : index
              %53 = arith.addi %31, %c3 : index
              %54 = memref.load %arg0[%53] : memref<384xf32>
              %55 = arith.bitcast %54 : f32 to i32
              %56 = arith.extui %55 : i32 to i128
              %c96_i128 = arith.constant 96 : i128
              %57 = arith.shli %56, %c96_i128 : i128
              %58 = arith.ori %52, %57 : i128
              %59 = arith.trunci %58 : i128 to i32
              %c0_41 = arith.constant 0 : index
              %60 = arith.addi %35, %c0_41 : index
              %c1_42 = arith.constant 1 : index
              %c4_i32_43 = arith.constant 4 : i32
              %61 = arith.index_cast %c4_i32_43 : i32 to index
              %62 = arith.muli %c1_42, %61 : index
              %63 = arith.divui %60, %62 : index
              %64 = arith.remui %60, %62 : index
              memref.store %59, %subview[%63, %64] : memref<8x4xi32, strided<[4, 1], offset: ?>>
              %c32_i128_44 = arith.constant 32 : i128
              %65 = arith.shrui %58, %c32_i128_44 : i128
              %66 = arith.trunci %65 : i128 to i32
              %c1_45 = arith.constant 1 : index
              %67 = arith.addi %35, %c1_45 : index
              %c1_46 = arith.constant 1 : index
              %c4_i32_47 = arith.constant 4 : i32
              %68 = arith.index_cast %c4_i32_47 : i32 to index
              %69 = arith.muli %c1_46, %68 : index
              %70 = arith.divui %67, %69 : index
              %71 = arith.remui %67, %69 : index
              memref.store %66, %subview[%70, %71] : memref<8x4xi32, strided<[4, 1], offset: ?>>
              %c64_i128_48 = arith.constant 64 : i128
              %72 = arith.shrui %58, %c64_i128_48 : i128
              %73 = arith.trunci %72 : i128 to i32
              %c2_49 = arith.constant 2 : index
              %74 = arith.addi %35, %c2_49 : index
              %c1_50 = arith.constant 1 : index
              %c4_i32_51 = arith.constant 4 : i32
              %75 = arith.index_cast %c4_i32_51 : i32 to index
              %76 = arith.muli %c1_50, %75 : index
              %77 = arith.divui %74, %76 : index
              %78 = arith.remui %74, %76 : index
              memref.store %73, %subview[%77, %78] : memref<8x4xi32, strided<[4, 1], offset: ?>>
              %c96_i128_52 = arith.constant 96 : i128
              %79 = arith.shrui %58, %c96_i128_52 : i128
              %80 = arith.trunci %79 : i128 to i32
              %c3_53 = arith.constant 3 : index
              %81 = arith.addi %35, %c3_53 : index
              %c1_54 = arith.constant 1 : index
              %c4_i32_55 = arith.constant 4 : i32
              %82 = arith.index_cast %c4_i32_55 : i32 to index
              %83 = arith.muli %c1_54, %82 : index
              %84 = arith.divui %81, %83 : index
              %85 = arith.remui %81, %83 : index
              memref.store %80, %subview[%84, %85] : memref<8x4xi32, strided<[4, 1], offset: ?>>
            }
          }
          %c0_i32_30 = arith.constant 0 : i32
          %12 = arith.index_cast %c0_i32_30 : i32 to index
          %c0_i32_31 = arith.constant 0 : i32
          memref.store %c0_i32_31, %subview_22[%12] : memref<1xi32, strided<[1], offset: ?>>
          %c0_i32_32 = arith.constant 0 : i32
          %13 = arith.index_cast %c0_i32_32 : i32 to index
          %c8_i32_33 = arith.constant 8 : i32
          %14 = arith.index_cast %c8_i32_33 : i32 to index
          %c1_34 = arith.constant 1 : index
          %15 = arith.addi %13, %14 : index
          scf.for %arg6 = %13 to %15 step %c1_34 {
            %16 = arith.index_cast %arg3 : index to i32
            %c12_i32 = arith.constant 12 : i32
            %17 = arith.cmpi slt, %16, %c12_i32 : i32
            %true = arith.constant true
            %18 = arith.andi %17, %true : i1
            scf.if %18 {
              %c0_i32_35 = arith.constant 0 : i32
              %19 = arith.index_cast %c0_i32_35 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %20 = arith.index_cast %c4_i32 : i32 to index
              %c1_36 = arith.constant 1 : index
              %21 = arith.addi %19, %20 : index
              scf.for %arg7 = %19 to %21 step %c1_36 {
                %22 = memref.load %subview[%arg6, %arg7] : memref<8x4xi32, strided<[4, 1], offset: ?>>
                %c2147483647_i32 = arith.constant 2147483647 : i32
                %23 = arith.andi %22, %c2147483647_i32 : i32
                %c0_i32_37 = arith.constant 0 : i32
                %24 = arith.index_cast %c0_i32_37 : i32 to index
                %c0_i32_38 = arith.constant 0 : i32
                %25 = arith.index_cast %c0_i32_38 : i32 to index
                %26 = memref.load %subview_22[%25] : memref<1xi32, strided<[1], offset: ?>>
                %27 = arith.cmpi ugt, %26, %23 : i32
                %28 = arith.select %27, %26, %23 : i32
                memref.store %28, %subview_22[%24] : memref<1xi32, strided<[1], offset: ?>>
              }
            }
          }
        }
      }
    }
    %c0_i32_13 = arith.constant 0 : i32
    %c0_i32_14 = arith.constant 0 : i32
    %c0_i32_15 = arith.constant 0 : i32
    %3 = arith.index_cast %c0_i32_15 : i32 to index
    %c2_i32 = arith.constant 2 : i32
    %4 = arith.index_cast %c2_i32 : i32 to index
    %c1_16 = arith.constant 1 : index
    %5 = arith.addi %3, %4 : index
    scf.for %arg3 = %3 to %5 step %c1_16 {
      memref.copy %alloca_3, %alloca_2 : memref<32x1xi32> to memref<32x1xi32>
      %c0_22 = arith.constant 0 : index
      %c32_i32_23 = arith.constant 32 : i32
      %7 = arith.index_cast %c32_i32_23 : i32 to index
      %c1_24 = arith.constant 1 : index
      scf.for %arg4 = %c0_22 to %7 step %c1_24 {
        %subview = memref.subview %alloca_4[%arg4, 0, 0] [1, 8, 4] [1, 1, 1] : memref<32x8x4xi32> to memref<8x4xi32, strided<[4, 1], offset: ?>>
        %subview_25 = memref.subview %alloca_3[%arg4, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_i32_26 = arith.constant 0 : i32
        %8 = arith.index_cast %c0_i32_26 : i32 to index
        %c0_i32_27 = arith.constant 0 : i32
        %9 = arith.index_cast %c0_i32_27 : i32 to index
        %10 = memref.load %subview_25[%9] : memref<1xi32, strided<[1], offset: ?>>
        %c0_i32_28 = arith.constant 0 : i32
        %11 = arith.index_cast %c0_i32_28 : i32 to index
        %12 = memref.load %subview_25[%11] : memref<1xi32, strided<[1], offset: ?>>
        %c-1_i32 = arith.constant -1 : i32
        %c32 = arith.constant 32 : index
        %13 = arith.remui %arg4, %c32 : index
        %14 = arith.subi %arg4, %13 : index
        %c2_i32_29 = arith.constant 2 : i32
        %15 = arith.index_cast %arg3 : index to i32
        %16 = arith.shrsi %c2_i32_29, %15 : i32
        %17 = arith.index_cast %16 : i32 to index
        %c32_30 = arith.constant 32 : index
        %c0_31 = arith.constant 0 : index
        %18 = arith.subi %13, %c0_31 : index
        %19 = arith.remui %17, %c32_30 : index
        %true = arith.constant true
        %20 = arith.index_cast %18 : index to i32
        %21 = arith.index_cast %17 : index to i32
        %22 = arith.xori %20, %21 : i32
        %23 = arith.index_cast %22 : i32 to index
        %24 = arith.cmpi ult, %23, %c32_30 : index
        %25 = arith.addi %c0_31, %23 : index
        %26 = arith.addi %14, %25 : index
        %c32_32 = arith.constant 32 : index
        %27 = arith.cmpi ult, %26, %c32_32 : index
        %28 = arith.index_cast %25 : index to i32
        %c1_i32 = arith.constant 1 : i32
        %29 = arith.shli %c1_i32, %28 : i32
        %c0_i32_33 = arith.constant 0 : i32
        %30 = arith.andi %c-1_i32, %29 : i32
        %31 = arith.cmpi ne, %30, %c0_i32_33 : i32
        %32 = arith.andi %27, %24 : i1
        %33 = arith.andi %32, %31 : i1
        %c0_34 = arith.constant 0 : index
        memref.store %12, %alloca_1[%c0_34] : memref<1xi32>
        scf.if %33 {
          %subview_35 = memref.subview %alloca_2[%26, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %c0_i32_36 = arith.constant 0 : i32
          %37 = arith.index_cast %c0_i32_36 : i32 to index
          %38 = memref.load %subview_35[%37] : memref<1xi32, strided<[1], offset: ?>>
          memref.store %38, %alloca_1[%c0_34] : memref<1xi32>
        }
        %34 = memref.load %alloca_1[%c0_34] : memref<1xi32>
        %35 = arith.cmpi ugt, %10, %34 : i32
        %36 = arith.select %35, %10, %34 : i32
        memref.store %36, %subview_25[%8] : memref<1xi32, strided<[1], offset: ?>>
      }
    }
    %c0_i32_17 = arith.constant 0 : i32
    %c0_i32_18 = arith.constant 0 : i32
    %c0_19 = arith.constant 0 : index
    %c32_i32_20 = arith.constant 32 : i32
    %6 = arith.index_cast %c32_i32_20 : i32 to index
    %c1_21 = arith.constant 1 : index
    scf.for %arg3 = %c0_19 to %6 step %c1_21 {
      %subview = memref.subview %alloca_4[%arg3, 0, 0] [1, 8, 4] [1, 1, 1] : memref<32x8x4xi32> to memref<8x4xi32, strided<[4, 1], offset: ?>>
      %subview_22 = memref.subview %alloca_3[%arg3, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
      %c0_23 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %7 = arith.index_cast %c1_i32 : i32 to index
      %c1_24 = arith.constant 1 : index
      scf.for %arg4 = %c0_23 to %7 step %c1_24 {
        %c0_25 = arith.constant 0 : index
        %c1_i32_26 = arith.constant 1 : i32
        %8 = arith.index_cast %c1_i32_26 : i32 to index
        %c1_27 = arith.constant 1 : index
        scf.for %arg5 = %c0_25 to %8 step %c1_27 {
          %c0_i32_28 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_28 : i32 to index
          %10 = memref.load %subview_22[%9] : memref<1xi32, strided<[1], offset: ?>>
          %11 = arith.bitcast %10 : i32 to f32
          %c0_i32_29 = arith.constant 0 : i32
          %12 = arith.index_cast %c0_i32_29 : i32 to index
          %cst = arith.constant 0.000000e+00 : f32
          %13 = arith.cmpf olt, %cst, %11 : f32
          %14 = scf.if %13 -> (f32) {
            %cst_33 = arith.constant 0.00787401571 : f32
            %26 = arith.mulf %11, %cst_33 : f32
            scf.yield %26 : f32
          } else {
            %cst_33 = arith.constant 1.000000e+00 : f32
            scf.yield %cst_33 : f32
          }
          memref.store %14, %alloca[%12] : memref<3xf32>
          %15 = arith.index_cast %arg3 : index to i32
          %c4_i32 = arith.constant 4 : i32
          %16 = arith.floordivsi %15, %c4_i32 : i32
          %17 = arith.muli %16, %c4_i32 : i32
          %18 = arith.subi %15, %17 : i32
          %c0_i32_30 = arith.constant 0 : i32
          %19 = arith.cmpi eq, %18, %c0_i32_30 : i32
          %20 = arith.index_cast %arg3 : index to i32
          %c12_i32 = arith.constant 12 : i32
          %21 = arith.cmpi slt, %20, %c12_i32 : i32
          %22 = arith.andi %19, %21 : i1
          scf.if %22 {
            %26 = arith.index_cast %arg3 : index to i32
            %c4_i32_33 = arith.constant 4 : i32
            %27 = arith.floordivsi %26, %c4_i32_33 : i32
            %28 = arith.index_cast %27 : i32 to index
            %c0_i32_34 = arith.constant 0 : i32
            %29 = arith.index_cast %c0_i32_34 : i32 to index
            %30 = memref.load %alloca[%29] : memref<3xf32>
            memref.store %30, %arg2[%28] : memref<3xf32>
          }
          %c0_i32_31 = arith.constant 0 : i32
          %23 = arith.index_cast %c0_i32_31 : i32 to index
          %24 = memref.load %alloca[%23] : memref<3xf32>
          %cst_32 = arith.constant 8.67361737E-19 : f32
          %25 = arith.cmpf olt, %24, %cst_32 : f32
          scf.if %25 {
            %c1_i32_33 = arith.constant 1 : i32
            %26 = arith.index_cast %c1_i32_33 : i32 to index
            %c0_i32_34 = arith.constant 0 : i32
            %27 = arith.index_cast %c0_i32_34 : i32 to index
            %28 = memref.load %alloca[%27] : memref<3xf32>
            %cst_35 = arith.constant 1.84467441E+19 : f32
            %29 = arith.mulf %28, %cst_35 : f32
            memref.store %29, %alloca[%26] : memref<3xf32>
            %c2_i32_36 = arith.constant 2 : i32
            %30 = arith.index_cast %c2_i32_36 : i32 to index
            %c1_i32_37 = arith.constant 1 : i32
            %31 = arith.index_cast %c1_i32_37 : i32 to index
            %32 = memref.load %alloca[%31] : memref<3xf32>
            %cst_38 = arith.constant 1.000000e+00 : f32
            %33 = arith.divf %cst_38, %32 : f32
            memref.store %33, %alloca[%30] : memref<3xf32>
            %c0_i32_39 = arith.constant 0 : i32
            %34 = arith.index_cast %c0_i32_39 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %35 = arith.index_cast %c8_i32 : i32 to index
            %c1_40 = arith.constant 1 : index
            %36 = arith.addi %34, %35 : index
            scf.for %arg6 = %34 to %36 step %c1_40 {
              %37 = arith.index_cast %arg3 : index to i32
              %c12_i32_41 = arith.constant 12 : i32
              %38 = arith.cmpi slt, %37, %c12_i32_41 : i32
              %true = arith.constant true
              %39 = arith.andi %38, %true : i1
              scf.if %39 {
                %c0_i32_42 = arith.constant 0 : i32
                %40 = arith.index_cast %c0_i32_42 : i32 to index
                %c1_i32_43 = arith.constant 1 : i32
                %41 = arith.index_cast %c1_i32_43 : i32 to index
                %c1_44 = arith.constant 1 : index
                %42 = arith.addi %40, %41 : index
                scf.for %arg7 = %40 to %42 step %c1_44 {
                  %c0_i32_48 = arith.constant 0 : i32
                  %46 = arith.index_cast %c0_i32_48 : i32 to index
                  %c4_i32_49 = arith.constant 4 : i32
                  %47 = arith.index_cast %c4_i32_49 : i32 to index
                  %c1_50 = arith.constant 1 : index
                  %48 = arith.addi %46, %47 : index
                  scf.for %arg8 = %46 to %48 step %c1_50 {
                    %49 = memref.load %subview[%arg6, %arg8] : memref<8x4xi32, strided<[4, 1], offset: ?>>
                    %50 = arith.bitcast %49 : i32 to f32
                    %cst_51 = arith.constant 1.84467441E+19 : f32
                    %51 = arith.mulf %50, %cst_51 : f32
                    %c2_i32_52 = arith.constant 2 : i32
                    %52 = arith.index_cast %c2_i32_52 : i32 to index
                    %53 = memref.load %alloca[%52] : memref<3xf32>
                    %54 = arith.mulf %51, %53 : f32
                    %cst_53 = arith.constant -1.000000e+00 : f32
                    %55 = arith.mulf %54, %cst_53 : f32
                    %c1_i32_54 = arith.constant 1 : i32
                    %56 = arith.index_cast %c1_i32_54 : i32 to index
                    %57 = memref.load %alloca[%56] : memref<3xf32>
                    %cst_55 = arith.constant 1.84467441E+19 : f32
                    %58 = arith.mulf %50, %cst_55 : f32
                    %59 = math.fma %55, %57, %58 : f32
                    %c2_i32_56 = arith.constant 2 : i32
                    %60 = arith.index_cast %c2_i32_56 : i32 to index
                    %61 = memref.load %alloca[%60] : memref<3xf32>
                    %cst_57 = arith.constant 1.84467441E+19 : f32
                    %62 = arith.mulf %50, %cst_57 : f32
                    %c2_i32_58 = arith.constant 2 : i32
                    %63 = arith.index_cast %c2_i32_58 : i32 to index
                    %64 = memref.load %alloca[%63] : memref<3xf32>
                    %65 = arith.mulf %62, %64 : f32
                    %66 = math.fma %59, %61, %65 : f32
                    %cst_59 = arith.constant -1.270000e+02 : f32
                    %67 = arith.cmpf ogt, %66, %cst_59 : f32
                    %68 = arith.select %67, %66, %cst_59 : f32
                    %cst_60 = arith.constant 1.270000e+02 : f32
                    %69 = arith.cmpf olt, %68, %cst_60 : f32
                    %70 = arith.select %69, %68, %cst_60 : f32
                    %cst_61 = arith.constant 0x4B400000 : f32
                    %71 = arith.addf %70, %cst_61 : f32
                    %72 = arith.bitcast %71 : f32 to i32
                    %73 = arith.trunci %72 : i32 to i8
                    memref.store %73, %alloca_0[%arg8] : memref<4xi8>
                  }
                }
                %c0_i32_45 = arith.constant 0 : i32
                %43 = arith.index_cast %c0_i32_45 : i32 to index
                %c4_i32_46 = arith.constant 4 : i32
                %44 = arith.index_cast %c4_i32_46 : i32 to index
                %c1_47 = arith.constant 1 : index
                %45 = arith.addi %43, %44 : index
                scf.for %arg7 = %43 to %45 step %c1_47 {
                  %46 = arith.index_cast %arg3 : index to i32
                  %c4_i32_48 = arith.constant 4 : i32
                  %47 = arith.floordivsi %46, %c4_i32_48 : i32
                  %c128_i32 = arith.constant 128 : i32
                  %48 = arith.muli %47, %c128_i32 : i32
                  %49 = arith.index_cast %arg6 : index to i32
                  %c16_i32 = arith.constant 16 : i32
                  %50 = arith.muli %49, %c16_i32 : i32
                  %51 = arith.addi %48, %50 : i32
                  %52 = arith.index_cast %arg3 : index to i32
                  %c4_i32_49 = arith.constant 4 : i32
                  %53 = arith.floordivsi %52, %c4_i32_49 : i32
                  %54 = arith.muli %53, %c4_i32_49 : i32
                  %55 = arith.subi %52, %54 : i32
                  %c4_i32_50 = arith.constant 4 : i32
                  %56 = arith.muli %55, %c4_i32_50 : i32
                  %57 = arith.addi %51, %56 : i32
                  %58 = arith.index_cast %arg7 : index to i32
                  %59 = arith.addi %57, %58 : i32
                  %60 = arith.index_cast %59 : i32 to index
                  %61 = memref.load %alloca_0[%arg7] : memref<4xi8>
                  memref.store %61, %arg1[%60] : memref<384xi8>
                }
              }
            }
          } else {
            %c1_i32_33 = arith.constant 1 : i32
            %26 = arith.index_cast %c1_i32_33 : i32 to index
            %c0_i32_34 = arith.constant 0 : i32
            %27 = arith.index_cast %c0_i32_34 : i32 to index
            %28 = memref.load %alloca[%27] : memref<3xf32>
            memref.store %28, %alloca[%26] : memref<3xf32>
            %c2_i32_35 = arith.constant 2 : i32
            %29 = arith.index_cast %c2_i32_35 : i32 to index
            %c1_i32_36 = arith.constant 1 : i32
            %30 = arith.index_cast %c1_i32_36 : i32 to index
            %31 = memref.load %alloca[%30] : memref<3xf32>
            %cst_37 = arith.constant 1.000000e+00 : f32
            %32 = arith.divf %cst_37, %31 : f32
            memref.store %32, %alloca[%29] : memref<3xf32>
            %c0_i32_38 = arith.constant 0 : i32
            %33 = arith.index_cast %c0_i32_38 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %34 = arith.index_cast %c8_i32 : i32 to index
            %c1_39 = arith.constant 1 : index
            %35 = arith.addi %33, %34 : index
            scf.for %arg6 = %33 to %35 step %c1_39 {
              %36 = arith.index_cast %arg3 : index to i32
              %c12_i32_40 = arith.constant 12 : i32
              %37 = arith.cmpi slt, %36, %c12_i32_40 : i32
              %true = arith.constant true
              %38 = arith.andi %37, %true : i1
              scf.if %38 {
                %c0_i32_41 = arith.constant 0 : i32
                %39 = arith.index_cast %c0_i32_41 : i32 to index
                %c1_i32_42 = arith.constant 1 : i32
                %40 = arith.index_cast %c1_i32_42 : i32 to index
                %c1_43 = arith.constant 1 : index
                %41 = arith.addi %39, %40 : index
                scf.for %arg7 = %39 to %41 step %c1_43 {
                  %c0_i32_47 = arith.constant 0 : i32
                  %45 = arith.index_cast %c0_i32_47 : i32 to index
                  %c4_i32_48 = arith.constant 4 : i32
                  %46 = arith.index_cast %c4_i32_48 : i32 to index
                  %c1_49 = arith.constant 1 : index
                  %47 = arith.addi %45, %46 : index
                  scf.for %arg8 = %45 to %47 step %c1_49 {
                    %48 = memref.load %subview[%arg6, %arg8] : memref<8x4xi32, strided<[4, 1], offset: ?>>
                    %49 = arith.bitcast %48 : i32 to f32
                    %c2_i32_50 = arith.constant 2 : i32
                    %50 = arith.index_cast %c2_i32_50 : i32 to index
                    %51 = memref.load %alloca[%50] : memref<3xf32>
                    %52 = arith.mulf %49, %51 : f32
                    %cst_51 = arith.constant -1.000000e+00 : f32
                    %53 = arith.mulf %52, %cst_51 : f32
                    %c1_i32_52 = arith.constant 1 : i32
                    %54 = arith.index_cast %c1_i32_52 : i32 to index
                    %55 = memref.load %alloca[%54] : memref<3xf32>
                    %56 = math.fma %53, %55, %49 : f32
                    %c2_i32_53 = arith.constant 2 : i32
                    %57 = arith.index_cast %c2_i32_53 : i32 to index
                    %58 = memref.load %alloca[%57] : memref<3xf32>
                    %c2_i32_54 = arith.constant 2 : i32
                    %59 = arith.index_cast %c2_i32_54 : i32 to index
                    %60 = memref.load %alloca[%59] : memref<3xf32>
                    %61 = arith.mulf %49, %60 : f32
                    %62 = math.fma %56, %58, %61 : f32
                    %cst_55 = arith.constant 0x4B400000 : f32
                    %63 = arith.addf %62, %cst_55 : f32
                    %64 = arith.bitcast %63 : f32 to i32
                    %65 = arith.trunci %64 : i32 to i8
                    memref.store %65, %alloca_0[%arg8] : memref<4xi8>
                  }
                }
                %c0_i32_44 = arith.constant 0 : i32
                %42 = arith.index_cast %c0_i32_44 : i32 to index
                %c4_i32_45 = arith.constant 4 : i32
                %43 = arith.index_cast %c4_i32_45 : i32 to index
                %c1_46 = arith.constant 1 : index
                %44 = arith.addi %42, %43 : index
                scf.for %arg7 = %42 to %44 step %c1_46 {
                  %45 = arith.index_cast %arg3 : index to i32
                  %c4_i32_47 = arith.constant 4 : i32
                  %46 = arith.floordivsi %45, %c4_i32_47 : i32
                  %c128_i32 = arith.constant 128 : i32
                  %47 = arith.muli %46, %c128_i32 : i32
                  %48 = arith.index_cast %arg6 : index to i32
                  %c16_i32 = arith.constant 16 : i32
                  %49 = arith.muli %48, %c16_i32 : i32
                  %50 = arith.addi %47, %49 : i32
                  %51 = arith.index_cast %arg3 : index to i32
                  %c4_i32_48 = arith.constant 4 : i32
                  %52 = arith.floordivsi %51, %c4_i32_48 : i32
                  %53 = arith.muli %52, %c4_i32_48 : i32
                  %54 = arith.subi %51, %53 : i32
                  %c4_i32_49 = arith.constant 4 : i32
                  %55 = arith.muli %54, %c4_i32_49 : i32
                  %56 = arith.addi %50, %55 : i32
                  %57 = arith.index_cast %arg7 : index to i32
                  %58 = arith.addi %56, %57 : i32
                  %59 = arith.index_cast %58 : i32 to index
                  %60 = memref.load %alloca_0[%arg7] : memref<4xi8>
                  memref.store %60, %arg1[%59] : memref<384xi8>
                }
              }
            }
          }
        }
      }
    }
    return
  }
}
