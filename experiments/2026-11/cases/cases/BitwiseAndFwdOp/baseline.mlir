module {
  func.func @tilelang_entry(%arg0: memref<256xi32>, %arg1: memref<256xi32>, %arg2: memref<256xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xi32>
    %alloca_0 = memref.alloca() : memref<512xi32>
    %alloca_1 = memref.alloca() : memref<512xi32>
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
        %c0_i32_6 = arith.constant 0 : i32
        linalg.fill ins(%c0_i32_6 : i32) outs(%alloca_1 : memref<512xi32>)
        %c0_i32_7 = arith.constant 0 : i32
        linalg.fill ins(%c0_i32_7 : i32) outs(%alloca_0 : memref<512xi32>)
        %c0_i32_8 = arith.constant 0 : i32
        linalg.fill ins(%c0_i32_8 : i32) outs(%alloca : memref<512xi32>)
        %c0_9 = arith.constant 0 : index
        %c512_i32 = arith.constant 512 : i32
        %2 = arith.index_cast %c512_i32 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg5 = %c0_9 to %2 step %c1_10 {
          %true = arith.constant true
          %c512_i32_19 = arith.constant 512 : i32
          %8 = arith.index_cast %c512_i32_19 : i32 to index
          %c0_20 = arith.constant 0 : index
          %9 = arith.cmpi sge, %arg5, %c0_20 : index
          %10 = arith.andi %true, %9 : i1
          %11 = arith.cmpi slt, %arg5, %8 : index
          %12 = arith.andi %10, %11 : i1
          scf.if %12 {
            %true_21 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %13 = arith.index_cast %c256_i32 : i32 to index
            %c0_22 = arith.constant 0 : index
            %14 = arith.cmpi sge, %arg5, %c0_22 : index
            %15 = arith.andi %true_21, %14 : i1
            %16 = arith.cmpi slt, %arg5, %13 : index
            %17 = arith.andi %15, %16 : i1
            %18 = scf.if %17 -> (i32) {
              %19 = memref.load %arg0[%arg5] : memref<256xi32>
              scf.yield %19 : i32
            } else {
              %c0_i32_23 = arith.constant 0 : i32
              scf.yield %c0_i32_23 : i32
            }
            memref.store %18, %alloca_1[%arg5] : memref<512xi32>
          }
        }
        %c0_11 = arith.constant 0 : index
        %c512_i32_12 = arith.constant 512 : i32
        %3 = arith.index_cast %c512_i32_12 : i32 to index
        %c1_13 = arith.constant 1 : index
        scf.for %arg5 = %c0_11 to %3 step %c1_13 {
          %true = arith.constant true
          %c512_i32_19 = arith.constant 512 : i32
          %8 = arith.index_cast %c512_i32_19 : i32 to index
          %c0_20 = arith.constant 0 : index
          %9 = arith.cmpi sge, %arg5, %c0_20 : index
          %10 = arith.andi %true, %9 : i1
          %11 = arith.cmpi slt, %arg5, %8 : index
          %12 = arith.andi %10, %11 : i1
          scf.if %12 {
            %true_21 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %13 = arith.index_cast %c256_i32 : i32 to index
            %c0_22 = arith.constant 0 : index
            %14 = arith.cmpi sge, %arg5, %c0_22 : index
            %15 = arith.andi %true_21, %14 : i1
            %16 = arith.cmpi slt, %arg5, %13 : index
            %17 = arith.andi %15, %16 : i1
            %18 = scf.if %17 -> (i32) {
              %19 = memref.load %arg1[%arg5] : memref<256xi32>
              scf.yield %19 : i32
            } else {
              %c0_i32_23 = arith.constant 0 : i32
              scf.yield %c0_i32_23 : i32
            }
            memref.store %18, %alloca_0[%arg5] : memref<512xi32>
          }
        }
        %c0_i32_14 = arith.constant 0 : i32
        %4 = arith.index_cast %c0_i32_14 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %5 = arith.index_cast %c128_i32 : i32 to index
        %c1_15 = arith.constant 1 : index
        %6 = arith.addi %4, %5 : index
        scf.parallel (%arg5) = (%4) to (%6) step (%c1_15) {
          %c0_i32_19 = arith.constant 0 : i32
          %8 = arith.index_cast %c0_i32_19 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %9 = arith.index_cast %c4_i32 : i32 to index
          %c1_20 = arith.constant 1 : index
          %10 = arith.addi %8, %9 : index
          scf.parallel (%arg6) = (%8) to (%10) step (%c1_20) {
            %11 = arith.index_cast %arg5 : index to i32
            %c4_i32_21 = arith.constant 4 : i32
            %12 = arith.muli %11, %c4_i32_21 : i32
            %13 = arith.index_cast %arg6 : index to i32
            %14 = arith.addi %12, %13 : i32
            %15 = arith.index_cast %14 : i32 to index
            %16 = arith.index_cast %arg5 : index to i32
            %c4_i32_22 = arith.constant 4 : i32
            %17 = arith.muli %16, %c4_i32_22 : i32
            %18 = arith.index_cast %arg6 : index to i32
            %19 = arith.addi %17, %18 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = memref.load %alloca_1[%20] : memref<512xi32>
            %22 = arith.index_cast %arg5 : index to i32
            %c4_i32_23 = arith.constant 4 : i32
            %23 = arith.muli %22, %c4_i32_23 : i32
            %24 = arith.index_cast %arg6 : index to i32
            %25 = arith.addi %23, %24 : i32
            %26 = arith.index_cast %25 : i32 to index
            %27 = memref.load %alloca_0[%26] : memref<512xi32>
            %28 = arith.andi %21, %27 : i32
            memref.store %28, %alloca[%15] : memref<512xi32>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_16 = arith.constant 0 : index
        %c512_i32_17 = arith.constant 512 : i32
        %7 = arith.index_cast %c512_i32_17 : i32 to index
        %c1_18 = arith.constant 1 : index
        scf.for %arg5 = %c0_16 to %7 step %c1_18 {
          %true = arith.constant true
          %c256_i32 = arith.constant 256 : i32
          %8 = arith.index_cast %c256_i32 : i32 to index
          %c0_19 = arith.constant 0 : index
          %9 = arith.cmpi sge, %arg5, %c0_19 : index
          %10 = arith.andi %true, %9 : i1
          %11 = arith.cmpi slt, %arg5, %8 : index
          %12 = arith.andi %10, %11 : i1
          scf.if %12 {
            %true_20 = arith.constant true
            %c512_i32_21 = arith.constant 512 : i32
            %13 = arith.index_cast %c512_i32_21 : i32 to index
            %c0_22 = arith.constant 0 : index
            %14 = arith.cmpi sge, %arg5, %c0_22 : index
            %15 = arith.andi %true_20, %14 : i1
            %16 = arith.cmpi slt, %arg5, %13 : index
            %17 = arith.andi %15, %16 : i1
            %18 = scf.if %17 -> (i32) {
              %19 = memref.load %alloca[%arg5] : memref<512xi32>
              scf.yield %19 : i32
            } else {
              %c0_i32_23 = arith.constant 0 : i32
              scf.yield %c0_i32_23 : i32
            }
            memref.store %18, %arg2[%arg5] : memref<256xi32>
          }
        }
      }
    }
    return
  }
}
