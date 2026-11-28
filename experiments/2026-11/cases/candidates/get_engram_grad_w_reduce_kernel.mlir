module {
  func.func @tilelang_entry(%arg0: memref<4x4x512xf32>, %arg1: memref<4x512xbf16>, %arg2: memref<4x512xbf16>, %arg3: memref<4x512xf32>, %arg4: memref<4x512xf32>) attributes {llvm.emit_c_interface} {
    %c512 = arith.constant 512 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %alloca_1 = memref.alloca() : memref<512xf32>
    %alloca_2 = memref.alloca() : memref<512xf32>
    %alloca_3 = memref.alloca() : memref<512xf32>
    %alloca_4 = memref.alloca() : memref<1x512xf32>
    scf.for %arg5 = %c0 to %c4 step %c1 {
      linalg.fill ins(%cst : f32) outs(%alloca_4 : memref<1x512xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_3 : memref<512xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<512xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<512xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<512xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca : memref<512xf32>)
      scf.for %arg6 = %c0 to %c512 step %c1 {
        memref.store %cst, %alloca_1[%arg6] : memref<512xf32>
      }
      scf.for %arg6 = %c0 to %c512 step %c1 {
        %0 = memref.load %arg1[%arg5, %arg6] : memref<4x512xbf16>
        %1 = arith.extf %0 : bf16 to f32
        memref.store %1, %alloca_3[%arg6] : memref<512xf32>
      }
      scf.for %arg6 = %c0 to %c512 step %c1 {
        %0 = memref.load %arg2[%arg5, %arg6] : memref<4x512xbf16>
        %1 = arith.extf %0 : bf16 to f32
        memref.store %1, %alloca_2[%arg6] : memref<512xf32>
      }
      scf.for %arg6 = %c0 to %c512 step %c1 {
        %0 = memref.load %arg3[%arg5, %arg6] : memref<4x512xf32>
        memref.store %0, %alloca_0[%arg6] : memref<512xf32>
      }
      scf.for %arg6 = %c0 to %c512 step %c1 {
        %0 = memref.load %arg4[%arg5, %arg6] : memref<4x512xf32>
        memref.store %0, %alloca[%arg6] : memref<512xf32>
      }
      scf.for %arg6 = %c0 to %c4 step %c1 {
        scf.for %arg7 = %c0 to %c512 step %c1 {
          %0 = memref.load %arg0[%arg6, %arg5, %arg7] : memref<4x4x512xf32>
          memref.store %0, %alloca_4[%c0, %arg7] : memref<1x512xf32>
        }
        scf.parallel (%arg7) = (%c0) to (%c512) step (%c1) {
          %0 = memref.load %alloca_1[%arg7] : memref<512xf32>
          %1 = memref.load %alloca_4[%c0, %arg7] : memref<1x512xf32>
          %2 = arith.addf %0, %1 : f32
          memref.store %2, %alloca_1[%arg7] : memref<512xf32>
          scf.reduce 
        }
      }
      scf.parallel (%arg6) = (%c0) to (%c512) step (%c1) {
        %0 = memref.load %alloca_0[%arg6] : memref<512xf32>
        %1 = memref.load %alloca_1[%arg6] : memref<512xf32>
        %2 = memref.load %alloca_2[%arg6] : memref<512xf32>
        %3 = arith.mulf %1, %2 : f32
        %4 = arith.addf %0, %3 : f32
        memref.store %4, %alloca_0[%arg6] : memref<512xf32>
        %5 = memref.load %alloca[%arg6] : memref<512xf32>
        %6 = memref.load %alloca_1[%arg6] : memref<512xf32>
        %7 = memref.load %alloca_3[%arg6] : memref<512xf32>
        %8 = arith.mulf %6, %7 : f32
        %9 = arith.addf %5, %8 : f32
        memref.store %9, %alloca[%arg6] : memref<512xf32>
        scf.reduce 
      }
      scf.for %arg6 = %c0 to %c512 step %c1 {
        %0 = memref.load %alloca[%arg6] : memref<512xf32>
        memref.store %0, %arg4[%arg5, %arg6] : memref<4x512xf32>
      }
      scf.for %arg6 = %c0 to %c512 step %c1 {
        %0 = memref.load %alloca_0[%arg6] : memref<512xf32>
        memref.store %0, %arg3[%arg5, %arg6] : memref<4x512xf32>
      }
    }
    return
  }
}

