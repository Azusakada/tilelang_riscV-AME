module {
  func.func @tilelang_entry(%arg0: memref<?x4x17xbf16>, %arg1: memref<?x17xbf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<32x128xf32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x4x17xbf16>
    %c0_0 = arith.constant 0 : index
    %0 = arith.index_cast %dim : index to i32
    %c31_i32 = arith.constant 31 : i32
    %1 = arith.addi %0, %c31_i32 : i32
    %c32_i32 = arith.constant 32 : i32
    %2 = arith.floordivsi %1, %c32_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0_0 to %3 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_1 = arith.constant 0 : i32
      %c0_2 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %4 = arith.index_cast %c1_i32 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg3 = %c0_2 to %4 step %c1_3 {
        %c0_4 = arith.constant 0 : index
        %c1_i32_5 = arith.constant 1 : i32
        %5 = arith.index_cast %c1_i32_5 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg4 = %c0_4 to %5 step %c1_6 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca : memref<32x128xf32>)
          %c0_i32_7 = arith.constant 0 : i32
          %c0_8 = arith.constant 0 : index
          %c32_i32_9 = arith.constant 32 : i32
          %6 = arith.index_cast %c32_i32_9 : i32 to index
          %c1_10 = arith.constant 1 : index
          scf.for %arg5 = %c0_8 to %6 step %c1_10 {
            %c0_16 = arith.constant 0 : index
            %c128_i32 = arith.constant 128 : i32
            %11 = arith.index_cast %c128_i32 : i32 to index
            %c1_17 = arith.constant 1 : index
            scf.for %arg6 = %c0_16 to %11 step %c1_17 {
              %12 = arith.sitofp %c0_i32_7 : i32 to f32
              memref.store %12, %alloca[%arg5, %arg6] : memref<32x128xf32>
            }
          }
          %c0_i32_11 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_11 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %8 = arith.index_cast %c4_i32 : i32 to index
          %c1_12 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.for %arg5 = %7 to %9 step %c1_12 {
            %c0_i32_16 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_16 : i32 to index
            %c32_i32_17 = arith.constant 32 : i32
            %12 = arith.index_cast %c32_i32_17 : i32 to index
            %c1_18 = arith.constant 1 : index
            %13 = arith.addi %11, %12 : index
            scf.parallel (%arg6) = (%11) to (%13) step (%c1_18) {
              %c0_i32_19 = arith.constant 0 : i32
              %14 = arith.index_cast %c0_i32_19 : i32 to index
              %c128_i32 = arith.constant 128 : i32
              %15 = arith.index_cast %c128_i32 : i32 to index
              %c1_20 = arith.constant 1 : index
              %16 = arith.addi %14, %15 : index
              scf.parallel (%arg7) = (%14) to (%16) step (%c1_20) {
                %17 = arith.index_cast %arg2 : index to i32
                %c32_i32_21 = arith.constant 32 : i32
                %18 = arith.muli %17, %c32_i32_21 : i32
                %19 = arith.index_cast %arg6 : index to i32
                %20 = arith.addi %18, %19 : i32
                %21 = arith.index_cast %dim : index to i32
                %22 = arith.cmpi slt, %20, %21 : i32
                %23 = arith.index_cast %arg7 : index to i32
                %c17_i32 = arith.constant 17 : i32
                %24 = arith.cmpi slt, %23, %c17_i32 : i32
                %25 = arith.andi %22, %24 : i1
                scf.if %25 {
                  %26 = memref.load %alloca[%arg6, %arg7] : memref<32x128xf32>
                  %27 = arith.index_cast %arg2 : index to i32
                  %c32_i32_22 = arith.constant 32 : i32
                  %28 = arith.muli %27, %c32_i32_22 : i32
                  %29 = arith.index_cast %arg6 : index to i32
                  %30 = arith.addi %28, %29 : i32
                  %31 = arith.index_cast %30 : i32 to index
                  %32 = memref.load %arg0[%31, %arg5, %arg7] : memref<?x4x17xbf16>
                  %33 = arith.extf %32 : bf16 to f32
                  %34 = arith.addf %26, %33 : f32
                  memref.store %34, %alloca[%arg6, %arg7] : memref<32x128xf32>
                }
                scf.reduce 
              }
              scf.reduce 
            }
          }
          %c0_13 = arith.constant 0 : index
          %c32_i32_14 = arith.constant 32 : i32
          %10 = arith.index_cast %c32_i32_14 : i32 to index
          %c1_15 = arith.constant 1 : index
          scf.for %arg5 = %c0_13 to %10 step %c1_15 {
            %c0_16 = arith.constant 0 : index
            %c128_i32 = arith.constant 128 : i32
            %11 = arith.index_cast %c128_i32 : i32 to index
            %c1_17 = arith.constant 1 : index
            scf.for %arg6 = %c0_16 to %11 step %c1_17 {
              %12 = arith.index_cast %arg2 : index to i32
              %c32_i32_18 = arith.constant 32 : i32
              %13 = arith.muli %12, %c32_i32_18 : i32
              %14 = arith.index_cast %13 : i32 to index
              %15 = arith.addi %arg5, %14 : index
              %true = arith.constant true
              %c0_19 = arith.constant 0 : index
              %16 = arith.cmpi sge, %15, %c0_19 : index
              %17 = arith.andi %true, %16 : i1
              %18 = arith.cmpi slt, %15, %dim : index
              %19 = arith.andi %17, %18 : i1
              %c17_i32 = arith.constant 17 : i32
              %20 = arith.index_cast %c17_i32 : i32 to index
              %c0_20 = arith.constant 0 : index
              %21 = arith.cmpi sge, %arg6, %c0_20 : index
              %22 = arith.andi %19, %21 : i1
              %23 = arith.cmpi slt, %arg6, %20 : index
              %24 = arith.andi %22, %23 : i1
              scf.if %24 {
                %true_21 = arith.constant true
                %c32_i32_22 = arith.constant 32 : i32
                %25 = arith.index_cast %c32_i32_22 : i32 to index
                %c0_23 = arith.constant 0 : index
                %26 = arith.cmpi sge, %arg5, %c0_23 : index
                %27 = arith.andi %true_21, %26 : i1
                %28 = arith.cmpi slt, %arg5, %25 : index
                %29 = arith.andi %27, %28 : i1
                %c128_i32_24 = arith.constant 128 : i32
                %30 = arith.index_cast %c128_i32_24 : i32 to index
                %c0_25 = arith.constant 0 : index
                %31 = arith.cmpi sge, %arg6, %c0_25 : index
                %32 = arith.andi %29, %31 : i1
                %33 = arith.cmpi slt, %arg6, %30 : index
                %34 = arith.andi %32, %33 : i1
                %35 = scf.if %34 -> (bf16) {
                  %36 = memref.load %alloca[%arg5, %arg6] : memref<32x128xf32>
                  %37 = arith.truncf %36 : f32 to bf16
                  scf.yield %37 : bf16
                } else {
                  %cst_26 = arith.constant 0.000000e+00 : bf16
                  scf.yield %cst_26 : bf16
                }
                memref.store %35, %arg1[%15, %arg6] : memref<?x17xbf16>
              }
            }
          }
        }
      }
    }
    return
  }
}
