module {
  func.func @tilelang_entry(%arg0: memref<4x64xf32>, %arg1: memref<64xf32>, %arg2: memref<4x64xf32>) attributes {llvm.emit_c_interface} {
    %c0 = arith.constant 0 : index
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.index_cast %c4_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_0 = arith.constant 0 : i32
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
          %c0_i32_6 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_6 : i32 to index
          %c256_i32 = arith.constant 256 : i32
          %4 = arith.index_cast %c256_i32 : i32 to index
          %c1_7 = arith.constant 1 : index
          %5 = arith.addi %3, %4 : index
          scf.parallel (%arg6) = (%3) to (%5) step (%c1_7) {
            %6 = arith.index_cast %arg6 : index to i32
            %c64_i32 = arith.constant 64 : i32
            %7 = arith.cmpi slt, %6, %c64_i32 : i32
            scf.if %7 {
              %8 = memref.load %arg0[%arg3, %arg6] : memref<4x64xf32>
              %9 = memref.load %arg1[%arg6] : memref<64xf32>
              %10 = arith.mulf %8, %9 : f32
              memref.store %10, %arg2[%arg3, %arg6] : memref<4x64xf32>
            }
            scf.reduce 
          }
        }
      }
    }
    return
  }
}
