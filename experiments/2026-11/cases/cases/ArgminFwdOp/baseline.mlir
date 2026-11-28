module {
  func.func @tilelang_entry(%arg0: memref<4x256xf32>, %arg1: memref<4xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_0 = memref.alloca() : memref<1xi32>
    %alloca_1 = memref.alloca() : memref<128x1xi32>
    %alloca_2 = memref.alloca() : memref<128x1xi32>
    %alloca_3 = memref.alloca() : memref<1xi32>
    %alloca_4 = memref.alloca() : memref<1xi32>
    %alloca_5 = memref.alloca() : memref<128x1xi32>
    %alloca_6 = memref.alloca() : memref<128x1xi32>
    %alloca_7 = memref.alloca() : memref<1xi32>
    %alloca_8 = memref.alloca() : memref<4xi32>
    %alloca_9 = memref.alloca() : memref<4xi32>
    %alloca_10 = memref.alloca() : memref<1x256xf32>
    %alloca_11 = memref.alloca() : memref<128x1xi32>
    %alloca_12 = memref.alloca() : memref<128x1xi32>
    %alloca_13 = memref.alloca() : memref<4xi32>
    %alloca_14 = memref.alloca() : memref<4xi32>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_14 : memref<4xi32>)
      %c0_i32_15 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32_15 : i32) outs(%alloca_13 : memref<4xi32>)
      %c0_16 = arith.constant 0 : index
      %c128_i32 = arith.constant 128 : i32
      %1 = arith.index_cast %c128_i32 : i32 to index
      %c1_17 = arith.constant 1 : index
      scf.for %arg3 = %c0_16 to %1 step %c1_17 {
        %c0_50 = arith.constant 0 : index
        %c0_i32_51 = arith.constant 0 : i32
        memref.store %c0_i32_51, %alloca_12[%arg3, %c0_50] : memref<128x1xi32>
      }
      %c0_18 = arith.constant 0 : index
      %c128_i32_19 = arith.constant 128 : i32
      %2 = arith.index_cast %c128_i32_19 : i32 to index
      %c1_20 = arith.constant 1 : index
      scf.for %arg3 = %c0_18 to %2 step %c1_20 {
        %c0_50 = arith.constant 0 : index
        %c0_i32_51 = arith.constant 0 : i32
        memref.store %c0_i32_51, %alloca_11[%arg3, %c0_50] : memref<128x1xi32>
      }
      %c0_i32_21 = arith.constant 0 : i32
      %c0_i32_22 = arith.constant 0 : i32
      %c0_23 = arith.constant 0 : index
      %c128_i32_24 = arith.constant 128 : i32
      %3 = arith.index_cast %c128_i32_24 : i32 to index
      %c1_25 = arith.constant 1 : index
      scf.for %arg3 = %c0_23 to %3 step %c1_25 {
        %subview = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_50 = memref.subview %alloca_11[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_51 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %13 = arith.index_cast %c1_i32 : i32 to index
        %c1_52 = arith.constant 1 : index
        scf.for %arg4 = %c0_51 to %13 step %c1_52 {
          %c0_53 = arith.constant 0 : index
          %c1_i32_54 = arith.constant 1 : i32
          %14 = arith.index_cast %c1_i32_54 : i32 to index
          %c1_55 = arith.constant 1 : index
          scf.for %arg5 = %c0_53 to %14 step %c1_55 {
            %cst = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst : f32) outs(%alloca_10 : memref<1x256xf32>)
            %c0_i32_56 = arith.constant 0 : i32
            %15 = arith.index_cast %c0_i32_56 : i32 to index
            %c4_i32_57 = arith.constant 4 : i32
            %16 = arith.index_cast %c4_i32_57 : i32 to index
            %c1_58 = arith.constant 1 : index
            %17 = arith.addi %15, %16 : index
            scf.for %arg6 = %15 to %17 step %c1_58 {
              %c-2147483648_i32 = arith.constant -2147483648 : i32
              memref.store %c-2147483648_i32, %alloca_9[%arg6] : memref<4xi32>
              %c256_i32 = arith.constant 256 : i32
              memref.store %c256_i32, %alloca_8[%arg6] : memref<4xi32>
            }
            %c0_59 = arith.constant 0 : index
            %c1_i32_60 = arith.constant 1 : i32
            %18 = arith.index_cast %c1_i32_60 : i32 to index
            %c1_61 = arith.constant 1 : index
            scf.for %arg6 = %c0_59 to %18 step %c1_61 {
              %c0_71 = arith.constant 0 : index
              %c256_i32 = arith.constant 256 : i32
              %31 = arith.index_cast %c256_i32 : i32 to index
              %c1_72 = arith.constant 1 : index
              scf.for %arg7 = %c0_71 to %31 step %c1_72 {
                %true = arith.constant true
                %c1_i32_73 = arith.constant 1 : i32
                %32 = arith.index_cast %c1_i32_73 : i32 to index
                %c0_74 = arith.constant 0 : index
                %33 = arith.cmpi sge, %arg6, %c0_74 : index
                %34 = arith.andi %true, %33 : i1
                %35 = arith.cmpi slt, %arg6, %32 : index
                %36 = arith.andi %34, %35 : i1
                %c256_i32_75 = arith.constant 256 : i32
                %37 = arith.index_cast %c256_i32_75 : i32 to index
                %c0_76 = arith.constant 0 : index
                %38 = arith.cmpi sge, %arg7, %c0_76 : index
                %39 = arith.andi %36, %38 : i1
                %40 = arith.cmpi slt, %arg7, %37 : index
                %41 = arith.andi %39, %40 : i1
                scf.if %41 {
                  %true_77 = arith.constant true
                  %c4_i32_78 = arith.constant 4 : i32
                  %42 = arith.index_cast %c4_i32_78 : i32 to index
                  %c0_79 = arith.constant 0 : index
                  %43 = arith.cmpi sge, %arg2, %c0_79 : index
                  %44 = arith.andi %true_77, %43 : i1
                  %45 = arith.cmpi slt, %arg2, %42 : index
                  %46 = arith.andi %44, %45 : i1
                  %c256_i32_80 = arith.constant 256 : i32
                  %47 = arith.index_cast %c256_i32_80 : i32 to index
                  %c0_81 = arith.constant 0 : index
                  %48 = arith.cmpi sge, %arg7, %c0_81 : index
                  %49 = arith.andi %46, %48 : i1
                  %50 = arith.cmpi slt, %arg7, %47 : index
                  %51 = arith.andi %49, %50 : i1
                  %52 = scf.if %51 -> (f32) {
                    %53 = memref.load %arg0[%arg2, %arg7] : memref<4x256xf32>
                    scf.yield %53 : f32
                  } else {
                    %cst_82 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_82 : f32
                  }
                  memref.store %52, %alloca_10[%arg6, %arg7] : memref<1x256xf32>
                }
              }
            }
            %c0_i32_62 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_62 : i32 to index
            %c1_i32_63 = arith.constant 1 : i32
            %20 = arith.index_cast %c1_i32_63 : i32 to index
            %c1_64 = arith.constant 1 : index
            %21 = arith.addi %19, %20 : index
            scf.parallel (%arg6) = (%19) to (%21) step (%c1_64) {
              %c0_i32_71 = arith.constant 0 : i32
              %31 = arith.index_cast %c0_i32_71 : i32 to index
              %c256_i32 = arith.constant 256 : i32
              %32 = arith.index_cast %c256_i32 : i32 to index
              %c1_72 = arith.constant 1 : index
              %33 = arith.addi %31, %32 : index
              scf.parallel (%arg7) = (%31) to (%33) step (%c1_72) {
                %c0_i32_73 = arith.constant 0 : i32
                %34 = arith.index_cast %c0_i32_73 : i32 to index
                %35 = memref.load %alloca_10[%34, %arg7] : memref<1x256xf32>
                %cst_74 = arith.constant -1.000000e+00 : f32
                %36 = arith.mulf %35, %cst_74 : f32
                %c0_i32_75 = arith.constant 0 : i32
                %37 = arith.index_cast %c0_i32_75 : i32 to index
                %38 = arith.bitcast %36 : f32 to i32
                %c2147483647_i32 = arith.constant 2147483647 : i32
                %39 = arith.andi %38, %c2147483647_i32 : i32
                %40 = arith.bitcast %36 : f32 to i32
                %c31_i32 = arith.constant 31 : i32
                %41 = arith.shrsi %40, %c31_i32 : i32
                %42 = arith.xori %39, %41 : i32
                %43 = arith.bitcast %36 : f32 to i32
                %c31_i32_76 = arith.constant 31 : i32
                %44 = arith.shrsi %43, %c31_i32_76 : i32
                %45 = arith.subi %42, %44 : i32
                memref.store %45, %alloca_7[%37] : memref<1xi32>
                %c0_i32_77 = arith.constant 0 : i32
                %46 = arith.index_cast %c0_i32_77 : i32 to index
                %47 = memref.load %alloca_7[%46] : memref<1xi32>
                %c0_i32_78 = arith.constant 0 : i32
                %48 = arith.index_cast %c0_i32_78 : i32 to index
                %49 = memref.load %alloca_9[%48] : memref<4xi32>
                %50 = arith.cmpi slt, %49, %47 : i32
                %c0_i32_79 = arith.constant 0 : i32
                %51 = arith.index_cast %c0_i32_79 : i32 to index
                %52 = memref.load %alloca_9[%51] : memref<4xi32>
                %53 = arith.cmpi eq, %47, %52 : i32
                %54 = arith.index_cast %arg7 : index to i32
                %c0_i32_80 = arith.constant 0 : i32
                %55 = arith.index_cast %c0_i32_80 : i32 to index
                %56 = memref.load %alloca_8[%55] : memref<4xi32>
                %57 = arith.cmpi slt, %54, %56 : i32
                %58 = arith.andi %53, %57 : i1
                %59 = arith.ori %50, %58 : i1
                scf.if %59 {
                  %c0_i32_81 = arith.constant 0 : i32
                  %60 = arith.index_cast %c0_i32_81 : i32 to index
                  memref.store %47, %alloca_9[%60] : memref<4xi32>
                  %c0_i32_82 = arith.constant 0 : i32
                  %61 = arith.index_cast %c0_i32_82 : i32 to index
                  %62 = arith.index_cast %arg7 : index to i32
                  memref.store %62, %alloca_8[%61] : memref<4xi32>
                }
                scf.reduce 
              }
              scf.reduce 
            }
            %c0_i32_65 = arith.constant 0 : i32
            %22 = arith.index_cast %c0_i32_65 : i32 to index
            %c0_i32_66 = arith.constant 0 : i32
            %23 = arith.index_cast %c0_i32_66 : i32 to index
            %24 = memref.load %alloca_9[%23] : memref<4xi32>
            memref.store %24, %subview[%22] : memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_67 = arith.constant 0 : i32
            %25 = arith.index_cast %c0_i32_67 : i32 to index
            %c0_i32_68 = arith.constant 0 : i32
            %26 = arith.index_cast %c0_i32_68 : i32 to index
            %27 = memref.load %alloca_8[%26] : memref<4xi32>
            memref.store %27, %subview_50[%25] : memref<1xi32, strided<[1], offset: ?>>
            %c1_i32_69 = arith.constant 1 : i32
            %28 = arith.index_cast %c1_i32_69 : i32 to index
            %c3_i32 = arith.constant 3 : i32
            %29 = arith.index_cast %c3_i32 : i32 to index
            %c1_70 = arith.constant 1 : index
            %30 = arith.addi %28, %29 : index
            scf.for %arg6 = %28 to %30 step %c1_70 {
              %31 = memref.load %alloca_9[%arg6] : memref<4xi32>
              %32 = memref.load %alloca_8[%arg6] : memref<4xi32>
              %c0_i32_71 = arith.constant 0 : i32
              %33 = arith.index_cast %c0_i32_71 : i32 to index
              %34 = memref.load %subview[%33] : memref<1xi32, strided<[1], offset: ?>>
              %35 = arith.cmpi slt, %34, %31 : i32
              %c0_i32_72 = arith.constant 0 : i32
              %36 = arith.index_cast %c0_i32_72 : i32 to index
              %37 = memref.load %subview[%36] : memref<1xi32, strided<[1], offset: ?>>
              %38 = arith.cmpi eq, %31, %37 : i32
              %c0_i32_73 = arith.constant 0 : i32
              %39 = arith.index_cast %c0_i32_73 : i32 to index
              %40 = memref.load %subview_50[%39] : memref<1xi32, strided<[1], offset: ?>>
              %41 = arith.cmpi slt, %32, %40 : i32
              %42 = arith.andi %38, %41 : i1
              %43 = arith.ori %35, %42 : i1
              scf.if %43 {
                %c0_i32_74 = arith.constant 0 : i32
                %44 = arith.index_cast %c0_i32_74 : i32 to index
                memref.store %31, %subview[%44] : memref<1xi32, strided<[1], offset: ?>>
                %c0_i32_75 = arith.constant 0 : i32
                %45 = arith.index_cast %c0_i32_75 : i32 to index
                memref.store %32, %subview_50[%45] : memref<1xi32, strided<[1], offset: ?>>
              }
            }
          }
        }
      }
      %c0_i32_26 = arith.constant 0 : i32
      %c0_i32_27 = arith.constant 0 : i32
      %c0_i32_28 = arith.constant 0 : i32
      %4 = arith.index_cast %c0_i32_28 : i32 to index
      %c5_i32 = arith.constant 5 : i32
      %5 = arith.index_cast %c5_i32 : i32 to index
      %c1_29 = arith.constant 1 : index
      %6 = arith.addi %4, %5 : index
      scf.for %arg3 = %4 to %6 step %c1_29 {
        memref.copy %alloca_12, %alloca_6 : memref<128x1xi32> to memref<128x1xi32>
        memref.copy %alloca_11, %alloca_5 : memref<128x1xi32> to memref<128x1xi32>
        %c0_50 = arith.constant 0 : index
        %c128_i32_51 = arith.constant 128 : i32
        %13 = arith.index_cast %c128_i32_51 : i32 to index
        %c1_52 = arith.constant 1 : index
        scf.for %arg4 = %c0_50 to %13 step %c1_52 {
          %subview = memref.subview %alloca_12[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %subview_53 = memref.subview %alloca_11[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %c0_i32_54 = arith.constant 0 : i32
          %14 = arith.index_cast %c0_i32_54 : i32 to index
          %15 = memref.load %subview[%14] : memref<1xi32, strided<[1], offset: ?>>
          %c-1_i32 = arith.constant -1 : i32
          %c32 = arith.constant 32 : index
          %16 = arith.remui %arg4, %c32 : index
          %17 = arith.subi %arg4, %16 : index
          %c16_i32 = arith.constant 16 : i32
          %18 = arith.index_cast %arg3 : index to i32
          %19 = arith.shrsi %c16_i32, %18 : i32
          %20 = arith.index_cast %19 : i32 to index
          %c32_55 = arith.constant 32 : index
          %c0_56 = arith.constant 0 : index
          %21 = arith.subi %16, %c0_56 : index
          %22 = arith.remui %20, %c32_55 : index
          %true = arith.constant true
          %23 = arith.index_cast %21 : index to i32
          %24 = arith.index_cast %20 : index to i32
          %25 = arith.xori %23, %24 : i32
          %26 = arith.index_cast %25 : i32 to index
          %27 = arith.cmpi ult, %26, %c32_55 : index
          %28 = arith.addi %c0_56, %26 : index
          %29 = arith.addi %17, %28 : index
          %c128 = arith.constant 128 : index
          %30 = arith.cmpi ult, %29, %c128 : index
          %31 = arith.index_cast %28 : index to i32
          %c1_i32 = arith.constant 1 : i32
          %32 = arith.shli %c1_i32, %31 : i32
          %c0_i32_57 = arith.constant 0 : i32
          %33 = arith.andi %c-1_i32, %32 : i32
          %34 = arith.cmpi ne, %33, %c0_i32_57 : i32
          %35 = arith.andi %30, %27 : i1
          %36 = arith.andi %35, %34 : i1
          %c0_58 = arith.constant 0 : index
          memref.store %15, %alloca_4[%c0_58] : memref<1xi32>
          scf.if %36 {
            %subview_73 = memref.subview %alloca_6[%29, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_74 = arith.constant 0 : i32
            %73 = arith.index_cast %c0_i32_74 : i32 to index
            %74 = memref.load %subview_73[%73] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %74, %alloca_4[%c0_58] : memref<1xi32>
          }
          %37 = memref.load %alloca_4[%c0_58] : memref<1xi32>
          %c0_i32_59 = arith.constant 0 : i32
          %38 = arith.index_cast %c0_i32_59 : i32 to index
          %39 = memref.load %subview_53[%38] : memref<1xi32, strided<[1], offset: ?>>
          %c-1_i32_60 = arith.constant -1 : i32
          %c32_61 = arith.constant 32 : index
          %40 = arith.remui %arg4, %c32_61 : index
          %41 = arith.subi %arg4, %40 : index
          %c16_i32_62 = arith.constant 16 : i32
          %42 = arith.index_cast %arg3 : index to i32
          %43 = arith.shrsi %c16_i32_62, %42 : i32
          %44 = arith.index_cast %43 : i32 to index
          %c32_63 = arith.constant 32 : index
          %c0_64 = arith.constant 0 : index
          %45 = arith.subi %40, %c0_64 : index
          %46 = arith.remui %44, %c32_63 : index
          %true_65 = arith.constant true
          %47 = arith.index_cast %45 : index to i32
          %48 = arith.index_cast %44 : index to i32
          %49 = arith.xori %47, %48 : i32
          %50 = arith.index_cast %49 : i32 to index
          %51 = arith.cmpi ult, %50, %c32_63 : index
          %52 = arith.addi %c0_64, %50 : index
          %53 = arith.addi %41, %52 : index
          %c128_66 = arith.constant 128 : index
          %54 = arith.cmpi ult, %53, %c128_66 : index
          %55 = arith.index_cast %52 : index to i32
          %c1_i32_67 = arith.constant 1 : i32
          %56 = arith.shli %c1_i32_67, %55 : i32
          %c0_i32_68 = arith.constant 0 : i32
          %57 = arith.andi %c-1_i32_60, %56 : i32
          %58 = arith.cmpi ne, %57, %c0_i32_68 : i32
          %59 = arith.andi %54, %51 : i1
          %60 = arith.andi %59, %58 : i1
          %c0_69 = arith.constant 0 : index
          memref.store %39, %alloca_3[%c0_69] : memref<1xi32>
          scf.if %60 {
            %subview_73 = memref.subview %alloca_5[%53, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_74 = arith.constant 0 : i32
            %73 = arith.index_cast %c0_i32_74 : i32 to index
            %74 = memref.load %subview_73[%73] : memref<1xi32, strided<[1], offset: ?>>
            memref.store %74, %alloca_3[%c0_69] : memref<1xi32>
          }
          %61 = memref.load %alloca_3[%c0_69] : memref<1xi32>
          %c0_i32_70 = arith.constant 0 : i32
          %62 = arith.index_cast %c0_i32_70 : i32 to index
          %63 = memref.load %subview[%62] : memref<1xi32, strided<[1], offset: ?>>
          %64 = arith.cmpi slt, %63, %37 : i32
          %c0_i32_71 = arith.constant 0 : i32
          %65 = arith.index_cast %c0_i32_71 : i32 to index
          %66 = memref.load %subview[%65] : memref<1xi32, strided<[1], offset: ?>>
          %67 = arith.cmpi eq, %37, %66 : i32
          %c0_i32_72 = arith.constant 0 : i32
          %68 = arith.index_cast %c0_i32_72 : i32 to index
          %69 = memref.load %subview_53[%68] : memref<1xi32, strided<[1], offset: ?>>
          %70 = arith.cmpi slt, %61, %69 : i32
          %71 = arith.andi %67, %70 : i1
          %72 = arith.ori %64, %71 : i1
          scf.if %72 {
            %c0_i32_73 = arith.constant 0 : i32
            %73 = arith.index_cast %c0_i32_73 : i32 to index
            memref.store %37, %subview[%73] : memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_74 = arith.constant 0 : i32
            %74 = arith.index_cast %c0_i32_74 : i32 to index
            memref.store %61, %subview_53[%74] : memref<1xi32, strided<[1], offset: ?>>
          }
        }
      }
      %c0_i32_30 = arith.constant 0 : i32
      %c0_i32_31 = arith.constant 0 : i32
      %c0_32 = arith.constant 0 : index
      %c128_i32_33 = arith.constant 128 : i32
      %7 = arith.index_cast %c128_i32_33 : i32 to index
      %c1_34 = arith.constant 1 : index
      scf.for %arg3 = %c0_32 to %7 step %c1_34 {
        %subview = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_50 = memref.subview %alloca_11[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_51 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %13 = arith.index_cast %c1_i32 : i32 to index
        %c1_52 = arith.constant 1 : index
        scf.for %arg4 = %c0_51 to %13 step %c1_52 {
          %c0_53 = arith.constant 0 : index
          %c1_i32_54 = arith.constant 1 : i32
          %14 = arith.index_cast %c1_i32_54 : i32 to index
          %c1_55 = arith.constant 1 : index
          scf.for %arg5 = %c0_53 to %14 step %c1_55 {
            %15 = arith.index_cast %arg3 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %16 = arith.floordivsi %15, %c32_i32 : i32
            %17 = arith.muli %16, %c32_i32 : i32
            %18 = arith.subi %15, %17 : i32
            %c0_i32_56 = arith.constant 0 : i32
            %19 = arith.cmpi eq, %18, %c0_i32_56 : i32
            scf.if %19 {
              %20 = arith.index_cast %arg3 : index to i32
              %c32_i32_57 = arith.constant 32 : i32
              %21 = arith.floordivsi %20, %c32_i32_57 : i32
              %22 = arith.index_cast %21 : i32 to index
              %c0_i32_58 = arith.constant 0 : i32
              %23 = arith.index_cast %c0_i32_58 : i32 to index
              %24 = memref.load %subview[%23] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %24, %alloca_14[%22] : memref<4xi32>
              %25 = arith.index_cast %arg3 : index to i32
              %c32_i32_59 = arith.constant 32 : i32
              %26 = arith.floordivsi %25, %c32_i32_59 : i32
              %27 = arith.index_cast %26 : i32 to index
              %c0_i32_60 = arith.constant 0 : i32
              %28 = arith.index_cast %c0_i32_60 : i32 to index
              %29 = memref.load %subview_50[%28] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %29, %alloca_13[%27] : memref<4xi32>
            }
          }
        }
      }
      %c0_i32_35 = arith.constant 0 : i32
      %c0_i32_36 = arith.constant 0 : i32
      %c0_37 = arith.constant 0 : index
      %c128_i32_38 = arith.constant 128 : i32
      %8 = arith.index_cast %c128_i32_38 : i32 to index
      %c1_39 = arith.constant 1 : index
      scf.for %arg3 = %c0_37 to %8 step %c1_39 {
        %subview = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_50 = memref.subview %alloca_11[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_51 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %13 = arith.index_cast %c1_i32 : i32 to index
        %c1_52 = arith.constant 1 : index
        scf.for %arg4 = %c0_51 to %13 step %c1_52 {
          %c0_53 = arith.constant 0 : index
          %c1_i32_54 = arith.constant 1 : i32
          %14 = arith.index_cast %c1_i32_54 : i32 to index
          %c1_55 = arith.constant 1 : index
          scf.for %arg5 = %c0_53 to %14 step %c1_55 {
            %c0_i32_56 = arith.constant 0 : i32
            %15 = arith.index_cast %c0_i32_56 : i32 to index
            %c-2147483648_i32 = arith.constant -2147483648 : i32
            memref.store %c-2147483648_i32, %subview[%15] : memref<1xi32, strided<[1], offset: ?>>
            %c0_i32_57 = arith.constant 0 : i32
            %16 = arith.index_cast %c0_i32_57 : i32 to index
            %c256_i32 = arith.constant 256 : i32
            memref.store %c256_i32, %subview_50[%16] : memref<1xi32, strided<[1], offset: ?>>
            %17 = arith.index_cast %arg3 : index to i32
            %c32_i32 = arith.constant 32 : i32
            %18 = arith.floordivsi %17, %c32_i32 : i32
            %19 = arith.muli %18, %c32_i32 : i32
            %20 = arith.subi %17, %19 : i32
            %c4_i32_58 = arith.constant 4 : i32
            %21 = arith.cmpi slt, %20, %c4_i32_58 : i32
            scf.if %21 {
              %c0_i32_59 = arith.constant 0 : i32
              %22 = arith.index_cast %c0_i32_59 : i32 to index
              %23 = arith.index_cast %arg3 : index to i32
              %c32_i32_60 = arith.constant 32 : i32
              %24 = arith.floordivsi %23, %c32_i32_60 : i32
              %25 = arith.muli %24, %c32_i32_60 : i32
              %26 = arith.subi %23, %25 : i32
              %27 = arith.index_cast %26 : i32 to index
              %28 = memref.load %alloca_14[%27] : memref<4xi32>
              memref.store %28, %subview[%22] : memref<1xi32, strided<[1], offset: ?>>
              %c0_i32_61 = arith.constant 0 : i32
              %29 = arith.index_cast %c0_i32_61 : i32 to index
              %30 = arith.index_cast %arg3 : index to i32
              %c32_i32_62 = arith.constant 32 : i32
              %31 = arith.floordivsi %30, %c32_i32_62 : i32
              %32 = arith.muli %31, %c32_i32_62 : i32
              %33 = arith.subi %30, %32 : i32
              %34 = arith.index_cast %33 : i32 to index
              %35 = memref.load %alloca_13[%34] : memref<4xi32>
              memref.store %35, %subview_50[%29] : memref<1xi32, strided<[1], offset: ?>>
            }
          }
        }
      }
      %c0_i32_40 = arith.constant 0 : i32
      %c0_i32_41 = arith.constant 0 : i32
      %c0_i32_42 = arith.constant 0 : i32
      %9 = arith.index_cast %c0_i32_42 : i32 to index
      %c5_i32_43 = arith.constant 5 : i32
      %10 = arith.index_cast %c5_i32_43 : i32 to index
      %c1_44 = arith.constant 1 : index
      %11 = arith.addi %9, %10 : index
      scf.for %arg3 = %9 to %11 step %c1_44 {
        memref.copy %alloca_12, %alloca_2 : memref<128x1xi32> to memref<128x1xi32>
        memref.copy %alloca_11, %alloca_1 : memref<128x1xi32> to memref<128x1xi32>
        %c0_50 = arith.constant 0 : index
        %c128_i32_51 = arith.constant 128 : i32
        %13 = arith.index_cast %c128_i32_51 : i32 to index
        %c1_52 = arith.constant 1 : index
        scf.for %arg4 = %c0_50 to %13 step %c1_52 {
          %subview = memref.subview %alloca_12[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %subview_53 = memref.subview %alloca_11[%arg4, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %14 = arith.index_cast %arg4 : index to i32
          %c32_i32 = arith.constant 32 : i32
          %15 = arith.floordivsi %14, %c32_i32 : i32
          %c0_i32_54 = arith.constant 0 : i32
          %16 = arith.cmpi eq, %15, %c0_i32_54 : i32
          scf.if %16 {
            %c0_i32_55 = arith.constant 0 : i32
            %17 = arith.index_cast %c0_i32_55 : i32 to index
            %18 = memref.load %subview[%17] : memref<1xi32, strided<[1], offset: ?>>
            %c-1_i32 = arith.constant -1 : i32
            %c32 = arith.constant 32 : index
            %19 = arith.remui %arg4, %c32 : index
            %20 = arith.subi %arg4, %19 : index
            %c16_i32 = arith.constant 16 : i32
            %21 = arith.index_cast %arg3 : index to i32
            %22 = arith.shrsi %c16_i32, %21 : i32
            %23 = arith.index_cast %22 : i32 to index
            %c32_56 = arith.constant 32 : index
            %c0_57 = arith.constant 0 : index
            %24 = arith.subi %19, %c0_57 : index
            %25 = arith.remui %23, %c32_56 : index
            %true = arith.constant true
            %26 = arith.index_cast %24 : index to i32
            %27 = arith.index_cast %23 : index to i32
            %28 = arith.xori %26, %27 : i32
            %29 = arith.index_cast %28 : i32 to index
            %30 = arith.cmpi ult, %29, %c32_56 : index
            %31 = arith.addi %c0_57, %29 : index
            %32 = arith.addi %20, %31 : index
            %c128 = arith.constant 128 : index
            %33 = arith.cmpi ult, %32, %c128 : index
            %34 = arith.index_cast %31 : index to i32
            %c1_i32 = arith.constant 1 : i32
            %35 = arith.shli %c1_i32, %34 : i32
            %c0_i32_58 = arith.constant 0 : i32
            %36 = arith.andi %c-1_i32, %35 : i32
            %37 = arith.cmpi ne, %36, %c0_i32_58 : i32
            %38 = arith.andi %33, %30 : i1
            %39 = arith.andi %38, %37 : i1
            %c0_59 = arith.constant 0 : index
            memref.store %18, %alloca_0[%c0_59] : memref<1xi32>
            scf.if %39 {
              %subview_74 = memref.subview %alloca_2[%32, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
              %c0_i32_75 = arith.constant 0 : i32
              %76 = arith.index_cast %c0_i32_75 : i32 to index
              %77 = memref.load %subview_74[%76] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %77, %alloca_0[%c0_59] : memref<1xi32>
            }
            %40 = memref.load %alloca_0[%c0_59] : memref<1xi32>
            %c0_i32_60 = arith.constant 0 : i32
            %41 = arith.index_cast %c0_i32_60 : i32 to index
            %42 = memref.load %subview_53[%41] : memref<1xi32, strided<[1], offset: ?>>
            %c-1_i32_61 = arith.constant -1 : i32
            %c32_62 = arith.constant 32 : index
            %43 = arith.remui %arg4, %c32_62 : index
            %44 = arith.subi %arg4, %43 : index
            %c16_i32_63 = arith.constant 16 : i32
            %45 = arith.index_cast %arg3 : index to i32
            %46 = arith.shrsi %c16_i32_63, %45 : i32
            %47 = arith.index_cast %46 : i32 to index
            %c32_64 = arith.constant 32 : index
            %c0_65 = arith.constant 0 : index
            %48 = arith.subi %43, %c0_65 : index
            %49 = arith.remui %47, %c32_64 : index
            %true_66 = arith.constant true
            %50 = arith.index_cast %48 : index to i32
            %51 = arith.index_cast %47 : index to i32
            %52 = arith.xori %50, %51 : i32
            %53 = arith.index_cast %52 : i32 to index
            %54 = arith.cmpi ult, %53, %c32_64 : index
            %55 = arith.addi %c0_65, %53 : index
            %56 = arith.addi %44, %55 : index
            %c128_67 = arith.constant 128 : index
            %57 = arith.cmpi ult, %56, %c128_67 : index
            %58 = arith.index_cast %55 : index to i32
            %c1_i32_68 = arith.constant 1 : i32
            %59 = arith.shli %c1_i32_68, %58 : i32
            %c0_i32_69 = arith.constant 0 : i32
            %60 = arith.andi %c-1_i32_61, %59 : i32
            %61 = arith.cmpi ne, %60, %c0_i32_69 : i32
            %62 = arith.andi %57, %54 : i1
            %63 = arith.andi %62, %61 : i1
            %c0_70 = arith.constant 0 : index
            memref.store %42, %alloca[%c0_70] : memref<1xi32>
            scf.if %63 {
              %subview_74 = memref.subview %alloca_1[%56, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
              %c0_i32_75 = arith.constant 0 : i32
              %76 = arith.index_cast %c0_i32_75 : i32 to index
              %77 = memref.load %subview_74[%76] : memref<1xi32, strided<[1], offset: ?>>
              memref.store %77, %alloca[%c0_70] : memref<1xi32>
            }
            %64 = memref.load %alloca[%c0_70] : memref<1xi32>
            %c0_i32_71 = arith.constant 0 : i32
            %65 = arith.index_cast %c0_i32_71 : i32 to index
            %66 = memref.load %subview[%65] : memref<1xi32, strided<[1], offset: ?>>
            %67 = arith.cmpi slt, %66, %40 : i32
            %c0_i32_72 = arith.constant 0 : i32
            %68 = arith.index_cast %c0_i32_72 : i32 to index
            %69 = memref.load %subview[%68] : memref<1xi32, strided<[1], offset: ?>>
            %70 = arith.cmpi eq, %40, %69 : i32
            %c0_i32_73 = arith.constant 0 : i32
            %71 = arith.index_cast %c0_i32_73 : i32 to index
            %72 = memref.load %subview_53[%71] : memref<1xi32, strided<[1], offset: ?>>
            %73 = arith.cmpi slt, %64, %72 : i32
            %74 = arith.andi %70, %73 : i1
            %75 = arith.ori %67, %74 : i1
            scf.if %75 {
              %c0_i32_74 = arith.constant 0 : i32
              %76 = arith.index_cast %c0_i32_74 : i32 to index
              memref.store %40, %subview[%76] : memref<1xi32, strided<[1], offset: ?>>
              %c0_i32_75 = arith.constant 0 : i32
              %77 = arith.index_cast %c0_i32_75 : i32 to index
              memref.store %64, %subview_53[%77] : memref<1xi32, strided<[1], offset: ?>>
            }
          } else {
          }
        }
      }
      %c0_i32_45 = arith.constant 0 : i32
      %c0_i32_46 = arith.constant 0 : i32
      %c0_47 = arith.constant 0 : index
      %c128_i32_48 = arith.constant 128 : i32
      %12 = arith.index_cast %c128_i32_48 : i32 to index
      %c1_49 = arith.constant 1 : index
      scf.for %arg3 = %c0_47 to %12 step %c1_49 {
        %subview = memref.subview %alloca_12[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_50 = memref.subview %alloca_11[%arg3, 0] [1, 1] [1, 1] : memref<128x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %c0_51 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %13 = arith.index_cast %c1_i32 : i32 to index
        %c1_52 = arith.constant 1 : index
        scf.for %arg4 = %c0_51 to %13 step %c1_52 {
          %c0_53 = arith.constant 0 : index
          %c1_i32_54 = arith.constant 1 : i32
          %14 = arith.index_cast %c1_i32_54 : i32 to index
          %c1_55 = arith.constant 1 : index
          scf.for %arg5 = %c0_53 to %14 step %c1_55 {
            %15 = arith.index_cast %arg3 : index to i32
            %c0_i32_56 = arith.constant 0 : i32
            %16 = arith.cmpi eq, %15, %c0_i32_56 : i32
            scf.if %16 {
              %c0_i32_57 = arith.constant 0 : i32
              %17 = arith.index_cast %c0_i32_57 : i32 to index
              %18 = memref.load %subview_50[%17] : memref<1xi32, strided<[1], offset: ?>>
              %19 = arith.extsi %18 : i32 to i64
              memref.store %19, %arg1[%arg2] : memref<4xi64>
            }
          }
        }
      }
    }
    return
  }
}
