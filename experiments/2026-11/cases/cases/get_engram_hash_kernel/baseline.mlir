module {
  func.func @tilelang_entry(%arg0: memref<?x3xi32>, %arg1: memref<2x3xi64>, %arg2: memref<2x2x8xi32>, %arg3: memref<2x16xi32>, %arg4: memref<2x?x16xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<32xi64>
    %alloca_0 = memref.alloca() : memref<16xi32>
    %alloca_1 = memref.alloca() : memref<16xi32>
    %alloca_2 = memref.alloca() : memref<2x8xi32>
    %alloca_3 = memref.alloca() : memref<3xi64>
    %alloca_4 = memref.alloca() : memref<3xi32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x3xi32>
    %c0_5 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg5 = %c0_5 to %0 step %c1 {
      %c0_6 = arith.constant 0 : index
      %1 = arith.index_cast %dim : index to i32
      %c31_i32 = arith.constant 31 : i32
      %2 = arith.addi %1, %c31_i32 : i32
      %c32_i32 = arith.constant 32 : i32
      %3 = arith.floordivsi %2, %c32_i32 : i32
      %4 = arith.index_cast %3 : i32 to index
      %c1_7 = arith.constant 1 : index
      scf.for %arg6 = %c0_6 to %4 step %c1_7 {
        %c0_i32 = arith.constant 0 : i32
        %c0_i32_8 = arith.constant 0 : i32
        %c0_9 = arith.constant 0 : index
        %c32_i32_10 = arith.constant 32 : i32
        %5 = arith.index_cast %c32_i32_10 : i32 to index
        %c1_11 = arith.constant 1 : index
        scf.for %arg7 = %c0_9 to %5 step %c1_11 {
          %c0_12 = arith.constant 0 : index
          %c1_i32 = arith.constant 1 : i32
          %6 = arith.index_cast %c1_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          scf.for %arg8 = %c0_12 to %6 step %c1_13 {
            %c0_14 = arith.constant 0 : index
            %c1_i32_15 = arith.constant 1 : i32
            %7 = arith.index_cast %c1_i32_15 : i32 to index
            %c1_16 = arith.constant 1 : index
            scf.for %arg9 = %c0_14 to %7 step %c1_16 {
              %c0_17 = arith.constant 0 : index
              %c32_i32_18 = arith.constant 32 : i32
              %8 = arith.index_cast %c32_i32_18 : i32 to index
              %c1_19 = arith.constant 1 : index
              scf.for %arg10 = %c0_17 to %8 step %c1_19 {
                %c0_i64 = arith.constant 0 : i64
                memref.store %c0_i64, %alloca[%arg10] : memref<32xi64>
              }
              %subview = memref.subview %alloca[%arg7] [1] [1] : memref<32xi64> to memref<1xi64, strided<[1], offset: ?>>
              %9 = arith.index_cast %dim : index to i32
              %10 = arith.index_cast %arg6 : index to i32
              %c32_i32_20 = arith.constant 32 : i32
              %11 = arith.muli %10, %c32_i32_20 : i32
              %12 = arith.index_cast %arg7 : index to i32
              %13 = arith.addi %11, %12 : i32
              %14 = arith.cmpi sle, %9, %13 : i32
              %true = arith.constant true
              %15 = arith.xori %14, %true : i1
              scf.if %15 {
                %c0_21 = arith.constant 0 : index
                %c3_i32 = arith.constant 3 : i32
                %16 = arith.index_cast %c3_i32 : i32 to index
                %c1_22 = arith.constant 1 : index
                scf.for %arg10 = %c0_21 to %16 step %c1_22 {
                  %true_38 = arith.constant true
                  %c3_i32_39 = arith.constant 3 : i32
                  %25 = arith.index_cast %c3_i32_39 : i32 to index
                  %c0_40 = arith.constant 0 : index
                  %26 = arith.cmpi sge, %arg10, %c0_40 : index
                  %27 = arith.andi %true_38, %26 : i1
                  %28 = arith.cmpi slt, %arg10, %25 : index
                  %29 = arith.andi %27, %28 : i1
                  scf.if %29 {
                    %true_41 = arith.constant true
                    %c2_i32_42 = arith.constant 2 : i32
                    %30 = arith.index_cast %c2_i32_42 : i32 to index
                    %c0_43 = arith.constant 0 : index
                    %31 = arith.cmpi sge, %arg5, %c0_43 : index
                    %32 = arith.andi %true_41, %31 : i1
                    %33 = arith.cmpi slt, %arg5, %30 : index
                    %34 = arith.andi %32, %33 : i1
                    %c3_i32_44 = arith.constant 3 : i32
                    %35 = arith.index_cast %c3_i32_44 : i32 to index
                    %c0_45 = arith.constant 0 : index
                    %36 = arith.cmpi sge, %arg10, %c0_45 : index
                    %37 = arith.andi %34, %36 : i1
                    %38 = arith.cmpi slt, %arg10, %35 : index
                    %39 = arith.andi %37, %38 : i1
                    %40 = scf.if %39 -> (i64) {
                      %41 = memref.load %arg1[%arg5, %arg10] : memref<2x3xi64>
                      scf.yield %41 : i64
                    } else {
                      %c0_i64_46 = arith.constant 0 : i64
                      scf.yield %c0_i64_46 : i64
                    }
                    memref.store %40, %alloca_3[%arg10] : memref<3xi64>
                  }
                }
                %c0_23 = arith.constant 0 : index
                %c2_i32_24 = arith.constant 2 : i32
                %17 = arith.index_cast %c2_i32_24 : i32 to index
                %c1_25 = arith.constant 1 : index
                scf.for %arg10 = %c0_23 to %17 step %c1_25 {
                  %c0_38 = arith.constant 0 : index
                  %c8_i32 = arith.constant 8 : i32
                  %25 = arith.index_cast %c8_i32 : i32 to index
                  %c1_39 = arith.constant 1 : index
                  scf.for %arg11 = %c0_38 to %25 step %c1_39 {
                    %true_40 = arith.constant true
                    %c2_i32_41 = arith.constant 2 : i32
                    %26 = arith.index_cast %c2_i32_41 : i32 to index
                    %c0_42 = arith.constant 0 : index
                    %27 = arith.cmpi sge, %arg10, %c0_42 : index
                    %28 = arith.andi %true_40, %27 : i1
                    %29 = arith.cmpi slt, %arg10, %26 : index
                    %30 = arith.andi %28, %29 : i1
                    %c8_i32_43 = arith.constant 8 : i32
                    %31 = arith.index_cast %c8_i32_43 : i32 to index
                    %c0_44 = arith.constant 0 : index
                    %32 = arith.cmpi sge, %arg11, %c0_44 : index
                    %33 = arith.andi %30, %32 : i1
                    %34 = arith.cmpi slt, %arg11, %31 : index
                    %35 = arith.andi %33, %34 : i1
                    scf.if %35 {
                      %true_45 = arith.constant true
                      %c2_i32_46 = arith.constant 2 : i32
                      %36 = arith.index_cast %c2_i32_46 : i32 to index
                      %c0_47 = arith.constant 0 : index
                      %37 = arith.cmpi sge, %arg5, %c0_47 : index
                      %38 = arith.andi %true_45, %37 : i1
                      %39 = arith.cmpi slt, %arg5, %36 : index
                      %40 = arith.andi %38, %39 : i1
                      %c2_i32_48 = arith.constant 2 : i32
                      %41 = arith.index_cast %c2_i32_48 : i32 to index
                      %c0_49 = arith.constant 0 : index
                      %42 = arith.cmpi sge, %arg10, %c0_49 : index
                      %43 = arith.andi %40, %42 : i1
                      %44 = arith.cmpi slt, %arg10, %41 : index
                      %45 = arith.andi %43, %44 : i1
                      %c8_i32_50 = arith.constant 8 : i32
                      %46 = arith.index_cast %c8_i32_50 : i32 to index
                      %c0_51 = arith.constant 0 : index
                      %47 = arith.cmpi sge, %arg11, %c0_51 : index
                      %48 = arith.andi %45, %47 : i1
                      %49 = arith.cmpi slt, %arg11, %46 : index
                      %50 = arith.andi %48, %49 : i1
                      %51 = scf.if %50 -> (i32) {
                        %52 = memref.load %arg2[%arg5, %arg10, %arg11] : memref<2x2x8xi32>
                        scf.yield %52 : i32
                      } else {
                        %c0_i32_52 = arith.constant 0 : i32
                        scf.yield %c0_i32_52 : i32
                      }
                      memref.store %51, %alloca_2[%arg10, %arg11] : memref<2x8xi32>
                    }
                  }
                }
                %c0_26 = arith.constant 0 : index
                %c16_i32 = arith.constant 16 : i32
                %18 = arith.index_cast %c16_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                scf.for %arg10 = %c0_26 to %18 step %c1_27 {
                  %true_38 = arith.constant true
                  %c16_i32_39 = arith.constant 16 : i32
                  %25 = arith.index_cast %c16_i32_39 : i32 to index
                  %c0_40 = arith.constant 0 : index
                  %26 = arith.cmpi sge, %arg10, %c0_40 : index
                  %27 = arith.andi %true_38, %26 : i1
                  %28 = arith.cmpi slt, %arg10, %25 : index
                  %29 = arith.andi %27, %28 : i1
                  scf.if %29 {
                    %true_41 = arith.constant true
                    %c2_i32_42 = arith.constant 2 : i32
                    %30 = arith.index_cast %c2_i32_42 : i32 to index
                    %c0_43 = arith.constant 0 : index
                    %31 = arith.cmpi sge, %arg5, %c0_43 : index
                    %32 = arith.andi %true_41, %31 : i1
                    %33 = arith.cmpi slt, %arg5, %30 : index
                    %34 = arith.andi %32, %33 : i1
                    %c16_i32_44 = arith.constant 16 : i32
                    %35 = arith.index_cast %c16_i32_44 : i32 to index
                    %c0_45 = arith.constant 0 : index
                    %36 = arith.cmpi sge, %arg10, %c0_45 : index
                    %37 = arith.andi %34, %36 : i1
                    %38 = arith.cmpi slt, %arg10, %35 : index
                    %39 = arith.andi %37, %38 : i1
                    %40 = scf.if %39 -> (i32) {
                      %41 = memref.load %arg3[%arg5, %arg10] : memref<2x16xi32>
                      scf.yield %41 : i32
                    } else {
                      %c0_i32_46 = arith.constant 0 : i32
                      scf.yield %c0_i32_46 : i32
                    }
                    memref.store %40, %alloca_1[%arg10] : memref<16xi32>
                  }
                }
                %c0_28 = arith.constant 0 : index
                %c3_i32_29 = arith.constant 3 : i32
                %19 = arith.index_cast %c3_i32_29 : i32 to index
                %c1_30 = arith.constant 1 : index
                scf.for %arg10 = %c0_28 to %19 step %c1_30 {
                  %25 = arith.index_cast %arg6 : index to i32
                  %c32_i32_38 = arith.constant 32 : i32
                  %26 = arith.muli %25, %c32_i32_38 : i32
                  %27 = arith.index_cast %arg7 : index to i32
                  %28 = arith.addi %26, %27 : i32
                  %29 = arith.index_cast %28 : i32 to index
                  %true_39 = arith.constant true
                  %c3_i32_40 = arith.constant 3 : i32
                  %30 = arith.index_cast %c3_i32_40 : i32 to index
                  %c0_41 = arith.constant 0 : index
                  %31 = arith.cmpi sge, %arg10, %c0_41 : index
                  %32 = arith.andi %true_39, %31 : i1
                  %33 = arith.cmpi slt, %arg10, %30 : index
                  %34 = arith.andi %32, %33 : i1
                  scf.if %34 {
                    %true_42 = arith.constant true
                    %c0_43 = arith.constant 0 : index
                    %35 = arith.cmpi sge, %29, %c0_43 : index
                    %36 = arith.andi %true_42, %35 : i1
                    %37 = arith.cmpi slt, %29, %dim : index
                    %38 = arith.andi %36, %37 : i1
                    %c3_i32_44 = arith.constant 3 : i32
                    %39 = arith.index_cast %c3_i32_44 : i32 to index
                    %c0_45 = arith.constant 0 : index
                    %40 = arith.cmpi sge, %arg10, %c0_45 : index
                    %41 = arith.andi %38, %40 : i1
                    %42 = arith.cmpi slt, %arg10, %39 : index
                    %43 = arith.andi %41, %42 : i1
                    %44 = scf.if %43 -> (i32) {
                      %45 = memref.load %arg0[%29, %arg10] : memref<?x3xi32>
                      scf.yield %45 : i32
                    } else {
                      %c0_i32_46 = arith.constant 0 : i32
                      scf.yield %c0_i32_46 : i32
                    }
                    memref.store %44, %alloca_4[%arg10] : memref<3xi32>
                  }
                }
                %c0_i32_31 = arith.constant 0 : i32
                %20 = arith.index_cast %c0_i32_31 : i32 to index
                %c0_i64 = arith.constant 0 : i64
                memref.store %c0_i64, %subview[%20] : memref<1xi64, strided<[1], offset: ?>>
                %c0_i32_32 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_32 : i32 to index
                %c3_i32_33 = arith.constant 3 : i32
                %22 = arith.index_cast %c3_i32_33 : i32 to index
                %c1_34 = arith.constant 1 : index
                %23 = arith.addi %21, %22 : index
                scf.for %arg10 = %21 to %23 step %c1_34 {
                  %c0_i32_38 = arith.constant 0 : i32
                  %25 = arith.index_cast %c0_i32_38 : i32 to index
                  %c0_i32_39 = arith.constant 0 : i32
                  %26 = arith.index_cast %c0_i32_39 : i32 to index
                  %27 = memref.load %subview[%26] : memref<1xi64, strided<[1], offset: ?>>
                  %28 = memref.load %alloca_4[%arg10] : memref<3xi32>
                  %29 = arith.extsi %28 : i32 to i64
                  %30 = memref.load %alloca_3[%arg10] : memref<3xi64>
                  %31 = arith.muli %29, %30 : i64
                  %32 = arith.xori %27, %31 : i64
                  memref.store %32, %subview[%25] : memref<1xi64, strided<[1], offset: ?>>
                  %c0_i32_40 = arith.constant 0 : i32
                  %33 = arith.index_cast %arg10 : index to i32
                  %34 = arith.cmpi slt, %c0_i32_40, %33 : i32
                  scf.if %34 {
                    %c0_i32_41 = arith.constant 0 : i32
                    %35 = arith.index_cast %c0_i32_41 : i32 to index
                    %c8_i32 = arith.constant 8 : i32
                    %36 = arith.index_cast %c8_i32 : i32 to index
                    %c1_42 = arith.constant 1 : index
                    %37 = arith.addi %35, %36 : index
                    scf.for %arg11 = %35 to %37 step %c1_42 {
                      %38 = arith.index_cast %arg10 : index to i32
                      %c8_i32_43 = arith.constant 8 : i32
                      %39 = arith.muli %38, %c8_i32_43 : i32
                      %40 = arith.index_cast %arg11 : index to i32
                      %41 = arith.addi %39, %40 : i32
                      %c8_i32_44 = arith.constant 8 : i32
                      %42 = arith.subi %41, %c8_i32_44 : i32
                      %43 = arith.index_cast %42 : i32 to index
                      %c0_i32_45 = arith.constant 0 : i32
                      %44 = arith.index_cast %c0_i32_45 : i32 to index
                      %45 = memref.load %subview[%44] : memref<1xi64, strided<[1], offset: ?>>
                      %46 = arith.index_cast %arg10 : index to i32
                      %c1_i32_46 = arith.constant 1 : i32
                      %47 = arith.subi %46, %c1_i32_46 : i32
                      %48 = arith.index_cast %47 : i32 to index
                      %49 = memref.load %alloca_2[%48, %arg11] : memref<2x8xi32>
                      %50 = arith.extsi %49 : i32 to i64
                      %51 = arith.floordivsi %45, %50 : i64
                      %52 = arith.muli %51, %50 : i64
                      %53 = arith.subi %45, %52 : i64
                      %54 = arith.index_cast %arg10 : index to i32
                      %c8_i32_47 = arith.constant 8 : i32
                      %55 = arith.muli %54, %c8_i32_47 : i32
                      %56 = arith.index_cast %arg11 : index to i32
                      %57 = arith.addi %55, %56 : i32
                      %c8_i32_48 = arith.constant 8 : i32
                      %58 = arith.subi %57, %c8_i32_48 : i32
                      %59 = arith.index_cast %58 : i32 to index
                      %60 = memref.load %alloca_1[%59] : memref<16xi32>
                      %61 = arith.extsi %60 : i32 to i64
                      %62 = arith.addi %53, %61 : i64
                      %63 = arith.trunci %62 : i64 to i32
                      memref.store %63, %alloca_0[%43] : memref<16xi32>
                    }
                  }
                }
                %c0_35 = arith.constant 0 : index
                %c16_i32_36 = arith.constant 16 : i32
                %24 = arith.index_cast %c16_i32_36 : i32 to index
                %c1_37 = arith.constant 1 : index
                scf.for %arg10 = %c0_35 to %24 step %c1_37 {
                  %25 = arith.index_cast %arg6 : index to i32
                  %c32_i32_38 = arith.constant 32 : i32
                  %26 = arith.muli %25, %c32_i32_38 : i32
                  %27 = arith.index_cast %arg7 : index to i32
                  %28 = arith.addi %26, %27 : i32
                  %29 = arith.index_cast %28 : i32 to index
                  %true_39 = arith.constant true
                  %c2_i32_40 = arith.constant 2 : i32
                  %30 = arith.index_cast %c2_i32_40 : i32 to index
                  %c0_41 = arith.constant 0 : index
                  %31 = arith.cmpi sge, %arg5, %c0_41 : index
                  %32 = arith.andi %true_39, %31 : i1
                  %33 = arith.cmpi slt, %arg5, %30 : index
                  %34 = arith.andi %32, %33 : i1
                  %c0_42 = arith.constant 0 : index
                  %35 = arith.cmpi sge, %29, %c0_42 : index
                  %36 = arith.andi %34, %35 : i1
                  %37 = arith.cmpi slt, %29, %dim : index
                  %38 = arith.andi %36, %37 : i1
                  %c16_i32_43 = arith.constant 16 : i32
                  %39 = arith.index_cast %c16_i32_43 : i32 to index
                  %c0_44 = arith.constant 0 : index
                  %40 = arith.cmpi sge, %arg10, %c0_44 : index
                  %41 = arith.andi %38, %40 : i1
                  %42 = arith.cmpi slt, %arg10, %39 : index
                  %43 = arith.andi %41, %42 : i1
                  scf.if %43 {
                    %true_45 = arith.constant true
                    %c16_i32_46 = arith.constant 16 : i32
                    %44 = arith.index_cast %c16_i32_46 : i32 to index
                    %c0_47 = arith.constant 0 : index
                    %45 = arith.cmpi sge, %arg10, %c0_47 : index
                    %46 = arith.andi %true_45, %45 : i1
                    %47 = arith.cmpi slt, %arg10, %44 : index
                    %48 = arith.andi %46, %47 : i1
                    %49 = scf.if %48 -> (i32) {
                      %50 = memref.load %alloca_0[%arg10] : memref<16xi32>
                      scf.yield %50 : i32
                    } else {
                      %c0_i32_48 = arith.constant 0 : i32
                      scf.yield %c0_i32_48 : i32
                    }
                    memref.store %49, %arg4[%arg5, %29, %arg10] : memref<2x?x16xi32>
                  }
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
