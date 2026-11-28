module {
  func.func @tilelang_entry(%arg0: memref<256xi32>, %arg1: memref<256xi32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xi32>
    %alloca_0 = memref.alloca() : memref<512xi32>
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
        %c0_i32_5 = arith.constant 0 : i32
        linalg.fill ins(%c0_i32_5 : i32) outs(%alloca_0 : memref<512xi32>)
        %c0_i32_6 = arith.constant 0 : i32
        linalg.fill ins(%c0_i32_6 : i32) outs(%alloca : memref<512xi32>)
        %c0_7 = arith.constant 0 : index
        %c512_i32 = arith.constant 512 : i32
        %2 = arith.index_cast %c512_i32 : i32 to index
        %c1_8 = arith.constant 1 : index
        scf.for %arg4 = %c0_7 to %2 step %c1_8 {
          %true = arith.constant true
          %c512_i32_14 = arith.constant 512 : i32
          %7 = arith.index_cast %c512_i32_14 : i32 to index
          %c0_15 = arith.constant 0 : index
          %8 = arith.cmpi sge, %arg4, %c0_15 : index
          %9 = arith.andi %true, %8 : i1
          %10 = arith.cmpi slt, %arg4, %7 : index
          %11 = arith.andi %9, %10 : i1
          scf.if %11 {
            %true_16 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %12 = arith.index_cast %c256_i32 : i32 to index
            %c0_17 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg4, %c0_17 : index
            %14 = arith.andi %true_16, %13 : i1
            %15 = arith.cmpi slt, %arg4, %12 : index
            %16 = arith.andi %14, %15 : i1
            %17 = scf.if %16 -> (i32) {
              %18 = memref.load %arg0[%arg4] : memref<256xi32>
              scf.yield %18 : i32
            } else {
              %c0_i32_18 = arith.constant 0 : i32
              scf.yield %c0_i32_18 : i32
            }
            memref.store %17, %alloca_0[%arg4] : memref<512xi32>
          }
        }
        %c0_i32_9 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_9 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %4 = arith.index_cast %c128_i32 : i32 to index
        %c1_10 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.parallel (%arg4) = (%3) to (%5) step (%c1_10) {
          %c0_i32_14 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_14 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %8 = arith.index_cast %c4_i32 : i32 to index
          %c1_15 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.parallel (%arg5) = (%7) to (%9) step (%c1_15) {
            %10 = arith.index_cast %arg4 : index to i32
            %c4_i32_16 = arith.constant 4 : i32
            %11 = arith.muli %10, %c4_i32_16 : i32
            %12 = arith.index_cast %arg5 : index to i32
            %13 = arith.addi %11, %12 : i32
            %14 = arith.index_cast %13 : i32 to index
            %15 = arith.index_cast %arg4 : index to i32
            %c4_i32_17 = arith.constant 4 : i32
            %16 = arith.muli %15, %c4_i32_17 : i32
            %17 = arith.index_cast %arg5 : index to i32
            %18 = arith.addi %16, %17 : i32
            %19 = arith.index_cast %18 : i32 to index
            %20 = memref.load %alloca_0[%19] : memref<512xi32>
            %c-1_i32 = arith.constant -1 : i32
            %21 = arith.xori %20, %c-1_i32 : i32
            memref.store %21, %alloca[%14] : memref<512xi32>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_11 = arith.constant 0 : index
        %c512_i32_12 = arith.constant 512 : i32
        %6 = arith.index_cast %c512_i32_12 : i32 to index
        %c1_13 = arith.constant 1 : index
        scf.for %arg4 = %c0_11 to %6 step %c1_13 {
          %true = arith.constant true
          %c256_i32 = arith.constant 256 : i32
          %7 = arith.index_cast %c256_i32 : i32 to index
          %c0_14 = arith.constant 0 : index
          %8 = arith.cmpi sge, %arg4, %c0_14 : index
          %9 = arith.andi %true, %8 : i1
          %10 = arith.cmpi slt, %arg4, %7 : index
          %11 = arith.andi %9, %10 : i1
          scf.if %11 {
            %true_15 = arith.constant true
            %c512_i32_16 = arith.constant 512 : i32
            %12 = arith.index_cast %c512_i32_16 : i32 to index
            %c0_17 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg4, %c0_17 : index
            %14 = arith.andi %true_15, %13 : i1
            %15 = arith.cmpi slt, %arg4, %12 : index
            %16 = arith.andi %14, %15 : i1
            %17 = scf.if %16 -> (i32) {
              %18 = memref.load %alloca[%arg4] : memref<512xi32>
              scf.yield %18 : i32
            } else {
              %c0_i32_18 = arith.constant 0 : i32
              scf.yield %c0_i32_18 : i32
            }
            memref.store %17, %arg1[%arg4] : memref<256xi32>
          }
        }
      }
    }
    return
  }
}
