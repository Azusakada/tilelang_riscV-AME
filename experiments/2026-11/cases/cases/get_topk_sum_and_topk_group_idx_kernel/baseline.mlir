module {
  func.func @tilelang_entry(%arg0: memref<?x32xf32>, %arg1: memref<?x2xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_0 = memref.alloca() : memref<32xf32>
    %alloca_1 = memref.alloca() : memref<4xf32>
    %alloca_2 = memref.alloca() : memref<32xf32>
    %alloca_3 = memref.alloca() : memref<32xf32>
    %alloca_4 = memref.alloca() : memref<32xi32>
    %alloca_5 = memref.alloca() : memref<32xf32>
    %alloca_6 = memref.alloca() : memref<1x2xi32>
    %alloca_7 = memref.alloca() : memref<1x32xf32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x32xf32>
    %c0_8 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0_8 to %dim step %c1 {
      %cst = arith.constant 0.000000e+00 : f32
      linalg.fill ins(%cst : f32) outs(%alloca_7 : memref<1x32xf32>)
      %c0_i32 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_6 : memref<1x2xi32>)
      %c0_9 = arith.constant 0 : index
      %c32_i32 = arith.constant 32 : i32
      %0 = arith.index_cast %c32_i32 : i32 to index
      %c1_10 = arith.constant 1 : index
      scf.for %arg3 = %c0_9 to %0 step %c1_10 {
        %cst_44 = arith.constant 0.000000e+00 : f32
        memref.store %cst_44, %alloca_5[%arg3] : memref<32xf32>
      }
      %c0_11 = arith.constant 0 : index
      %c32_i32_12 = arith.constant 32 : i32
      %1 = arith.index_cast %c32_i32_12 : i32 to index
      %c1_13 = arith.constant 1 : index
      scf.for %arg3 = %c0_11 to %1 step %c1_13 {
        %c0_i32_44 = arith.constant 0 : i32
        memref.store %c0_i32_44, %alloca_4[%arg3] : memref<32xi32>
      }
      %c0_14 = arith.constant 0 : index
      %c32_i32_15 = arith.constant 32 : i32
      %2 = arith.index_cast %c32_i32_15 : i32 to index
      %c1_16 = arith.constant 1 : index
      scf.for %arg3 = %c0_14 to %2 step %c1_16 {
        %cst_44 = arith.constant 0.000000e+00 : f32
        memref.store %cst_44, %alloca_3[%arg3] : memref<32xf32>
      }
      %c0_17 = arith.constant 0 : index
      %c32_i32_18 = arith.constant 32 : i32
      %3 = arith.index_cast %c32_i32_18 : i32 to index
      %c1_19 = arith.constant 1 : index
      scf.for %arg3 = %c0_17 to %3 step %c1_19 {
        %cst_44 = arith.constant 0.000000e+00 : f32
        memref.store %cst_44, %alloca_2[%arg3] : memref<32xf32>
      }
      %c0_i32_20 = arith.constant 0 : i32
      %c0_i32_21 = arith.constant 0 : i32
      %c0_22 = arith.constant 0 : index
      %c32_i32_23 = arith.constant 32 : i32
      %4 = arith.index_cast %c32_i32_23 : i32 to index
      %c1_24 = arith.constant 1 : index
      scf.for %arg3 = %c0_22 to %4 step %c1_24 {
        %subview = memref.subview %alloca_5[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_44 = memref.subview %alloca_4[%arg3] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_45 = memref.subview %alloca_3[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_46 = memref.subview %alloca_2[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_47 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %11 = arith.index_cast %c1_i32 : i32 to index
        %c1_48 = arith.constant 1 : index
        scf.for %arg4 = %c0_47 to %11 step %c1_48 {
          %c0_49 = arith.constant 0 : index
          %c1_i32_50 = arith.constant 1 : i32
          %12 = arith.index_cast %c1_i32_50 : i32 to index
          %c1_51 = arith.constant 1 : index
          scf.for %arg5 = %c0_49 to %12 step %c1_51 {
            %c0_52 = arith.constant 0 : index
            %c1_i32_53 = arith.constant 1 : i32
            %13 = arith.index_cast %c1_i32_53 : i32 to index
            %c1_54 = arith.constant 1 : index
            scf.for %arg6 = %c0_52 to %13 step %c1_54 {
              %c0_55 = arith.constant 0 : index
              %c32_i32_56 = arith.constant 32 : i32
              %14 = arith.index_cast %c32_i32_56 : i32 to index
              %c1_57 = arith.constant 1 : index
              scf.for %arg7 = %c0_55 to %14 step %c1_57 {
                %true = arith.constant true
                %c1_i32_58 = arith.constant 1 : i32
                %15 = arith.index_cast %c1_i32_58 : i32 to index
                %c0_59 = arith.constant 0 : index
                %16 = arith.cmpi sge, %arg6, %c0_59 : index
                %17 = arith.andi %true, %16 : i1
                %18 = arith.cmpi slt, %arg6, %15 : index
                %19 = arith.andi %17, %18 : i1
                %c32_i32_60 = arith.constant 32 : i32
                %20 = arith.index_cast %c32_i32_60 : i32 to index
                %c0_61 = arith.constant 0 : index
                %21 = arith.cmpi sge, %arg7, %c0_61 : index
                %22 = arith.andi %19, %21 : i1
                %23 = arith.cmpi slt, %arg7, %20 : index
                %24 = arith.andi %22, %23 : i1
                scf.if %24 {
                  %true_62 = arith.constant true
                  %c0_63 = arith.constant 0 : index
                  %25 = arith.cmpi sge, %arg2, %c0_63 : index
                  %26 = arith.andi %true_62, %25 : i1
                  %27 = arith.cmpi slt, %arg2, %dim : index
                  %28 = arith.andi %26, %27 : i1
                  %c32_i32_64 = arith.constant 32 : i32
                  %29 = arith.index_cast %c32_i32_64 : i32 to index
                  %c0_65 = arith.constant 0 : index
                  %30 = arith.cmpi sge, %arg7, %c0_65 : index
                  %31 = arith.andi %28, %30 : i1
                  %32 = arith.cmpi slt, %arg7, %29 : index
                  %33 = arith.andi %31, %32 : i1
                  %34 = scf.if %33 -> (f32) {
                    %35 = memref.load %arg0[%arg2, %arg7] : memref<?x32xf32>
                    scf.yield %35 : f32
                  } else {
                    %cst_66 = arith.constant 0.000000e+00 : f32
                    scf.yield %cst_66 : f32
                  }
                  memref.store %34, %alloca_7[%arg6, %arg7] : memref<1x32xf32>
                }
              }
            }
          }
        }
      }
      %c0_i32_25 = arith.constant 0 : i32
      %c0_i32_26 = arith.constant 0 : i32
      %c0_27 = arith.constant 0 : index
      %c32_i32_28 = arith.constant 32 : i32
      %5 = arith.index_cast %c32_i32_28 : i32 to index
      %c1_29 = arith.constant 1 : index
      scf.for %arg3 = %c0_27 to %5 step %c1_29 {
        %subview = memref.subview %alloca_5[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_44 = memref.subview %alloca_4[%arg3] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_45 = memref.subview %alloca_3[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_46 = memref.subview %alloca_2[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_47 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %11 = arith.index_cast %c1_i32 : i32 to index
        %c1_48 = arith.constant 1 : index
        scf.for %arg4 = %c0_47 to %11 step %c1_48 {
          %c0_49 = arith.constant 0 : index
          %c1_i32_50 = arith.constant 1 : i32
          %12 = arith.index_cast %c1_i32_50 : i32 to index
          %c1_51 = arith.constant 1 : index
          scf.for %arg5 = %c0_49 to %12 step %c1_51 {
            %c0_i32_52 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_52 : i32 to index
            %cst_53 = arith.constant 0x7F800000 : f32
            %cst_54 = arith.constant -1.000000e+00 : f32
            %14 = arith.mulf %cst_53, %cst_54 : f32
            memref.store %14, %subview_45[%13] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_55 = arith.constant 0 : i32
            %15 = arith.index_cast %c0_i32_55 : i32 to index
            %cst_56 = arith.constant 0x7F800000 : f32
            %cst_57 = arith.constant -1.000000e+00 : f32
            %16 = arith.mulf %cst_56, %cst_57 : f32
            memref.store %16, %subview_46[%15] : memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_58 = arith.constant 0 : i32
            %17 = arith.index_cast %c0_i32_58 : i32 to index
            %cst_59 = arith.constant 0x7F800000 : f32
            %cst_60 = arith.constant -1.000000e+00 : f32
            %18 = arith.mulf %cst_59, %cst_60 : f32
            memref.store %18, %subview[%17] : memref<1xf32, strided<[1], offset: ?>>
            %19 = arith.index_cast %arg3 : index to i32
            %c4_i32_61 = arith.constant 4 : i32
            %20 = arith.cmpi slt, %19, %c4_i32_61 : i32
            scf.if %20 {
              %c0_i32_62 = arith.constant 0 : i32
              %21 = arith.index_cast %c0_i32_62 : i32 to index
              %c2_i32 = arith.constant 2 : i32
              %22 = arith.index_cast %c2_i32 : i32 to index
              %c1_63 = arith.constant 1 : index
              %23 = arith.addi %21, %22 : index
              scf.for %arg6 = %21 to %23 step %c1_63 {
                %c0_i32_67 = arith.constant 0 : i32
                %30 = arith.index_cast %c0_i32_67 : i32 to index
                %c4_i32_68 = arith.constant 4 : i32
                %31 = arith.index_cast %c4_i32_68 : i32 to index
                %c1_69 = arith.constant 1 : index
                %32 = arith.addi %30, %31 : index
                scf.for %arg7 = %30 to %32 step %c1_69 {
                  %c0_i32_70 = arith.constant 0 : i32
                  %33 = arith.index_cast %c0_i32_70 : i32 to index
                  %34 = arith.index_cast %arg3 : index to i32
                  %c8_i32 = arith.constant 8 : i32
                  %35 = arith.muli %34, %c8_i32 : i32
                  %36 = arith.index_cast %arg6 : index to i32
                  %37 = arith.index_cast %arg3 : index to i32
                  %38 = arith.addi %36, %37 : i32
                  %c2_i32_71 = arith.constant 2 : i32
                  %39 = arith.floordivsi %38, %c2_i32_71 : i32
                  %40 = arith.muli %39, %c2_i32_71 : i32
                  %41 = arith.subi %38, %40 : i32
                  %c4_i32_72 = arith.constant 4 : i32
                  %42 = arith.muli %41, %c4_i32_72 : i32
                  %43 = arith.addi %35, %42 : i32
                  %44 = arith.index_cast %arg7 : index to i32
                  %45 = arith.addi %43, %44 : i32
                  %46 = arith.index_cast %45 : i32 to index
                  %47 = memref.load %alloca_7[%33, %46] : memref<1x32xf32>
                  memref.store %47, %alloca_1[%arg7] : memref<4xf32>
                  %c0_i32_73 = arith.constant 0 : i32
                  %48 = arith.index_cast %c0_i32_73 : i32 to index
                  %49 = memref.load %subview_45[%48] : memref<1xf32, strided<[1], offset: ?>>
                  %50 = memref.load %alloca_1[%arg7] : memref<4xf32>
                  %51 = arith.cmpf olt, %49, %50 : f32
                  scf.if %51 {
                    %c0_i32_74 = arith.constant 0 : i32
                    %52 = arith.index_cast %c0_i32_74 : i32 to index
                    %c0_i32_75 = arith.constant 0 : i32
                    %53 = arith.index_cast %c0_i32_75 : i32 to index
                    %54 = memref.load %subview_45[%53] : memref<1xf32, strided<[1], offset: ?>>
                    memref.store %54, %subview_46[%52] : memref<1xf32, strided<[1], offset: ?>>
                    %c0_i32_76 = arith.constant 0 : i32
                    %55 = arith.index_cast %c0_i32_76 : i32 to index
                    %56 = memref.load %alloca_1[%arg7] : memref<4xf32>
                    memref.store %56, %subview_45[%55] : memref<1xf32, strided<[1], offset: ?>>
                  } else {
                    %c0_i32_74 = arith.constant 0 : i32
                    %52 = arith.index_cast %c0_i32_74 : i32 to index
                    %53 = memref.load %subview_46[%52] : memref<1xf32, strided<[1], offset: ?>>
                    %54 = memref.load %alloca_1[%arg7] : memref<4xf32>
                    %55 = arith.cmpf olt, %53, %54 : f32
                    scf.if %55 {
                      %c0_i32_75 = arith.constant 0 : i32
                      %56 = arith.index_cast %c0_i32_75 : i32 to index
                      %57 = memref.load %alloca_1[%arg7] : memref<4xf32>
                      memref.store %57, %subview_46[%56] : memref<1xf32, strided<[1], offset: ?>>
                    }
                  }
                }
              }
              %c0_i32_64 = arith.constant 0 : i32
              %24 = arith.index_cast %c0_i32_64 : i32 to index
              %c0_i32_65 = arith.constant 0 : i32
              %25 = arith.index_cast %c0_i32_65 : i32 to index
              %26 = memref.load %subview_45[%25] : memref<1xf32, strided<[1], offset: ?>>
              %c0_i32_66 = arith.constant 0 : i32
              %27 = arith.index_cast %c0_i32_66 : i32 to index
              %28 = memref.load %subview_46[%27] : memref<1xf32, strided<[1], offset: ?>>
              %29 = arith.addf %26, %28 : f32
              memref.store %29, %subview[%24] : memref<1xf32, strided<[1], offset: ?>>
            }
          }
        }
      }
      %c0_i32_30 = arith.constant 0 : i32
      %c0_i32_31 = arith.constant 0 : i32
      %c0_i32_32 = arith.constant 0 : i32
      %6 = arith.index_cast %c0_i32_32 : i32 to index
      %c4_i32 = arith.constant 4 : i32
      %7 = arith.index_cast %c4_i32 : i32 to index
      %c1_33 = arith.constant 1 : index
      %8 = arith.addi %6, %7 : index
      scf.for %arg3 = %6 to %8 step %c1_33 {
        memref.copy %alloca_5, %alloca_0 : memref<32xf32> to memref<32xf32>
        %c0_44 = arith.constant 0 : index
        %c32_i32_45 = arith.constant 32 : i32
        %11 = arith.index_cast %c32_i32_45 : i32 to index
        %c1_46 = arith.constant 1 : index
        scf.for %arg4 = %c0_44 to %11 step %c1_46 {
          %subview = memref.subview %alloca_5[%arg4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
          %subview_47 = memref.subview %alloca_4[%arg4] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
          %subview_48 = memref.subview %alloca_3[%arg4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
          %subview_49 = memref.subview %alloca_2[%arg4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_50 = arith.constant 0 : i32
          %12 = arith.index_cast %c0_i32_50 : i32 to index
          %13 = memref.load %subview[%12] : memref<1xf32, strided<[1], offset: ?>>
          %c-1_i32 = arith.constant -1 : i32
          %c32 = arith.constant 32 : index
          %14 = arith.remui %arg4, %c32 : index
          %15 = arith.subi %arg4, %14 : index
          %c32_51 = arith.constant 32 : index
          %c0_52 = arith.constant 0 : index
          %16 = arith.subi %14, %c0_52 : index
          %17 = arith.remui %arg3, %c32_51 : index
          %true = arith.constant true
          %18 = arith.addi %c0_52, %17 : index
          %19 = arith.addi %15, %18 : index
          %c32_53 = arith.constant 32 : index
          %20 = arith.cmpi ult, %19, %c32_53 : index
          %21 = arith.index_cast %18 : index to i32
          %c1_i32 = arith.constant 1 : i32
          %22 = arith.shli %c1_i32, %21 : i32
          %c0_i32_54 = arith.constant 0 : i32
          %23 = arith.andi %c-1_i32, %22 : i32
          %24 = arith.cmpi ne, %23, %c0_i32_54 : i32
          %25 = arith.andi %20, %true : i1
          %26 = arith.andi %25, %24 : i1
          %c0_55 = arith.constant 0 : index
          memref.store %13, %alloca[%c0_55] : memref<1xf32>
          scf.if %26 {
            %subview_58 = memref.subview %alloca_0[%19] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
            %c0_i32_59 = arith.constant 0 : i32
            %39 = arith.index_cast %c0_i32_59 : i32 to index
            %40 = memref.load %subview_58[%39] : memref<1xf32, strided<[1], offset: ?>>
            memref.store %40, %alloca[%c0_55] : memref<1xf32>
          }
          %27 = memref.load %alloca[%c0_55] : memref<1xf32>
          %c0_i32_56 = arith.constant 0 : i32
          %28 = arith.index_cast %c0_i32_56 : i32 to index
          %29 = memref.load %subview[%28] : memref<1xf32, strided<[1], offset: ?>>
          %30 = arith.cmpf olt, %29, %27 : f32
          %c0_i32_57 = arith.constant 0 : i32
          %31 = arith.index_cast %c0_i32_57 : i32 to index
          %32 = memref.load %subview[%31] : memref<1xf32, strided<[1], offset: ?>>
          %33 = arith.cmpf oeq, %27, %32 : f32
          %34 = arith.index_cast %arg3 : index to i32
          %35 = arith.index_cast %arg4 : index to i32
          %36 = arith.cmpi slt, %34, %35 : i32
          %37 = arith.andi %33, %36 : i1
          %38 = arith.ori %30, %37 : i1
          scf.if %38 {
            %c0_i32_58 = arith.constant 0 : i32
            %39 = arith.index_cast %c0_i32_58 : i32 to index
            %c0_i32_59 = arith.constant 0 : i32
            %40 = arith.index_cast %c0_i32_59 : i32 to index
            %41 = memref.load %subview_47[%40] : memref<1xi32, strided<[1], offset: ?>>
            %c1_i32_60 = arith.constant 1 : i32
            %42 = arith.addi %41, %c1_i32_60 : i32
            memref.store %42, %subview_47[%39] : memref<1xi32, strided<[1], offset: ?>>
          }
        }
      }
      %c0_i32_34 = arith.constant 0 : i32
      %c0_i32_35 = arith.constant 0 : i32
      %c0_36 = arith.constant 0 : index
      %c32_i32_37 = arith.constant 32 : i32
      %9 = arith.index_cast %c32_i32_37 : i32 to index
      %c1_38 = arith.constant 1 : index
      scf.for %arg3 = %c0_36 to %9 step %c1_38 {
        %subview = memref.subview %alloca_5[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_44 = memref.subview %alloca_4[%arg3] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_45 = memref.subview %alloca_3[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_46 = memref.subview %alloca_2[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_47 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %11 = arith.index_cast %c1_i32 : i32 to index
        %c1_48 = arith.constant 1 : index
        scf.for %arg4 = %c0_47 to %11 step %c1_48 {
          %c0_49 = arith.constant 0 : index
          %c1_i32_50 = arith.constant 1 : i32
          %12 = arith.index_cast %c1_i32_50 : i32 to index
          %c1_51 = arith.constant 1 : index
          scf.for %arg5 = %c0_49 to %12 step %c1_51 {
            %c0_i32_52 = arith.constant 0 : i32
            %13 = arith.index_cast %c0_i32_52 : i32 to index
            %14 = memref.load %subview_44[%13] : memref<1xi32, strided<[1], offset: ?>>
            %c2_i32 = arith.constant 2 : i32
            %15 = arith.cmpi slt, %14, %c2_i32 : i32
            scf.if %15 {
              %c0_i32_53 = arith.constant 0 : i32
              %16 = arith.index_cast %c0_i32_53 : i32 to index
              %c0_i32_54 = arith.constant 0 : i32
              %17 = arith.index_cast %c0_i32_54 : i32 to index
              %18 = memref.load %subview_44[%17] : memref<1xi32, strided<[1], offset: ?>>
              %19 = arith.index_cast %18 : i32 to index
              %20 = arith.index_cast %arg3 : index to i32
              memref.store %20, %alloca_6[%16, %19] : memref<1x2xi32>
            }
          }
        }
      }
      %c0_i32_39 = arith.constant 0 : i32
      %c0_i32_40 = arith.constant 0 : i32
      %c0_41 = arith.constant 0 : index
      %c32_i32_42 = arith.constant 32 : i32
      %10 = arith.index_cast %c32_i32_42 : i32 to index
      %c1_43 = arith.constant 1 : index
      scf.for %arg3 = %c0_41 to %10 step %c1_43 {
        %subview = memref.subview %alloca_5[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_44 = memref.subview %alloca_4[%arg3] [1] [1] : memref<32xi32> to memref<1xi32, strided<[1], offset: ?>>
        %subview_45 = memref.subview %alloca_3[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %subview_46 = memref.subview %alloca_2[%arg3] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_47 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %11 = arith.index_cast %c1_i32 : i32 to index
        %c1_48 = arith.constant 1 : index
        scf.for %arg4 = %c0_47 to %11 step %c1_48 {
          %c0_49 = arith.constant 0 : index
          %c1_i32_50 = arith.constant 1 : i32
          %12 = arith.index_cast %c1_i32_50 : i32 to index
          %c1_51 = arith.constant 1 : index
          scf.for %arg5 = %c0_49 to %12 step %c1_51 {
            %13 = arith.index_cast %arg3 : index to i32
            %c2_i32 = arith.constant 2 : i32
            %14 = arith.cmpi slt, %13, %c2_i32 : i32
            scf.if %14 {
              %c0_i32_52 = arith.constant 0 : i32
              %15 = arith.index_cast %c0_i32_52 : i32 to index
              %16 = memref.load %alloca_6[%15, %arg3] : memref<1x2xi32>
              %17 = arith.extsi %16 : i32 to i64
              memref.store %17, %arg1[%arg2, %arg3] : memref<?x2xi64>
            }
          }
        }
      }
    }
    return
  }
}
