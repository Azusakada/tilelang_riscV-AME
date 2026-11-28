module {
  func.func @tilelang_entry(%arg0: memref<4x256xf32>, %arg1: memref<256xf32>, %arg2: memref<4x256xf32>, %arg3: memref<4x256xf32>, %arg4: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c256 = arith.constant 256 : index
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<256xf32>
    %alloca_0 = memref.alloca() : memref<256xf32>
    linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<256xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca : memref<256xf32>)
    memref.copy %arg1, %alloca_0 : memref<256xf32> to memref<256xf32>
    scf.for %arg5 = %c0 to %c256 step %c1 {
      memref.store %cst, %alloca[%arg5] : memref<256xf32>
    }
    scf.for %arg5 = %c0 to %c4 step %c1 {
      scf.parallel (%arg6) = (%c0) to (%c256) step (%c1) {
        %0 = memref.load %arg3[%arg5, %arg6] : memref<4x256xf32>
        %1 = memref.load %arg2[%arg5, %arg6] : memref<4x256xf32>
        %2 = memref.load %alloca_0[%arg6] : memref<256xf32>
        %3 = arith.mulf %1, %2 : f32
        %4 = arith.addf %0, %3 : f32
        memref.store %4, %arg3[%arg5, %arg6] : memref<4x256xf32>
        %5 = memref.load %alloca[%arg6] : memref<256xf32>
        %6 = memref.load %arg2[%arg5, %arg6] : memref<4x256xf32>
        %7 = memref.load %arg0[%arg5, %arg6] : memref<4x256xf32>
        %8 = arith.mulf %6, %7 : f32
        %9 = arith.addf %5, %8 : f32
        memref.store %9, %alloca[%arg6] : memref<256xf32>
        scf.reduce 
      }
    }
    scf.parallel (%arg5) = (%c0) to (%c256) step (%c1) {
      %0 = memref.load %arg4[%arg5] : memref<256xf32>
      %1 = memref.load %alloca[%arg5] : memref<256xf32>
      %2 = arith.addf %0, %1 : f32
      memref.store %2, %arg4[%arg5] : memref<256xf32>
      scf.reduce 
    }
    return
  }
}

