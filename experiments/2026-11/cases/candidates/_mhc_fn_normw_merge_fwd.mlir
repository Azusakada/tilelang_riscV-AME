module {
  func.func @tilelang_entry(%arg0: memref<4x64xf32>, %arg1: memref<64xf32>, %arg2: memref<4x64xf32>) attributes {llvm.emit_c_interface} {
    %c256 = arith.constant 256 : index
    %c64_i32 = arith.constant 64 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %c4 = arith.constant 4 : index
    scf.for %arg3 = %c0 to %c4 step %c1 {
      scf.parallel (%arg4) = (%c0) to (%c256) step (%c1) {
        %0 = arith.index_cast %arg4 : index to i32
        %1 = arith.cmpi slt, %0, %c64_i32 : i32
        scf.if %1 {
          %2 = memref.load %arg0[%arg3, %arg4] : memref<4x64xf32>
          %3 = memref.load %arg1[%arg4] : memref<64xf32>
          %4 = arith.mulf %2, %3 : f32
          memref.store %4, %arg2[%arg3, %arg4] : memref<4x64xf32>
        }
        scf.reduce 
      }
    }
    return
  }
}

