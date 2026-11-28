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
            %cst_16 = arith.constant 5.000000e-01 : f32
            %15 = arith.index_cast %arg4 : index to i32
            %c4_i32_17 = arith.constant 4 : i32
            %16 = arith.muli %15, %c4_i32_17 : i32
            %17 = arith.index_cast %arg5 : index to i32
            %18 = arith.addi %16, %17 : i32
            %19 = arith.index_cast %18 : i32 to index
            %20 = memref.load %alloca_0[%19] : memref<512xf32>
            %21 = arith.mulf %cst_16, %20 : f32
            %cst_18 = arith.constant 1.000000e+00 : f32
            %cst_19 = arith.constant 0.797884583 : f32
            %22 = arith.index_cast %arg4 : index to i32
            %c4_i32_20 = arith.constant 4 : i32
            %23 = arith.muli %22, %c4_i32_20 : i32
            %24 = arith.index_cast %arg5 : index to i32
            %25 = arith.addi %23, %24 : i32
            %26 = arith.index_cast %25 : i32 to index
            %27 = memref.load %alloca_0[%26] : memref<512xf32>
            %cst_21 = arith.constant 4.471500e-02 : f32
            %28 = arith.index_cast %arg4 : index to i32
            %c4_i32_22 = arith.constant 4 : i32
            %29 = arith.muli %28, %c4_i32_22 : i32
            %30 = arith.index_cast %arg5 : index to i32
            %31 = arith.addi %29, %30 : i32
            %32 = arith.index_cast %31 : i32 to index
            %33 = memref.load %alloca_0[%32] : memref<512xf32>
            %34 = arith.mulf %cst_21, %33 : f32
            %35 = arith.index_cast %arg4 : index to i32
            %c4_i32_23 = arith.constant 4 : i32
            %36 = arith.muli %35, %c4_i32_23 : i32
            %37 = arith.index_cast %arg5 : index to i32
            %38 = arith.addi %36, %37 : i32
            %39 = arith.index_cast %38 : i32 to index
            %40 = memref.load %alloca_0[%39] : memref<512xf32>
            %41 = arith.mulf %34, %40 : f32
            %42 = arith.index_cast %arg4 : index to i32
            %c4_i32_24 = arith.constant 4 : i32
            %43 = arith.muli %42, %c4_i32_24 : i32
            %44 = arith.index_cast %arg5 : index to i32
            %45 = arith.addi %43, %44 : i32
            %46 = arith.index_cast %45 : i32 to index
            %47 = memref.load %alloca_0[%46] : memref<512xf32>
            %48 = arith.mulf %41, %47 : f32
            %49 = arith.addf %27, %48 : f32
            %50 = arith.mulf %cst_19, %49 : f32
            %51 = math.tanh %50 : f32
            %52 = arith.addf %cst_18, %51 : f32
            %53 = arith.mulf %21, %52 : f32
            memref.store %53, %alloca[%14] : memref<512xf32>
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
