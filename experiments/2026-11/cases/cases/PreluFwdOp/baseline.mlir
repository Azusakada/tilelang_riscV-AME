module {
  func.func @tilelang_entry(%arg0: memref<1024xf32>, %arg1: memref<4xf32>, %arg2: memref<1024xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_1 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_2 = arith.constant 1 : index
      scf.for %arg4 = %c0_1 to %1 step %c1_2 {
        %c0_3 = arith.constant 0 : index
        %c1_i32_4 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_4 : i32 to index
        %c1_5 = arith.constant 1 : index
        scf.for %arg5 = %c0_3 to %2 step %c1_5 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<512xf32>)
          %cst_6 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_6 : f32) outs(%alloca : memref<512xf32>)
          %c0_7 = arith.constant 0 : index
          %c512_i32 = arith.constant 512 : i32
          %3 = arith.index_cast %c512_i32 : i32 to index
          %c1_8 = arith.constant 1 : index
          scf.for %arg6 = %c0_7 to %3 step %c1_8 {
            %8 = arith.index_cast %arg3 : index to i32
            %c512_i32_14 = arith.constant 512 : i32
            %9 = arith.muli %8, %c512_i32_14 : i32
            %10 = arith.index_cast %9 : i32 to index
            %11 = arith.addi %arg6, %10 : index
            %true = arith.constant true
            %c512_i32_15 = arith.constant 512 : i32
            %12 = arith.index_cast %c512_i32_15 : i32 to index
            %c0_16 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg6, %c0_16 : index
            %14 = arith.andi %true, %13 : i1
            %15 = arith.cmpi slt, %arg6, %12 : index
            %16 = arith.andi %14, %15 : i1
            scf.if %16 {
              %true_17 = arith.constant true
              %c1024_i32 = arith.constant 1024 : i32
              %17 = arith.index_cast %c1024_i32 : i32 to index
              %c0_18 = arith.constant 0 : index
              %18 = arith.cmpi sge, %11, %c0_18 : index
              %19 = arith.andi %true_17, %18 : i1
              %20 = arith.cmpi slt, %11, %17 : index
              %21 = arith.andi %19, %20 : i1
              %22 = scf.if %21 -> (f32) {
                %23 = memref.load %arg0[%11] : memref<1024xf32>
                scf.yield %23 : f32
              } else {
                %cst_19 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_19 : f32
              }
              memref.store %22, %alloca_0[%arg6] : memref<512xf32>
            }
          }
          %c0_i32_9 = arith.constant 0 : i32
          %4 = arith.index_cast %c0_i32_9 : i32 to index
          %c128_i32 = arith.constant 128 : i32
          %5 = arith.index_cast %c128_i32 : i32 to index
          %c1_10 = arith.constant 1 : index
          %6 = arith.addi %4, %5 : index
          scf.parallel (%arg6) = (%4) to (%6) step (%c1_10) {
            %c0_i32_14 = arith.constant 0 : i32
            %8 = arith.index_cast %c0_i32_14 : i32 to index
            %c4_i32 = arith.constant 4 : i32
            %9 = arith.index_cast %c4_i32 : i32 to index
            %c1_15 = arith.constant 1 : index
            %10 = arith.addi %8, %9 : index
            scf.parallel (%arg7) = (%8) to (%10) step (%c1_15) {
              %11 = arith.index_cast %arg6 : index to i32
              %c4_i32_16 = arith.constant 4 : i32
              %12 = arith.muli %11, %c4_i32_16 : i32
              %13 = arith.index_cast %arg7 : index to i32
              %14 = arith.addi %12, %13 : i32
              %15 = arith.index_cast %14 : i32 to index
              %16 = memref.load %alloca_0[%15] : memref<512xf32>
              %17 = arith.index_cast %arg6 : index to i32
              %c64_i32 = arith.constant 64 : i32
              %18 = arith.floordivsi %17, %c64_i32 : i32
              %19 = arith.muli %18, %c64_i32 : i32
              %20 = arith.subi %17, %19 : i32
              %c16_i32 = arith.constant 16 : i32
              %21 = arith.floordivsi %20, %c16_i32 : i32
              %22 = arith.index_cast %21 : i32 to index
              %23 = memref.load %arg1[%22] : memref<4xf32>
              %24 = arith.index_cast %arg6 : index to i32
              %c4_i32_17 = arith.constant 4 : i32
              %25 = arith.muli %24, %c4_i32_17 : i32
              %26 = arith.index_cast %arg7 : index to i32
              %27 = arith.addi %25, %26 : i32
              %28 = arith.index_cast %27 : i32 to index
              %cst_18 = arith.constant 0.000000e+00 : f32
              %29 = arith.cmpf olt, %cst_18, %16 : f32
              %30 = scf.if %29 -> (f32) {
                scf.yield %16 : f32
              } else {
                %31 = arith.mulf %23, %16 : f32
                scf.yield %31 : f32
              }
              memref.store %30, %alloca[%28] : memref<512xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_11 = arith.constant 0 : index
          %c512_i32_12 = arith.constant 512 : i32
          %7 = arith.index_cast %c512_i32_12 : i32 to index
          %c1_13 = arith.constant 1 : index
          scf.for %arg6 = %c0_11 to %7 step %c1_13 {
            %8 = arith.index_cast %arg3 : index to i32
            %c512_i32_14 = arith.constant 512 : i32
            %9 = arith.muli %8, %c512_i32_14 : i32
            %10 = arith.index_cast %9 : i32 to index
            %11 = arith.addi %arg6, %10 : index
            %true = arith.constant true
            %c1024_i32 = arith.constant 1024 : i32
            %12 = arith.index_cast %c1024_i32 : i32 to index
            %c0_15 = arith.constant 0 : index
            %13 = arith.cmpi sge, %11, %c0_15 : index
            %14 = arith.andi %true, %13 : i1
            %15 = arith.cmpi slt, %11, %12 : index
            %16 = arith.andi %14, %15 : i1
            scf.if %16 {
              %true_16 = arith.constant true
              %c512_i32_17 = arith.constant 512 : i32
              %17 = arith.index_cast %c512_i32_17 : i32 to index
              %c0_18 = arith.constant 0 : index
              %18 = arith.cmpi sge, %arg6, %c0_18 : index
              %19 = arith.andi %true_16, %18 : i1
              %20 = arith.cmpi slt, %arg6, %17 : index
              %21 = arith.andi %19, %20 : i1
              %22 = scf.if %21 -> (f32) {
                %23 = memref.load %alloca[%arg6] : memref<512xf32>
                scf.yield %23 : f32
              } else {
                %cst_19 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_19 : f32
              }
              memref.store %22, %arg2[%11] : memref<1024xf32>
            }
          }
        }
      }
    }
    return
  }
}
