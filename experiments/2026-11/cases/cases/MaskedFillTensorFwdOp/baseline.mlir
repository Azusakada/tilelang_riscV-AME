module {
  func.func @tilelang_entry(%arg0: memref<2048xf32>, %arg1: memref<2048xi8>, %arg2: memref<1xf32>, %arg3: memref<2048xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xi8>
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg4 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_1 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_2 = arith.constant 1 : index
      scf.for %arg5 = %c0_1 to %1 step %c1_2 {
        %c0_3 = arith.constant 0 : index
        %c1_i32_4 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_4 : i32 to index
        %c1_5 = arith.constant 1 : index
        scf.for %arg6 = %c0_3 to %2 step %c1_5 {
          %c0_i8 = arith.constant 0 : i8
          linalg.fill ins(%c0_i8 : i8) outs(%alloca_0 : memref<512xi8>)
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca : memref<512xf32>)
          %c0_6 = arith.constant 0 : index
          %c512_i32 = arith.constant 512 : i32
          %3 = arith.index_cast %c512_i32 : i32 to index
          %c1_7 = arith.constant 1 : index
          scf.for %arg7 = %c0_6 to %3 step %c1_7 {
            %11 = arith.index_cast %arg4 : index to i32
            %c512_i32_17 = arith.constant 512 : i32
            %12 = arith.muli %11, %c512_i32_17 : i32
            %13 = arith.index_cast %12 : i32 to index
            %14 = arith.addi %arg7, %13 : index
            %true = arith.constant true
            %c512_i32_18 = arith.constant 512 : i32
            %15 = arith.index_cast %c512_i32_18 : i32 to index
            %c0_19 = arith.constant 0 : index
            %16 = arith.cmpi sge, %arg7, %c0_19 : index
            %17 = arith.andi %true, %16 : i1
            %18 = arith.cmpi slt, %arg7, %15 : index
            %19 = arith.andi %17, %18 : i1
            scf.if %19 {
              %true_20 = arith.constant true
              %c2048_i32 = arith.constant 2048 : i32
              %20 = arith.index_cast %c2048_i32 : i32 to index
              %c0_21 = arith.constant 0 : index
              %21 = arith.cmpi sge, %14, %c0_21 : index
              %22 = arith.andi %true_20, %21 : i1
              %23 = arith.cmpi slt, %14, %20 : index
              %24 = arith.andi %22, %23 : i1
              %25 = scf.if %24 -> (i8) {
                %26 = memref.load %arg1[%14] : memref<2048xi8>
                scf.yield %26 : i8
              } else {
                %c0_i8_22 = arith.constant 0 : i8
                scf.yield %c0_i8_22 : i8
              }
              memref.store %25, %alloca_0[%arg7] : memref<512xi8>
            }
          }
          %c0_8 = arith.constant 0 : index
          %c512_i32_9 = arith.constant 512 : i32
          %4 = arith.index_cast %c512_i32_9 : i32 to index
          %c1_10 = arith.constant 1 : index
          scf.for %arg7 = %c0_8 to %4 step %c1_10 {
            %11 = arith.index_cast %arg4 : index to i32
            %c512_i32_17 = arith.constant 512 : i32
            %12 = arith.muli %11, %c512_i32_17 : i32
            %13 = arith.index_cast %12 : i32 to index
            %14 = arith.addi %arg7, %13 : index
            %true = arith.constant true
            %c512_i32_18 = arith.constant 512 : i32
            %15 = arith.index_cast %c512_i32_18 : i32 to index
            %c0_19 = arith.constant 0 : index
            %16 = arith.cmpi sge, %arg7, %c0_19 : index
            %17 = arith.andi %true, %16 : i1
            %18 = arith.cmpi slt, %arg7, %15 : index
            %19 = arith.andi %17, %18 : i1
            scf.if %19 {
              %true_20 = arith.constant true
              %c2048_i32 = arith.constant 2048 : i32
              %20 = arith.index_cast %c2048_i32 : i32 to index
              %c0_21 = arith.constant 0 : index
              %21 = arith.cmpi sge, %14, %c0_21 : index
              %22 = arith.andi %true_20, %21 : i1
              %23 = arith.cmpi slt, %14, %20 : index
              %24 = arith.andi %22, %23 : i1
              %25 = scf.if %24 -> (f32) {
                %26 = memref.load %arg0[%14] : memref<2048xf32>
                scf.yield %26 : f32
              } else {
                %cst_22 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_22 : f32
              }
              memref.store %25, %alloca[%arg7] : memref<512xf32>
            }
          }
          %c0_i32_11 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_11 : i32 to index
          %6 = memref.load %arg2[%5] : memref<1xf32>
          %c0_i32_12 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_12 : i32 to index
          %c128_i32 = arith.constant 128 : i32
          %8 = arith.index_cast %c128_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.parallel (%arg7) = (%7) to (%9) step (%c1_13) {
            %c0_i32_17 = arith.constant 0 : i32
            %11 = arith.index_cast %c0_i32_17 : i32 to index
            %c4_i32_18 = arith.constant 4 : i32
            %12 = arith.index_cast %c4_i32_18 : i32 to index
            %c1_19 = arith.constant 1 : index
            %13 = arith.addi %11, %12 : index
            scf.parallel (%arg8) = (%11) to (%13) step (%c1_19) {
              %14 = arith.index_cast %arg7 : index to i32
              %c4_i32_20 = arith.constant 4 : i32
              %15 = arith.muli %14, %c4_i32_20 : i32
              %16 = arith.index_cast %arg8 : index to i32
              %17 = arith.addi %15, %16 : i32
              %18 = arith.index_cast %17 : i32 to index
              %19 = arith.index_cast %arg7 : index to i32
              %c4_i32_21 = arith.constant 4 : i32
              %20 = arith.muli %19, %c4_i32_21 : i32
              %21 = arith.index_cast %arg8 : index to i32
              %22 = arith.addi %20, %21 : i32
              %23 = arith.index_cast %22 : i32 to index
              %24 = memref.load %alloca_0[%23] : memref<512xi8>
              %c0_i8_22 = arith.constant 0 : i8
              %25 = arith.cmpi ne, %24, %c0_i8_22 : i8
              %26 = scf.if %25 -> (f32) {
                scf.yield %6 : f32
              } else {
                %27 = arith.index_cast %arg7 : index to i32
                %c4_i32_23 = arith.constant 4 : i32
                %28 = arith.muli %27, %c4_i32_23 : i32
                %29 = arith.index_cast %arg8 : index to i32
                %30 = arith.addi %28, %29 : i32
                %31 = arith.index_cast %30 : i32 to index
                %32 = memref.load %alloca[%31] : memref<512xf32>
                scf.yield %32 : f32
              }
              memref.store %26, %alloca[%18] : memref<512xf32>
              scf.reduce 
            }
            scf.reduce 
          }
          %c0_14 = arith.constant 0 : index
          %c512_i32_15 = arith.constant 512 : i32
          %10 = arith.index_cast %c512_i32_15 : i32 to index
          %c1_16 = arith.constant 1 : index
          scf.for %arg7 = %c0_14 to %10 step %c1_16 {
            %11 = arith.index_cast %arg4 : index to i32
            %c512_i32_17 = arith.constant 512 : i32
            %12 = arith.muli %11, %c512_i32_17 : i32
            %13 = arith.index_cast %12 : i32 to index
            %14 = arith.addi %arg7, %13 : index
            %true = arith.constant true
            %c2048_i32 = arith.constant 2048 : i32
            %15 = arith.index_cast %c2048_i32 : i32 to index
            %c0_18 = arith.constant 0 : index
            %16 = arith.cmpi sge, %14, %c0_18 : index
            %17 = arith.andi %true, %16 : i1
            %18 = arith.cmpi slt, %14, %15 : index
            %19 = arith.andi %17, %18 : i1
            scf.if %19 {
              %true_19 = arith.constant true
              %c512_i32_20 = arith.constant 512 : i32
              %20 = arith.index_cast %c512_i32_20 : i32 to index
              %c0_21 = arith.constant 0 : index
              %21 = arith.cmpi sge, %arg7, %c0_21 : index
              %22 = arith.andi %true_19, %21 : i1
              %23 = arith.cmpi slt, %arg7, %20 : index
              %24 = arith.andi %22, %23 : i1
              %25 = scf.if %24 -> (f32) {
                %26 = memref.load %alloca[%arg7] : memref<512xf32>
                scf.yield %26 : f32
              } else {
                %cst_22 = arith.constant 0.000000e+00 : f32
                scf.yield %cst_22 : f32
              }
              memref.store %25, %arg3[%14] : memref<2048xf32>
            }
          }
        }
      }
    }
    return
  }
}
