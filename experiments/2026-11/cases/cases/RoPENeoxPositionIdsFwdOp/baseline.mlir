module {
  func.func @tilelang_entry(%arg0: memref<64xf32>, %arg1: memref<8x2xf32>, %arg2: memref<8x2xf32>, %arg3: memref<4xi32>, %arg4: memref<1xi32>, %arg5: memref<64xf32>) attributes {llvm.emit_c_interface} {
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_0 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg6 = %c0 to %0 step %c1 {
      %c0_1 = arith.constant 0 : index
      %c1_i32_2 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_2 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg7 = %c0_1 to %1 step %c1_3 {
        %c0_i32_4 = arith.constant 0 : i32
        %2 = arith.index_cast %c0_i32_4 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %3 = arith.index_cast %c128_i32 : i32 to index
        %c1_5 = arith.constant 1 : index
        %4 = arith.addi %2, %3 : index
        scf.parallel (%arg8) = (%2) to (%4) step (%c1_5) {
          %c0_i32_12 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_12 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %12 = arith.index_cast %c4_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg9) = (%11) to (%13) step (%c1_13) {
            %14 = arith.index_cast %arg8 : index to i32
            %c1_i32_14 = arith.constant 1 : i32
            %15 = arith.cmpi slt, %14, %c1_i32_14 : i32
            scf.if %15 {
              %16 = arith.index_cast %arg8 : index to i32
              %c4_i32_15 = arith.constant 4 : i32
              %17 = arith.muli %16, %c4_i32_15 : i32
              %18 = arith.index_cast %arg9 : index to i32
              %19 = arith.addi %17, %18 : i32
              %20 = arith.index_cast %19 : i32 to index
              %21 = memref.load %arg3[%20] : memref<4xi32>
              %c0_i32_16 = arith.constant 0 : i32
              %c7_i32 = arith.constant 7 : i32
              %22 = arith.cmpi slt, %21, %c7_i32 : i32
              %23 = arith.select %22, %21, %c7_i32 : i32
              %24 = arith.cmpi sgt, %c0_i32_16, %23 : i32
              %25 = arith.select %24, %c0_i32_16, %23 : i32
              %26 = arith.cmpi ne, %21, %25 : i32
              scf.if %26 {
                %c0_i32_17 = arith.constant 0 : i32
                %27 = arith.index_cast %c0_i32_17 : i32 to index
                %28 = memref.load %arg4[%27] : memref<1xi32>
                %c1_i32_18 = arith.constant 1 : i32
                %29 = arith.addi %28, %c1_i32_18 : i32
                memref.store %29, %arg4[%27] : memref<1xi32>
              }
            }
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_i32_6 = arith.constant 0 : i32
        %5 = arith.index_cast %c0_i32_6 : i32 to index
        %c128_i32_7 = arith.constant 128 : i32
        %6 = arith.index_cast %c128_i32_7 : i32 to index
        %c1_8 = arith.constant 1 : index
        %7 = arith.addi %5, %6 : index
        scf.parallel (%arg8) = (%5) to (%7) step (%c1_8) {
          %c0_i32_12 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_12 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %12 = arith.index_cast %c4_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg9) = (%11) to (%13) step (%c1_13) {
            %14 = arith.index_cast %arg8 : index to i32
            %c4_i32_14 = arith.constant 4 : i32
            %15 = arith.cmpi slt, %14, %c4_i32_14 : i32
            scf.if %15 {
              %c0_i32_15 = arith.constant 0 : i32
              %16 = memref.load %arg3[%arg8] : memref<4xi32>
              %c7_i32 = arith.constant 7 : i32
              %17 = arith.cmpi slt, %16, %c7_i32 : i32
              %18 = arith.select %17, %16, %c7_i32 : i32
              %19 = arith.cmpi sgt, %c0_i32_15, %18 : i32
              %20 = arith.select %19, %c0_i32_15, %18 : i32
              %21 = arith.index_cast %arg8 : index to i32
              %c16_i32 = arith.constant 16 : i32
              %22 = arith.muli %21, %c16_i32 : i32
              %23 = arith.index_cast %arg9 : index to i32
              %c2_i32 = arith.constant 2 : i32
              %24 = arith.floordivsi %23, %c2_i32 : i32
              %c8_i32 = arith.constant 8 : i32
              %25 = arith.muli %24, %c8_i32 : i32
              %26 = arith.addi %22, %25 : i32
              %27 = arith.index_cast %arg9 : index to i32
              %c2_i32_16 = arith.constant 2 : i32
              %28 = arith.floordivsi %27, %c2_i32_16 : i32
              %29 = arith.muli %28, %c2_i32_16 : i32
              %30 = arith.subi %27, %29 : i32
              %31 = arith.addi %26, %30 : i32
              %32 = arith.index_cast %31 : i32 to index
              %33 = memref.load %arg0[%32] : memref<64xf32>
              %34 = arith.index_cast %arg8 : index to i32
              %c16_i32_17 = arith.constant 16 : i32
              %35 = arith.muli %34, %c16_i32_17 : i32
              %36 = arith.index_cast %arg9 : index to i32
              %c2_i32_18 = arith.constant 2 : i32
              %37 = arith.floordivsi %36, %c2_i32_18 : i32
              %c8_i32_19 = arith.constant 8 : i32
              %38 = arith.muli %37, %c8_i32_19 : i32
              %39 = arith.addi %35, %38 : i32
              %40 = arith.index_cast %arg9 : index to i32
              %c2_i32_20 = arith.constant 2 : i32
              %41 = arith.floordivsi %40, %c2_i32_20 : i32
              %42 = arith.muli %41, %c2_i32_20 : i32
              %43 = arith.subi %40, %42 : i32
              %44 = arith.addi %39, %43 : i32
              %c2_i32_21 = arith.constant 2 : i32
              %45 = arith.addi %44, %c2_i32_21 : i32
              %46 = arith.index_cast %45 : i32 to index
              %47 = memref.load %arg0[%46] : memref<64xf32>
              %c0_i32_22 = arith.constant 0 : i32
              %48 = arith.cmpi sle, %c0_i32_22, %20 : i32
              %c8_i32_23 = arith.constant 8 : i32
              %49 = arith.cmpi slt, %20, %c8_i32_23 : i32
              %50 = arith.andi %48, %49 : i1
              %51 = scf.if %50 -> (f32) {
                %87 = arith.index_cast %20 : i32 to index
                %88 = arith.index_cast %arg9 : index to i32
                %c2_i32_35 = arith.constant 2 : i32
                %89 = arith.floordivsi %88, %c2_i32_35 : i32
                %90 = arith.muli %89, %c2_i32_35 : i32
                %91 = arith.subi %88, %90 : i32
                %92 = arith.index_cast %91 : i32 to index
                %93 = memref.load %arg1[%87, %92] : memref<8x2xf32>
                scf.yield %93 : f32
              } else {
                %cst = arith.constant 0.000000e+00 : f32
                scf.yield %cst : f32
              }
              %c0_i32_24 = arith.constant 0 : i32
              %52 = arith.cmpi sle, %c0_i32_24, %20 : i32
              %c8_i32_25 = arith.constant 8 : i32
              %53 = arith.cmpi slt, %20, %c8_i32_25 : i32
              %54 = arith.andi %52, %53 : i1
              %55 = scf.if %54 -> (f32) {
                %87 = arith.index_cast %20 : i32 to index
                %88 = arith.index_cast %arg9 : index to i32
                %c2_i32_35 = arith.constant 2 : i32
                %89 = arith.floordivsi %88, %c2_i32_35 : i32
                %90 = arith.muli %89, %c2_i32_35 : i32
                %91 = arith.subi %88, %90 : i32
                %92 = arith.index_cast %91 : i32 to index
                %93 = memref.load %arg2[%87, %92] : memref<8x2xf32>
                scf.yield %93 : f32
              } else {
                %cst = arith.constant 0.000000e+00 : f32
                scf.yield %cst : f32
              }
              %56 = arith.index_cast %arg8 : index to i32
              %c16_i32_26 = arith.constant 16 : i32
              %57 = arith.muli %56, %c16_i32_26 : i32
              %58 = arith.index_cast %arg9 : index to i32
              %c2_i32_27 = arith.constant 2 : i32
              %59 = arith.floordivsi %58, %c2_i32_27 : i32
              %c8_i32_28 = arith.constant 8 : i32
              %60 = arith.muli %59, %c8_i32_28 : i32
              %61 = arith.addi %57, %60 : i32
              %62 = arith.index_cast %arg9 : index to i32
              %c2_i32_29 = arith.constant 2 : i32
              %63 = arith.floordivsi %62, %c2_i32_29 : i32
              %64 = arith.muli %63, %c2_i32_29 : i32
              %65 = arith.subi %62, %64 : i32
              %66 = arith.addi %61, %65 : i32
              %67 = arith.index_cast %66 : i32 to index
              %68 = arith.mulf %33, %51 : f32
              %69 = arith.mulf %47, %55 : f32
              %70 = arith.subf %68, %69 : f32
              memref.store %70, %arg5[%67] : memref<64xf32>
              %71 = arith.index_cast %arg8 : index to i32
              %c16_i32_30 = arith.constant 16 : i32
              %72 = arith.muli %71, %c16_i32_30 : i32
              %73 = arith.index_cast %arg9 : index to i32
              %c2_i32_31 = arith.constant 2 : i32
              %74 = arith.floordivsi %73, %c2_i32_31 : i32
              %c8_i32_32 = arith.constant 8 : i32
              %75 = arith.muli %74, %c8_i32_32 : i32
              %76 = arith.addi %72, %75 : i32
              %77 = arith.index_cast %arg9 : index to i32
              %c2_i32_33 = arith.constant 2 : i32
              %78 = arith.floordivsi %77, %c2_i32_33 : i32
              %79 = arith.muli %78, %c2_i32_33 : i32
              %80 = arith.subi %77, %79 : i32
              %81 = arith.addi %76, %80 : i32
              %c2_i32_34 = arith.constant 2 : i32
              %82 = arith.addi %81, %c2_i32_34 : i32
              %83 = arith.index_cast %82 : i32 to index
              %84 = arith.mulf %47, %51 : f32
              %85 = arith.mulf %33, %55 : f32
              %86 = arith.addf %84, %85 : f32
              memref.store %86, %arg5[%83] : memref<64xf32>
            }
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_i32_9 = arith.constant 0 : i32
        %8 = arith.index_cast %c0_i32_9 : i32 to index
        %c128_i32_10 = arith.constant 128 : i32
        %9 = arith.index_cast %c128_i32_10 : i32 to index
        %c1_11 = arith.constant 1 : index
        %10 = arith.addi %8, %9 : index
        scf.parallel (%arg8) = (%8) to (%10) step (%c1_11) {
          %c0_i32_12 = arith.constant 0 : i32
          %11 = arith.index_cast %c0_i32_12 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %12 = arith.index_cast %c4_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %13 = arith.addi %11, %12 : index
          scf.parallel (%arg9) = (%11) to (%13) step (%c1_13) {
            %14 = arith.index_cast %arg8 : index to i32
            %c8_i32 = arith.constant 8 : i32
            %15 = arith.cmpi slt, %14, %c8_i32 : i32
            scf.if %15 {
              %16 = arith.index_cast %arg8 : index to i32
              %c8_i32_14 = arith.constant 8 : i32
              %17 = arith.muli %16, %c8_i32_14 : i32
              %18 = arith.index_cast %arg9 : index to i32
              %19 = arith.addi %17, %18 : i32
              %c4_i32_15 = arith.constant 4 : i32
              %20 = arith.addi %19, %c4_i32_15 : i32
              %21 = arith.index_cast %20 : i32 to index
              %22 = arith.index_cast %arg8 : index to i32
              %c8_i32_16 = arith.constant 8 : i32
              %23 = arith.muli %22, %c8_i32_16 : i32
              %24 = arith.index_cast %arg9 : index to i32
              %25 = arith.addi %23, %24 : i32
              %c4_i32_17 = arith.constant 4 : i32
              %26 = arith.addi %25, %c4_i32_17 : i32
              %27 = arith.index_cast %26 : i32 to index
              %28 = memref.load %arg0[%27] : memref<64xf32>
              memref.store %28, %arg5[%21] : memref<64xf32>
            }
            scf.reduce 
          }
          scf.reduce 
        }
      }
    }
    return
  }
}
