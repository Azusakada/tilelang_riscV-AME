module {
  func.func @tilelang_entry(%arg0: memref<?x256xf32>, %arg1: memref<?x2xf32>, %arg2: memref<?x2xi32>, %arg3: memref<?x256xf32>, %arg4: memref<1xf32>, %arg5: memref<?xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xf32>
    %alloca_0 = memref.alloca() : memref<128xf32>
    %alloca_1 = memref.alloca() : memref<2xi32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<256xf32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x256xf32>
    %c0_4 = arith.constant 0 : index
    %dim_5 = memref.dim %arg1, %c0_4 : memref<?x2xf32>
    %c0_6 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %arg6 = %c0_6 to %dim_5 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_7 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %0 = arith.index_cast %c1_i32 : i32 to index
      %c1_8 = arith.constant 1 : index
      scf.for %arg7 = %c0_7 to %0 step %c1_8 {
        %c0_9 = arith.constant 0 : index
        %c1_i32_10 = arith.constant 1 : i32
        %1 = arith.index_cast %c1_i32_10 : i32 to index
        %c1_11 = arith.constant 1 : index
        scf.for %arg8 = %c0_9 to %1 step %c1_11 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca_3 : memref<256xf32>)
          %cst_12 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_12 : f32) outs(%alloca_2 : memref<2xf32>)
          %c0_i32_13 = arith.constant 0 : i32
          linalg.fill ins(%c0_i32_13 : i32) outs(%alloca_1 : memref<2xi32>)
          %c0_14 = arith.constant 0 : index
          %c128_i32 = arith.constant 128 : i32
          %2 = arith.index_cast %c128_i32 : i32 to index
          %c1_15 = arith.constant 1 : index
          scf.for %arg9 = %c0_14 to %2 step %c1_15 {
            %cst_34 = arith.constant 0.000000e+00 : f32
            memref.store %cst_34, %alloca_0[%arg9] : memref<128xf32>
          }
          %3 = arith.index_cast %c0_i32 : i32 to index
          %subview = memref.subview %alloca_0[%3] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
          %c0_16 = arith.constant 0 : index
          %c128_i32_17 = arith.constant 128 : i32
          %4 = arith.index_cast %c128_i32_17 : i32 to index
          %c1_18 = arith.constant 1 : index
          scf.for %arg9 = %c0_16 to %4 step %c1_18 {
            %cst_34 = arith.constant 0.000000e+00 : f32
            memref.store %cst_34, %alloca[%arg9] : memref<128xf32>
          }
          %5 = arith.index_cast %c0_i32 : i32 to index
          %subview_19 = memref.subview %alloca[%5] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1], offset: ?>>
          %c0_i32_20 = arith.constant 0 : i32
          %c0_21 = arith.constant 0 : index
          %c256_i32 = arith.constant 256 : i32
          %6 = arith.index_cast %c256_i32 : i32 to index
          %c1_22 = arith.constant 1 : index
          scf.for %arg9 = %c0_21 to %6 step %c1_22 {
            %15 = arith.sitofp %c0_i32_20 : i32 to f32
            memref.store %15, %alloca_3[%arg9] : memref<256xf32>
          }
          %c0_23 = arith.constant 0 : index
          %c2_i32 = arith.constant 2 : i32
          %7 = arith.index_cast %c2_i32 : i32 to index
          %c1_24 = arith.constant 1 : index
          scf.for %arg9 = %c0_23 to %7 step %c1_24 {
            %true = arith.constant true
            %c2_i32_34 = arith.constant 2 : i32
            %15 = arith.index_cast %c2_i32_34 : i32 to index
            %c0_35 = arith.constant 0 : index
            %16 = arith.cmpi sge, %arg9, %c0_35 : index
            %17 = arith.andi %true, %16 : i1
            %18 = arith.cmpi slt, %arg9, %15 : index
            %19 = arith.andi %17, %18 : i1
            scf.if %19 {
              %true_36 = arith.constant true
              %c0_37 = arith.constant 0 : index
              %20 = arith.cmpi sge, %arg6, %c0_37 : index
              %21 = arith.andi %true_36, %20 : i1
              %22 = arith.cmpi slt, %arg6, %dim_5 : index
              %23 = arith.andi %21, %22 : i1
              %c2_i32_38 = arith.constant 2 : i32
              %24 = arith.index_cast %c2_i32_38 : i32 to index
              %c0_39 = arith.constant 0 : index
              %25 = arith.cmpi sge, %arg9, %c0_39 : index
              %26 = arith.andi %23, %25 : i1
              %27 = arith.cmpi slt, %arg9, %24 : index
              %28 = arith.andi %26, %27 : i1
              %29 = scf.if %28 -> (f32) {
                %30 = memref.load %arg1[%arg6, %arg9] : memref<?x2xf32>
                scf.yield %30 : f32
              } else {
                %cst_40 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_40 : f32
              }
              memref.store %29, %alloca_2[%arg9] : memref<2xf32>
            }
          }
          %c0_25 = arith.constant 0 : index
          %c2_i32_26 = arith.constant 2 : i32
          %8 = arith.index_cast %c2_i32_26 : i32 to index
          %c1_27 = arith.constant 1 : index
          scf.for %arg9 = %c0_25 to %8 step %c1_27 {
            %true = arith.constant true
            %c2_i32_34 = arith.constant 2 : i32
            %15 = arith.index_cast %c2_i32_34 : i32 to index
            %c0_35 = arith.constant 0 : index
            %16 = arith.cmpi sge, %arg9, %c0_35 : index
            %17 = arith.andi %true, %16 : i1
            %18 = arith.cmpi slt, %arg9, %15 : index
            %19 = arith.andi %17, %18 : i1
            scf.if %19 {
              %true_36 = arith.constant true
              %c0_37 = arith.constant 0 : index
              %20 = arith.cmpi sge, %arg6, %c0_37 : index
              %21 = arith.andi %true_36, %20 : i1
              %22 = arith.cmpi slt, %arg6, %dim_5 : index
              %23 = arith.andi %21, %22 : i1
              %c2_i32_38 = arith.constant 2 : i32
              %24 = arith.index_cast %c2_i32_38 : i32 to index
              %c0_39 = arith.constant 0 : index
              %25 = arith.cmpi sge, %arg9, %c0_39 : index
              %26 = arith.andi %23, %25 : i1
              %27 = arith.cmpi slt, %arg9, %24 : index
              %28 = arith.andi %26, %27 : i1
              %29 = scf.if %28 -> (i32) {
                %30 = memref.load %arg2[%arg6, %arg9] : memref<?x2xi32>
                scf.yield %30 : i32
              } else {
                %c0_i32_40 = arith.constant 0 : i32
                scf.yield %c0_i32_40 : i32
              }
              memref.store %29, %alloca_1[%arg9] : memref<2xi32>
            }
          }
          %c0_i32_28 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_28 : i32 to index
          %c2_i32_29 = arith.constant 2 : i32
          %10 = arith.index_cast %c2_i32_29 : i32 to index
          %c1_30 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.for %arg9 = %9 to %11 step %c1_30 {
            %15 = memref.load %alloca_1[%arg9] : memref<2xi32>
            %c0_i32_34 = arith.constant 0 : i32
            %16 = arith.cmpi sle, %c0_i32_34, %15 : i32
            scf.if %16 {
              %c0_i32_35 = arith.constant 0 : i32
              %17 = arith.index_cast %c0_i32_35 : i32 to index
              %cst_36 = arith.constant 1.000000e+00 : f32
              memref.store %cst_36, %subview_19[%17] : memref<1xf32, strided<[1], offset: ?>>
              %c0_i32_37 = arith.constant 0 : i32
              %18 = arith.index_cast %c0_i32_37 : i32 to index
              %c1_i32_38 = arith.constant 1 : i32
              %19 = arith.index_cast %c1_i32_38 : i32 to index
              %c1_39 = arith.constant 1 : index
              %20 = arith.addi %18, %19 : index
              scf.parallel (%arg10) = (%18) to (%20) step (%c1_39) {
                %c0_i32_43 = arith.constant 0 : i32
                %24 = arith.index_cast %c0_i32_43 : i32 to index
                %25 = memref.load %alloca_2[%arg9] : memref<2xf32>
                memref.store %25, %subview_19[%24] : memref<1xf32, strided<[1], offset: ?>>
                scf.reduce 
              }
              %c0_i32_40 = arith.constant 0 : i32
              %21 = arith.index_cast %c0_i32_40 : i32 to index
              %c256_i32_41 = arith.constant 256 : i32
              %22 = arith.index_cast %c256_i32_41 : i32 to index
              %c1_42 = arith.constant 1 : index
              %23 = arith.addi %21, %22 : index
              scf.parallel (%arg10) = (%21) to (%23) step (%c1_42) {
                %24 = memref.load %alloca_3[%arg10] : memref<256xf32>
                %25 = arith.index_cast %15 : i32 to index
                %26 = memref.load %arg0[%25, %arg10] : memref<?x256xf32>
                %c0_i32_43 = arith.constant 0 : i32
                %27 = arith.index_cast %c0_i32_43 : i32 to index
                %28 = memref.load %subview_19[%27] : memref<1xf32, strided<[1], offset: ?>>
                %29 = arith.mulf %26, %28 : f32
                %30 = arith.addf %24, %29 : f32
                memref.store %30, %alloca_3[%arg10] : memref<256xf32>
                scf.reduce 
              }
            }
          }
          %c0_i32_31 = arith.constant 0 : i32
          %12 = arith.index_cast %c0_i32_31 : i32 to index
          %c256_i32_32 = arith.constant 256 : i32
          %13 = arith.index_cast %c256_i32_32 : i32 to index
          %c1_33 = arith.constant 1 : index
          %14 = arith.addi %12, %13 : index
          scf.parallel (%arg9) = (%12) to (%14) step (%c1_33) {
            %15 = memref.load %alloca_3[%arg9] : memref<256xf32>
            memref.store %15, %arg3[%arg6, %arg9] : memref<?x256xf32>
            scf.reduce 
          }
        }
      }
    }
    return
  }
}
