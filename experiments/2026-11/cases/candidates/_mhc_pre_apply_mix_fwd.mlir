module {
  func.func @tilelang_entry(%arg0: memref<?x4x8xbf16>, %arg1: memref<?x4xf32>, %arg2: memref<?x8xbf16>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.000000e+00 : f32
    %cst_0 = arith.constant 0.000000e+00 : bf16
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<8xf32>
    %alloca_1 = memref.alloca() : memref<4x8xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %alloca_3 = memref.alloca() : memref<8xbf16>
    %alloca_4 = memref.alloca() : memref<4x8xbf16>
    %dim = memref.dim %arg0, %c0 : memref<?x4x8xbf16>
    scf.for %arg3 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_4 : memref<4x8xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_3 : memref<8xbf16>)
      linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<4x8xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca : memref<8xf32>)
      scf.for %arg4 = %c0 to %c4 step %c1 {
        %1 = arith.cmpi slt, %arg3, %dim : index
        %2 = scf.if %1 -> (f32) {
          %3 = memref.load %arg1[%arg3, %arg4] : memref<?x4xf32>
          scf.yield %3 : f32
        } else {
          scf.yield %cst : f32
        }
        memref.store %2, %alloca_2[%arg4] : memref<4xf32>
      }
      scf.for %arg4 = %c0 to %c4 step %c1 {
        scf.for %arg5 = %c0 to %c8 step %c1 {
          %1 = arith.cmpi slt, %arg3, %dim : index
          %2 = scf.if %1 -> (bf16) {
            %3 = memref.load %arg0[%arg3, %arg4, %arg5] : memref<?x4x8xbf16>
            scf.yield %3 : bf16
          } else {
            scf.yield %cst_0 : bf16
          }
          memref.store %2, %alloca_4[%arg4, %arg5] : memref<4x8xbf16>
        }
      }
      scf.for %arg4 = %c0 to %c4 step %c1 {
        scf.for %arg5 = %c0 to %c8 step %c1 {
          %1 = memref.load %alloca_4[%arg4, %arg5] : memref<4x8xbf16>
          %2 = arith.extf %1 : bf16 to f32
          memref.store %2, %alloca_1[%arg4, %arg5] : memref<4x8xf32>
        }
      }
      scf.for %arg4 = %c0 to %c8 step %c1 {
        memref.store %cst, %alloca[%arg4] : memref<8xf32>
      }
      scf.for %arg4 = %c0 to %c4 step %c1 {
        scf.parallel (%arg5) = (%c0) to (%c8) step (%c1) {
          %1 = memref.load %alloca[%arg5] : memref<8xf32>
          %2 = memref.load %alloca_2[%arg4] : memref<4xf32>
          %3 = memref.load %alloca_1[%arg4, %arg5] : memref<4x8xf32>
          %4 = arith.mulf %2, %3 : f32
          %5 = arith.addf %1, %4 : f32
          memref.store %5, %alloca[%arg5] : memref<8xf32>
          scf.reduce 
        }
      }
      scf.for %arg4 = %c0 to %c8 step %c1 {
        %1 = memref.load %alloca[%arg4] : memref<8xf32>
        %2 = arith.truncf %1 : f32 to bf16
        memref.store %2, %alloca_3[%arg4] : memref<8xbf16>
      }
      %0 = arith.cmpi slt, %arg3, %dim : index
      scf.for %arg4 = %c0 to %c8 step %c1 {
        scf.if %0 {
          %1 = memref.load %alloca_3[%arg4] : memref<8xbf16>
          memref.store %1, %arg2[%arg3, %arg4] : memref<?x8xbf16>
        }
      }
    }
    return
  }
}

