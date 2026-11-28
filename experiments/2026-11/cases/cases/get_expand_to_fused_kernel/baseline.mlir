module {
  func.func @tilelang_entry(%arg0: memref<?x64xf32>, %arg1: memref<?x1xf32>, %arg2: memref<?x64xf32>, %arg3: memref<?x1xf32, strided<[?, 1]>>, %arg4: memref<?x1xi32>, %arg5: memref<?xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_0 = memref.alloca() : memref<64xf32>
    %alloca_1 = memref.alloca() : memref<1xi32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x64xf32>
    %c0_2 = arith.constant 0 : index
    %dim_3 = memref.dim %arg2, %c0_2 : memref<?x64xf32>
    %c0_4 = arith.constant 0 : index
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.index_cast %dim_3 : index to i32
    %2 = arith.cmpi sgt, %0, %1 : i32
    %3 = arith.select %2, %0, %1 : i32
    %4 = arith.index_cast %3 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg6 = %c0_4 to %4 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_5 = arith.constant 0 : i32
      %c0_6 = arith.constant 0 : index
      %c64_i32 = arith.constant 64 : i32
      %5 = arith.index_cast %c64_i32 : i32 to index
      %c1_7 = arith.constant 1 : index
      scf.for %arg7 = %c0_6 to %5 step %c1_7 {
        %c0_8 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %6 = arith.index_cast %c1_i32 : i32 to index
        %c1_9 = arith.constant 1 : index
        scf.for %arg8 = %c0_8 to %6 step %c1_9 {
          %c0_10 = arith.constant 0 : index
          %c1_i32_11 = arith.constant 1 : i32
          %7 = arith.index_cast %c1_i32_11 : i32 to index
          %c1_12 = arith.constant 1 : index
          scf.for %arg9 = %c0_10 to %7 step %c1_12 {
            %cst = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<64xf32>)
            %cst_13 = arith.constant 0.000000e+00 : f32
            linalg.fill ins(%cst_13 : f32) outs(%alloca : memref<1xf32>)
            %8 = arith.index_cast %arg6 : index to i32
            %9 = arith.index_cast %dim_3 : index to i32
            %10 = arith.cmpi slt, %8, %9 : i32
            scf.if %10 {
              %22 = memref.load %arg5[%arg6] : memref<?xi32>
              %c0_i32_24 = arith.constant 0 : i32
              %23 = arith.cmpi slt, %22, %c0_i32_24 : i32
              scf.if %23 {
                %c0_i32_25 = arith.constant 0 : i32
                %24 = arith.index_cast %c0_i32_25 : i32 to index
                %c64_i32_26 = arith.constant 64 : i32
                %25 = arith.index_cast %c64_i32_26 : i32 to index
                %c1_27 = arith.constant 1 : index
                %26 = arith.addi %24, %25 : index
                scf.parallel (%arg10) = (%24) to (%26) step (%c1_27) {
                  %cst_28 = arith.constant 0.000000e+00 : f32
                  memref.store %cst_28, %arg2[%arg6, %arg10] : memref<?x64xf32>
                  scf.reduce 
                }
              }
            }
            %c0_i32_14 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_14 : i32 to index
            %c0_i32_15 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_15 : i32 to index
            %true = arith.constant true
            %c1_i32_16 = arith.constant 1 : i32
            %13 = arith.index_cast %c1_i32_16 : i32 to index
            %c0_17 = arith.constant 0 : index
            %14 = arith.cmpi sge, %12, %c0_17 : index
            %15 = arith.andi %true, %14 : i1
            %16 = arith.cmpi slt, %12, %13 : index
            %17 = arith.andi %15, %16 : i1
            scf.if %17 {
              %true_24 = arith.constant true
              %c0_25 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg6, %c0_25 : index
              %23 = arith.andi %true_24, %22 : i1
              %24 = arith.cmpi slt, %arg6, %dim : index
              %25 = arith.andi %23, %24 : i1
              %c1_i32_26 = arith.constant 1 : i32
              %26 = arith.index_cast %c1_i32_26 : i32 to index
              %c0_27 = arith.constant 0 : index
              %27 = arith.cmpi sge, %11, %c0_27 : index
              %28 = arith.andi %25, %27 : i1
              %29 = arith.cmpi slt, %11, %26 : index
              %30 = arith.andi %28, %29 : i1
              %31 = scf.if %30 -> (i32) {
                %32 = memref.load %arg4[%arg6, %11] : memref<?x1xi32>
                scf.yield %32 : i32
              } else {
                %c0_i32_28 = arith.constant 0 : i32
                scf.yield %c0_i32_28 : i32
              }
              memref.store %31, %alloca_1[%12] : memref<1xi32>
            }
            %c0_18 = arith.constant 0 : index
            %c64_i32_19 = arith.constant 64 : i32
            %18 = arith.index_cast %c64_i32_19 : i32 to index
            %c1_20 = arith.constant 1 : index
            scf.for %arg10 = %c0_18 to %18 step %c1_20 {
              %true_24 = arith.constant true
              %c64_i32_25 = arith.constant 64 : i32
              %22 = arith.index_cast %c64_i32_25 : i32 to index
              %c0_26 = arith.constant 0 : index
              %23 = arith.cmpi sge, %arg10, %c0_26 : index
              %24 = arith.andi %true_24, %23 : i1
              %25 = arith.cmpi slt, %arg10, %22 : index
              %26 = arith.andi %24, %25 : i1
              scf.if %26 {
                %true_27 = arith.constant true
                %c0_28 = arith.constant 0 : index
                %27 = arith.cmpi sge, %arg6, %c0_28 : index
                %28 = arith.andi %true_27, %27 : i1
                %29 = arith.cmpi slt, %arg6, %dim : index
                %30 = arith.andi %28, %29 : i1
                %c64_i32_29 = arith.constant 64 : i32
                %31 = arith.index_cast %c64_i32_29 : i32 to index
                %c0_30 = arith.constant 0 : index
                %32 = arith.cmpi sge, %arg10, %c0_30 : index
                %33 = arith.andi %30, %32 : i1
                %34 = arith.cmpi slt, %arg10, %31 : index
                %35 = arith.andi %33, %34 : i1
                %36 = scf.if %35 -> (f32) {
                  %37 = memref.load %arg0[%arg6, %arg10] : memref<?x64xf32>
                  scf.yield %37 : f32
                } else {
                  %cst_31 = arith.constant 0.000000e+00 : f32
                  scf.yield %cst_31 : f32
                }
                memref.store %36, %alloca_0[%arg10] : memref<64xf32>
              }
            }
            %c0_i32_21 = arith.constant 0 : i32
            %19 = arith.index_cast %c0_i32_21 : i32 to index
            %c1_i32_22 = arith.constant 1 : i32
            %20 = arith.index_cast %c1_i32_22 : i32 to index
            %c1_23 = arith.constant 1 : index
            %21 = arith.addi %19, %20 : index
            scf.for %arg10 = %19 to %21 step %c1_23 {
              %c0_i32_24 = arith.constant 0 : i32
              %c0_i32_25 = arith.constant 0 : i32
              %22 = arith.index_cast %c0_i32_25 : i32 to index
              %23 = memref.load %alloca_1[%22] : memref<1xi32>
              %24 = arith.cmpi sle, %c0_i32_24, %23 : i32
              scf.if %24 {
                %c0_i32_26 = arith.constant 0 : i32
                %25 = arith.index_cast %c0_i32_26 : i32 to index
                %c64_i32_27 = arith.constant 64 : i32
                %26 = arith.index_cast %c64_i32_27 : i32 to index
                %c1_28 = arith.constant 1 : index
                %27 = arith.addi %25, %26 : index
                scf.parallel (%arg11) = (%25) to (%27) step (%c1_28) {
                  %c0_i32_29 = arith.constant 0 : i32
                  %28 = arith.index_cast %c0_i32_29 : i32 to index
                  %29 = memref.load %alloca_1[%28] : memref<1xi32>
                  %30 = arith.index_cast %29 : i32 to index
                  %31 = memref.load %alloca_0[%arg11] : memref<64xf32>
                  memref.store %31, %arg2[%30, %arg11] : memref<?x64xf32>
                  scf.reduce 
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
