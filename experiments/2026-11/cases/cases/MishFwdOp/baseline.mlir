module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_2 = arith.constant 0 : index
      %c1_i32_3 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg3 = %c0_2 to %1 step %c1_4 {
        %cst = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<512xf32>)
        %cst_5 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_5 : f32) outs(%alloca : memref<512xf32>)
        %c0_6 = arith.constant 0 : index
        %c512_i32 = arith.constant 512 : i32
        %2 = arith.index_cast %c512_i32 : i32 to index
        %c1_7 = arith.constant 1 : index
        scf.for %arg4 = %c0_6 to %2 step %c1_7 {
          %true = arith.constant true
          %c512_i32_13 = arith.constant 512 : i32
          %7 = arith.index_cast %c512_i32_13 : i32 to index
          %c0_14 = arith.constant 0 : index
          %8 = arith.cmpi sge, %arg4, %c0_14 : index
          %9 = arith.andi %true, %8 : i1
          %10 = arith.cmpi slt, %arg4, %7 : index
          %11 = arith.andi %9, %10 : i1
          scf.if %11 {
            %true_15 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %12 = arith.index_cast %c256_i32 : i32 to index
            %c0_16 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg4, %c0_16 : index
            %14 = arith.andi %true_15, %13 : i1
            %15 = arith.cmpi slt, %arg4, %12 : index
            %16 = arith.andi %14, %15 : i1
            %17 = scf.if %16 -> (f32) {
              %18 = memref.load %arg0[%arg4] : memref<256xf32>
              scf.yield %18 : f32
            } else {
              %cst_17 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_17 : f32
            }
            memref.store %17, %alloca_0[%arg4] : memref<512xf32>
          }
        }
        %c0_i32_8 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_8 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %4 = arith.index_cast %c128_i32 : i32 to index
        %c1_9 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.parallel (%arg4) = (%3) to (%5) step (%c1_9) {
          %c0_i32_13 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_13 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %8 = arith.index_cast %c4_i32 : i32 to index
          %c1_14 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.parallel (%arg5) = (%7) to (%9) step (%c1_14) {
            %10 = arith.index_cast %arg4 : index to i32
            %c4_i32_15 = arith.constant 4 : i32
            %11 = arith.muli %10, %c4_i32_15 : i32
            %12 = arith.index_cast %arg5 : index to i32
            %13 = arith.addi %11, %12 : i32
            %14 = arith.index_cast %13 : i32 to index
            %15 = arith.index_cast %arg4 : index to i32
            %c4_i32_16 = arith.constant 4 : i32
            %16 = arith.muli %15, %c4_i32_16 : i32
            %17 = arith.index_cast %arg5 : index to i32
            %18 = arith.addi %16, %17 : i32
            %19 = arith.index_cast %18 : i32 to index
            %20 = memref.load %alloca_0[%19] : memref<512xf32>
            %21 = arith.index_cast %arg4 : index to i32
            %c4_i32_17 = arith.constant 4 : i32
            %22 = arith.muli %21, %c4_i32_17 : i32
            %23 = arith.index_cast %arg5 : index to i32
            %24 = arith.addi %22, %23 : i32
            %25 = arith.index_cast %24 : i32 to index
            %26 = memref.load %alloca_0[%25] : memref<512xf32>
            %cst_18 = arith.constant 2.000000e+01 : f32
            %27 = arith.cmpf olt, %26, %cst_18 : f32
            %28 = arith.select %27, %26, %cst_18 : f32
            %29 = math.exp %28 : f32
            %30 = arith.index_cast %arg4 : index to i32
            %c4_i32_19 = arith.constant 4 : i32
            %31 = arith.muli %30, %c4_i32_19 : i32
            %32 = arith.index_cast %arg5 : index to i32
            %33 = arith.addi %31, %32 : i32
            %34 = arith.index_cast %33 : i32 to index
            %35 = memref.load %alloca_0[%34] : memref<512xf32>
            %cst_20 = arith.constant 2.000000e+01 : f32
            %36 = arith.cmpf olt, %35, %cst_20 : f32
            %37 = arith.select %36, %35, %cst_20 : f32
            %38 = math.exp %37 : f32
            %39 = arith.mulf %29, %38 : f32
            %cst_21 = arith.constant 2.000000e+00 : f32
            %40 = arith.index_cast %arg4 : index to i32
            %c4_i32_22 = arith.constant 4 : i32
            %41 = arith.muli %40, %c4_i32_22 : i32
            %42 = arith.index_cast %arg5 : index to i32
            %43 = arith.addi %41, %42 : i32
            %44 = arith.index_cast %43 : i32 to index
            %45 = memref.load %alloca_0[%44] : memref<512xf32>
            %cst_23 = arith.constant 2.000000e+01 : f32
            %46 = arith.cmpf olt, %45, %cst_23 : f32
            %47 = arith.select %46, %45, %cst_23 : f32
            %48 = math.exp %47 : f32
            %49 = arith.mulf %cst_21, %48 : f32
            %50 = arith.addf %39, %49 : f32
            %51 = arith.mulf %20, %50 : f32
            %52 = arith.index_cast %arg4 : index to i32
            %c4_i32_24 = arith.constant 4 : i32
            %53 = arith.muli %52, %c4_i32_24 : i32
            %54 = arith.index_cast %arg5 : index to i32
            %55 = arith.addi %53, %54 : i32
            %56 = arith.index_cast %55 : i32 to index
            %57 = memref.load %alloca_0[%56] : memref<512xf32>
            %cst_25 = arith.constant 2.000000e+01 : f32
            %58 = arith.cmpf olt, %57, %cst_25 : f32
            %59 = arith.select %58, %57, %cst_25 : f32
            %60 = math.exp %59 : f32
            %61 = arith.index_cast %arg4 : index to i32
            %c4_i32_26 = arith.constant 4 : i32
            %62 = arith.muli %61, %c4_i32_26 : i32
            %63 = arith.index_cast %arg5 : index to i32
            %64 = arith.addi %62, %63 : i32
            %65 = arith.index_cast %64 : i32 to index
            %66 = memref.load %alloca_0[%65] : memref<512xf32>
            %cst_27 = arith.constant 2.000000e+01 : f32
            %67 = arith.cmpf olt, %66, %cst_27 : f32
            %68 = arith.select %67, %66, %cst_27 : f32
            %69 = math.exp %68 : f32
            %70 = arith.mulf %60, %69 : f32
            %cst_28 = arith.constant 2.000000e+00 : f32
            %71 = arith.index_cast %arg4 : index to i32
            %c4_i32_29 = arith.constant 4 : i32
            %72 = arith.muli %71, %c4_i32_29 : i32
            %73 = arith.index_cast %arg5 : index to i32
            %74 = arith.addi %72, %73 : i32
            %75 = arith.index_cast %74 : i32 to index
            %76 = memref.load %alloca_0[%75] : memref<512xf32>
            %cst_30 = arith.constant 2.000000e+01 : f32
            %77 = arith.cmpf olt, %76, %cst_30 : f32
            %78 = arith.select %77, %76, %cst_30 : f32
            %79 = math.exp %78 : f32
            %80 = arith.mulf %cst_28, %79 : f32
            %81 = arith.addf %70, %80 : f32
            %cst_31 = arith.constant 2.000000e+00 : f32
            %82 = arith.addf %81, %cst_31 : f32
            %83 = arith.divf %51, %82 : f32
            memref.store %83, %alloca[%14] : memref<512xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_10 = arith.constant 0 : index
        %c512_i32_11 = arith.constant 512 : i32
        %6 = arith.index_cast %c512_i32_11 : i32 to index
        %c1_12 = arith.constant 1 : index
        scf.for %arg4 = %c0_10 to %6 step %c1_12 {
          %true = arith.constant true
          %c256_i32 = arith.constant 256 : i32
          %7 = arith.index_cast %c256_i32 : i32 to index
          %c0_13 = arith.constant 0 : index
          %8 = arith.cmpi sge, %arg4, %c0_13 : index
          %9 = arith.andi %true, %8 : i1
          %10 = arith.cmpi slt, %arg4, %7 : index
          %11 = arith.andi %9, %10 : i1
          scf.if %11 {
            %true_14 = arith.constant true
            %c512_i32_15 = arith.constant 512 : i32
            %12 = arith.index_cast %c512_i32_15 : i32 to index
            %c0_16 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg4, %c0_16 : index
            %14 = arith.andi %true_14, %13 : i1
            %15 = arith.cmpi slt, %arg4, %12 : index
            %16 = arith.andi %14, %15 : i1
            %17 = scf.if %16 -> (f32) {
              %18 = memref.load %alloca[%arg4] : memref<512xf32>
              scf.yield %18 : f32
            } else {
              %cst_17 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_17 : f32
            }
            memref.store %17, %arg1[%arg4] : memref<256xf32>
          }
        }
      }
    }
    return
  }
}
