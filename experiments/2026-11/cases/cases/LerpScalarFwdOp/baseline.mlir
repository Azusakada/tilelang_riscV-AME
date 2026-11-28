module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xf32>, %arg2: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %alloca_1 = memref.alloca() : memref<512xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_2 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_3 = arith.constant 0 : index
      %c1_i32_4 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_4 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg4 = %c0_3 to %1 step %c1_5 {
        %cst = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<512xf32>)
        %cst_6 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_6 : f32) outs(%alloca_0 : memref<512xf32>)
        %cst_7 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_7 : f32) outs(%alloca : memref<512xf32>)
        %c0_8 = arith.constant 0 : index
        %c512_i32 = arith.constant 512 : i32
        %2 = arith.index_cast %c512_i32 : i32 to index
        %c1_9 = arith.constant 1 : index
        scf.for %arg5 = %c0_8 to %2 step %c1_9 {
          %true = arith.constant true
          %c512_i32_18 = arith.constant 512 : i32
          %8 = arith.index_cast %c512_i32_18 : i32 to index
          %c0_19 = arith.constant 0 : index
          %9 = arith.cmpi sge, %arg5, %c0_19 : index
          %10 = arith.andi %true, %9 : i1
          %11 = arith.cmpi slt, %arg5, %8 : index
          %12 = arith.andi %10, %11 : i1
          scf.if %12 {
            %true_20 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %13 = arith.index_cast %c256_i32 : i32 to index
            %c0_21 = arith.constant 0 : index
            %14 = arith.cmpi sge, %arg5, %c0_21 : index
            %15 = arith.andi %true_20, %14 : i1
            %16 = arith.cmpi slt, %arg5, %13 : index
            %17 = arith.andi %15, %16 : i1
            %18 = scf.if %17 -> (f32) {
              %19 = memref.load %arg0[%arg5] : memref<256xf32>
              scf.yield %19 : f32
            } else {
              %cst_22 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_22 : f32
            }
            memref.store %18, %alloca_1[%arg5] : memref<512xf32>
          }
        }
        %c0_10 = arith.constant 0 : index
        %c512_i32_11 = arith.constant 512 : i32
        %3 = arith.index_cast %c512_i32_11 : i32 to index
        %c1_12 = arith.constant 1 : index
        scf.for %arg5 = %c0_10 to %3 step %c1_12 {
          %true = arith.constant true
          %c512_i32_18 = arith.constant 512 : i32
          %8 = arith.index_cast %c512_i32_18 : i32 to index
          %c0_19 = arith.constant 0 : index
          %9 = arith.cmpi sge, %arg5, %c0_19 : index
          %10 = arith.andi %true, %9 : i1
          %11 = arith.cmpi slt, %arg5, %8 : index
          %12 = arith.andi %10, %11 : i1
          scf.if %12 {
            %true_20 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %13 = arith.index_cast %c256_i32 : i32 to index
            %c0_21 = arith.constant 0 : index
            %14 = arith.cmpi sge, %arg5, %c0_21 : index
            %15 = arith.andi %true_20, %14 : i1
            %16 = arith.cmpi slt, %arg5, %13 : index
            %17 = arith.andi %15, %16 : i1
            %18 = scf.if %17 -> (f32) {
              %19 = memref.load %arg1[%arg5] : memref<256xf32>
              scf.yield %19 : f32
            } else {
              %cst_22 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_22 : f32
            }
            memref.store %18, %alloca_0[%arg5] : memref<512xf32>
          }
        }
        %c0_i32_13 = arith.constant 0 : i32
        %4 = arith.index_cast %c0_i32_13 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %5 = arith.index_cast %c128_i32 : i32 to index
        %c1_14 = arith.constant 1 : index
        %6 = arith.addi %4, %5 : index
        scf.parallel (%arg5) = (%4) to (%6) step (%c1_14) {
          %c0_i32_18 = arith.constant 0 : i32
          %8 = arith.index_cast %c0_i32_18 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %9 = arith.index_cast %c4_i32 : i32 to index
          %c1_19 = arith.constant 1 : index
          %10 = arith.addi %8, %9 : index
          scf.parallel (%arg6) = (%8) to (%10) step (%c1_19) {
            %11 = arith.index_cast %arg5 : index to i32
            %c4_i32_20 = arith.constant 4 : i32
            %12 = arith.muli %11, %c4_i32_20 : i32
            %13 = arith.index_cast %arg6 : index to i32
            %14 = arith.addi %12, %13 : i32
            %15 = arith.index_cast %14 : i32 to index
            %16 = arith.index_cast %arg5 : index to i32
            %c4_i32_21 = arith.constant 4 : i32
            %17 = arith.muli %16, %c4_i32_21 : i32
            %18 = arith.index_cast %arg6 : index to i32
            %19 = arith.addi %17, %18 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = memref.load %alloca_1[%20] : memref<512xf32>
            %cst_22 = arith.constant 3.750000e-01 : f32
            %22 = arith.index_cast %arg5 : index to i32
            %c4_i32_23 = arith.constant 4 : i32
            %23 = arith.muli %22, %c4_i32_23 : i32
            %24 = arith.index_cast %arg6 : index to i32
            %25 = arith.addi %23, %24 : i32
            %26 = arith.index_cast %25 : i32 to index
            %27 = memref.load %alloca_0[%26] : memref<512xf32>
            %28 = arith.index_cast %arg5 : index to i32
            %c4_i32_24 = arith.constant 4 : i32
            %29 = arith.muli %28, %c4_i32_24 : i32
            %30 = arith.index_cast %arg6 : index to i32
            %31 = arith.addi %29, %30 : i32
            %32 = arith.index_cast %31 : i32 to index
            %33 = memref.load %alloca_1[%32] : memref<512xf32>
            %34 = arith.subf %27, %33 : f32
            %35 = arith.mulf %cst_22, %34 : f32
            %36 = arith.addf %21, %35 : f32
            memref.store %36, %alloca[%15] : memref<512xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_15 = arith.constant 0 : index
        %c512_i32_16 = arith.constant 512 : i32
        %7 = arith.index_cast %c512_i32_16 : i32 to index
        %c1_17 = arith.constant 1 : index
        scf.for %arg5 = %c0_15 to %7 step %c1_17 {
          %true = arith.constant true
          %c256_i32 = arith.constant 256 : i32
          %8 = arith.index_cast %c256_i32 : i32 to index
          %c0_18 = arith.constant 0 : index
          %9 = arith.cmpi sge, %arg5, %c0_18 : index
          %10 = arith.andi %true, %9 : i1
          %11 = arith.cmpi slt, %arg5, %8 : index
          %12 = arith.andi %10, %11 : i1
          scf.if %12 {
            %true_19 = arith.constant true
            %c512_i32_20 = arith.constant 512 : i32
            %13 = arith.index_cast %c512_i32_20 : i32 to index
            %c0_21 = arith.constant 0 : index
            %14 = arith.cmpi sge, %arg5, %c0_21 : index
            %15 = arith.andi %true_19, %14 : i1
            %16 = arith.cmpi slt, %arg5, %13 : index
            %17 = arith.andi %15, %16 : i1
            %18 = scf.if %17 -> (f32) {
              %19 = memref.load %alloca[%arg5] : memref<512xf32>
              scf.yield %19 : f32
            } else {
              %cst_22 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_22 : f32
            }
            memref.store %18, %arg2[%arg5] : memref<256xf32>
          }
        }
      }
    }
    return
  }
}
