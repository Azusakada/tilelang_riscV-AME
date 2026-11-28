module {
  func.func @tilelang_entry(%arg0: memref<2048xf32>, %arg1: memref<2048xf32>, %arg2: memref<2048xf32>, %arg3: memref<2048xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %alloca_1 = memref.alloca() : memref<512xf32>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg4 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_2 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg5 = %c0_2 to %1 step %c1_3 {
        %c0_4 = arith.constant 0 : index
        %c1_i32_5 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_5 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg6 = %c0_4 to %2 step %c1_6 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<512xf32>)
          %cst_7 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_7 : f32) outs(%alloca_0 : memref<512xf32>)
          %cst_8 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_8 : f32) outs(%alloca : memref<512xf32>)
          %c0_9 = arith.constant 0 : index
          %c512_i32 = arith.constant 512 : i32
          %3 = arith.index_cast %c512_i32 : i32 to index
          %c1_10 = arith.constant 1 : index
          scf.for %arg7 = %c0_9 to %3 step %c1_10 {
            %10 = arith.index_cast %arg4 : index to i32
            %c512_i32_22 = arith.constant 512 : i32
            %11 = arith.muli %10, %c512_i32_22 : i32
            %12 = arith.index_cast %11 : i32 to index
            %13 = arith.addi %arg7, %12 : index
            %true = arith.constant true
            %c512_i32_23 = arith.constant 512 : i32
            %14 = arith.index_cast %c512_i32_23 : i32 to index
            %c0_24 = arith.constant 0 : index
            %15 = arith.cmpi sge, %arg7, %c0_24 : index
            %16 = arith.andi %true, %15 : i1
            %17 = arith.cmpi slt, %arg7, %14 : index
            %18 = arith.andi %16, %17 : i1
            scf.if %18 {
              %true_25 = arith.constant true
              %c2048_i32 = arith.constant 2048 : i32
              %19 = arith.index_cast %c2048_i32 : i32 to index
              %c0_26 = arith.constant 0 : index
              %20 = arith.cmpi sge, %13, %c0_26 : index
              %21 = arith.andi %true_25, %20 : i1
              %22 = arith.cmpi slt, %13, %19 : index
              %23 = arith.andi %21, %22 : i1
              %24 = scf.if %23 -> (f32) {
                %25 = memref.load %arg0[%13] : memref<2048xf32>
                scf.yield %25 : f32
              } else {
                %cst_27 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_27 : f32
              }
              memref.store %24, %alloca_1[%arg7] : memref<512xf32>
            }
          }
          %c0_11 = arith.constant 0 : index
          %c512_i32_12 = arith.constant 512 : i32
          %4 = arith.index_cast %c512_i32_12 : i32 to index
          %c1_13 = arith.constant 1 : index
          scf.for %arg7 = %c0_11 to %4 step %c1_13 {
            %10 = arith.index_cast %arg4 : index to i32
            %c512_i32_22 = arith.constant 512 : i32
            %11 = arith.muli %10, %c512_i32_22 : i32
            %12 = arith.index_cast %11 : i32 to index
            %13 = arith.addi %arg7, %12 : index
            %true = arith.constant true
            %c512_i32_23 = arith.constant 512 : i32
            %14 = arith.index_cast %c512_i32_23 : i32 to index
            %c0_24 = arith.constant 0 : index
            %15 = arith.cmpi sge, %arg7, %c0_24 : index
            %16 = arith.andi %true, %15 : i1
            %17 = arith.cmpi slt, %arg7, %14 : index
            %18 = arith.andi %16, %17 : i1
            scf.if %18 {
              %true_25 = arith.constant true
              %c2048_i32 = arith.constant 2048 : i32
              %19 = arith.index_cast %c2048_i32 : i32 to index
              %c0_26 = arith.constant 0 : index
              %20 = arith.cmpi sge, %13, %c0_26 : index
              %21 = arith.andi %true_25, %20 : i1
              %22 = arith.cmpi slt, %13, %19 : index
              %23 = arith.andi %21, %22 : i1
              %24 = scf.if %23 -> (f32) {
                %25 = memref.load %arg1[%13] : memref<2048xf32>
                scf.yield %25 : f32
              } else {
                %cst_27 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_27 : f32
              }
              memref.store %24, %alloca_0[%arg7] : memref<512xf32>
            }
          }
          %c0_14 = arith.constant 0 : index
          %c512_i32_15 = arith.constant 512 : i32
          %5 = arith.index_cast %c512_i32_15 : i32 to index
          %c1_16 = arith.constant 1 : index
          scf.for %arg7 = %c0_14 to %5 step %c1_16 {
            %10 = arith.index_cast %arg4 : index to i32
            %c512_i32_22 = arith.constant 512 : i32
            %11 = arith.muli %10, %c512_i32_22 : i32
            %12 = arith.index_cast %11 : i32 to index
            %13 = arith.addi %arg7, %12 : index
            %true = arith.constant true
            %c512_i32_23 = arith.constant 512 : i32
            %14 = arith.index_cast %c512_i32_23 : i32 to index
            %c0_24 = arith.constant 0 : index
            %15 = arith.cmpi sge, %arg7, %c0_24 : index
            %16 = arith.andi %true, %15 : i1
            %17 = arith.cmpi slt, %arg7, %14 : index
            %18 = arith.andi %16, %17 : i1
            scf.if %18 {
              %true_25 = arith.constant true
              %c2048_i32 = arith.constant 2048 : i32
              %19 = arith.index_cast %c2048_i32 : i32 to index
              %c0_26 = arith.constant 0 : index
              %20 = arith.cmpi sge, %13, %c0_26 : index
              %21 = arith.andi %true_25, %20 : i1
              %22 = arith.cmpi slt, %13, %19 : index
              %23 = arith.andi %21, %22 : i1
              %24 = scf.if %23 -> (f32) {
                %25 = memref.load %arg2[%13] : memref<2048xf32>
                scf.yield %25 : f32
              } else {
                %cst_27 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_27 : f32
              }
              memref.store %24, %alloca[%arg7] : memref<512xf32>
            }
          }
          %c0_i32_17 = arith.constant 0 : i32
          %6 = arith.index_cast %c0_i32_17 : i32 to index
          %c128_i32 = arith.constant 128 : i32
          %7 = arith.index_cast %c128_i32 : i32 to index
          %c1_18 = arith.constant 1 : index
          %8 = arith.addi %6, %7 : index
          scf.parallel (%arg7) = (%6) to (%8) step (%c1_18) {
            %c0_i32_22 = arith.constant 0 : i32
            %10 = arith.index_cast %c0_i32_22 : i32 to index
            %c4_i32_23 = arith.constant 4 : i32
            %11 = arith.index_cast %c4_i32_23 : i32 to index
            %c1_24 = arith.constant 1 : index
            %12 = arith.addi %10, %11 : index
            scf.parallel (%arg8) = (%10) to (%12) step (%c1_24) {
              %13 = arith.index_cast %arg7 : index to i32
              %c4_i32_25 = arith.constant 4 : i32
              %14 = arith.muli %13, %c4_i32_25 : i32
              %15 = arith.index_cast %arg8 : index to i32
              %16 = arith.addi %14, %15 : i32
              %17 = arith.index_cast %16 : i32 to index
              %18 = memref.load %alloca_1[%17] : memref<512xf32>
              %19 = arith.index_cast %arg7 : index to i32
              %c4_i32_26 = arith.constant 4 : i32
              %20 = arith.muli %19, %c4_i32_26 : i32
              %21 = arith.index_cast %arg8 : index to i32
              %22 = arith.addi %20, %21 : i32
              %23 = arith.index_cast %22 : i32 to index
              %24 = memref.load %alloca_0[%23] : memref<512xf32>
              %25 = arith.index_cast %arg7 : index to i32
              %c4_i32_27 = arith.constant 4 : i32
              %26 = arith.muli %25, %c4_i32_27 : i32
              %27 = arith.index_cast %arg8 : index to i32
              %28 = arith.addi %26, %27 : i32
              %29 = arith.index_cast %28 : i32 to index
              %30 = memref.load %alloca[%29] : memref<512xf32>
              %31 = arith.index_cast %arg7 : index to i32
              %c4_i32_28 = arith.constant 4 : i32
              %32 = arith.muli %31, %c4_i32_28 : i32
              %33 = arith.index_cast %arg8 : index to i32
              %34 = arith.addi %32, %33 : i32
              %35 = arith.index_cast %34 : i32 to index
              %36 = arith.cmpf uno, %18, %18 : f32
              %37 = arith.cmpf uno, %24, %24 : f32
              %38 = arith.ori %36, %37 : i1
              %39 = scf.if %38 -> (f32) {
                %cst_29 = arith.constant 0x7FC00000 : f32
                scf.yield %cst_29 : f32
              } else {
                %44 = arith.cmpf ogt, %18, %24 : f32
                %45 = arith.select %44, %18, %24 : f32
                scf.yield %45 : f32
              }
              %40 = arith.cmpf uno, %39, %39 : f32
              %41 = arith.cmpf uno, %30, %30 : f32
              %42 = arith.ori %40, %41 : i1
              %43 = scf.if %42 -> (f32) {
                %cst_29 = arith.constant 0x7FC00000 : f32
                scf.yield %cst_29 : f32
              } else {
                %44 = arith.cmpf olt, %39, %30 : f32
                %45 = arith.select %44, %39, %30 : f32
                scf.yield %45 : f32
              }
              memref.store %43, %alloca_1[%35] : memref<512xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_19 = arith.constant 0 : index
          %c512_i32_20 = arith.constant 512 : i32
          %9 = arith.index_cast %c512_i32_20 : i32 to index
          %c1_21 = arith.constant 1 : index
          scf.for %arg7 = %c0_19 to %9 step %c1_21 {
            %10 = arith.index_cast %arg4 : index to i32
            %c512_i32_22 = arith.constant 512 : i32
            %11 = arith.muli %10, %c512_i32_22 : i32
            %12 = arith.index_cast %11 : i32 to index
            %13 = arith.addi %arg7, %12 : index
            %true = arith.constant true
            %c2048_i32 = arith.constant 2048 : i32
            %14 = arith.index_cast %c2048_i32 : i32 to index
            %c0_23 = arith.constant 0 : index
            %15 = arith.cmpi sge, %13, %c0_23 : index
            %16 = arith.andi %true, %15 : i1
            %17 = arith.cmpi slt, %13, %14 : index
            %18 = arith.andi %16, %17 : i1
            scf.if %18 {
              %true_24 = arith.constant true
              %c512_i32_25 = arith.constant 512 : i32
              %19 = arith.index_cast %c512_i32_25 : i32 to index
              %c0_26 = arith.constant 0 : index
              %20 = arith.cmpi sge, %arg7, %c0_26 : index
              %21 = arith.andi %true_24, %20 : i1
              %22 = arith.cmpi slt, %arg7, %19 : index
              %23 = arith.andi %21, %22 : i1
              %24 = scf.if %23 -> (f32) {
                %25 = memref.load %alloca_1[%arg7] : memref<512xf32>
                scf.yield %25 : f32
              } else {
                %cst_27 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_27 : f32
              }
              memref.store %24, %arg3[%13] : memref<2048xf32>
            }
          }
        }
      }
    }
    return
  }
}
