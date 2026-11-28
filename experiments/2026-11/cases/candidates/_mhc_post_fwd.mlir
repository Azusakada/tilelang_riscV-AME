module {
  func.func @tilelang_entry(%arg0: memref<?x4x4xf32>, %arg1: memref<?x4x8xbf16>, %arg2: memref<?x4xf32>, %arg3: memref<?x8xbf16>, %arg4: memref<?x4x8xbf16>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.000000e+00 : f32
    %cst_0 = arith.constant 0.000000e+00 : bf16
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<4xf32>
    %alloca_1 = memref.alloca() : memref<4x4xf32>
    %alloca_2 = memref.alloca() : memref<8xf32>
    %alloca_3 = memref.alloca() : memref<4x8xf32>
    %alloca_4 = memref.alloca() : memref<4x8xf32>
    %alloca_5 = memref.alloca() : memref<8xbf16>
    %alloca_6 = memref.alloca() : memref<4x8xbf16>
    %alloca_7 = memref.alloca() : memref<4x8xbf16>
    %dim = memref.dim %arg0, %c0 : memref<?x4x4xf32>
    scf.for %arg5 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_7 : memref<4x8xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_6 : memref<4x8xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_5 : memref<8xbf16>)
      linalg.fill ins(%cst : f32) outs(%alloca_4 : memref<4x8xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_3 : memref<4x8xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<8xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<4x4xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca : memref<4xf32>)
      scf.for %arg6 = %c0 to %c4 step %c1 {
        scf.for %arg7 = %c0 to %c4 step %c1 {
          %1 = arith.cmpi slt, %arg5, %dim : index
          %2 = scf.if %1 -> (f32) {
            %3 = memref.load %arg0[%arg5, %arg6, %arg7] : memref<?x4x4xf32>
            scf.yield %3 : f32
          } else {
            scf.yield %cst : f32
          }
          memref.store %2, %alloca_1[%arg6, %arg7] : memref<4x4xf32>
        }
      }
      scf.for %arg6 = %c0 to %c4 step %c1 {
        %1 = arith.cmpi slt, %arg5, %dim : index
        %2 = scf.if %1 -> (f32) {
          %3 = memref.load %arg2[%arg5, %arg6] : memref<?x4xf32>
          scf.yield %3 : f32
        } else {
          scf.yield %cst : f32
        }
        memref.store %2, %alloca[%arg6] : memref<4xf32>
      }
      scf.for %arg6 = %c0 to %c4 step %c1 {
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %1 = arith.cmpi slt, %arg5, %dim : index
          %2 = scf.if %1 -> (bf16) {
            %3 = memref.load %arg1[%arg5, %arg6, %arg7] : memref<?x4x8xbf16>
            scf.yield %3 : bf16
          } else {
            scf.yield %cst_0 : bf16
          }
          memref.store %2, %alloca_6[%arg6, %arg7] : memref<4x8xbf16>
        }
      }
      scf.for %arg6 = %c0 to %c8 step %c1 {
        %1 = arith.cmpi slt, %arg5, %dim : index
        %2 = scf.if %1 -> (bf16) {
          %3 = memref.load %arg3[%arg5, %arg6] : memref<?x8xbf16>
          scf.yield %3 : bf16
        } else {
          scf.yield %cst_0 : bf16
        }
        memref.store %2, %alloca_5[%arg6] : memref<8xbf16>
      }
      scf.for %arg6 = %c0 to %c4 step %c1 {
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %1 = memref.load %alloca_6[%arg6, %arg7] : memref<4x8xbf16>
          %2 = arith.extf %1 : bf16 to f32
          memref.store %2, %alloca_3[%arg6, %arg7] : memref<4x8xf32>
        }
      }
      scf.for %arg6 = %c0 to %c8 step %c1 {
        %1 = memref.load %alloca_5[%arg6] : memref<8xbf16>
        %2 = arith.extf %1 : bf16 to f32
        memref.store %2, %alloca_2[%arg6] : memref<8xf32>
      }
      scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c4, %c8) step (%c1, %c1) {
        %1 = memref.load %alloca[%arg6] : memref<4xf32>
        %2 = memref.load %alloca_2[%arg7] : memref<8xf32>
        %3 = arith.mulf %1, %2 : f32
        memref.store %3, %alloca_4[%arg6, %arg7] : memref<4x8xf32>
        scf.for %arg8 = %c0 to %c4 step %c1 {
          %4 = memref.load %alloca_4[%arg6, %arg7] : memref<4x8xf32>
          %5 = memref.load %alloca_1[%arg8, %arg6] : memref<4x4xf32>
          %6 = memref.load %alloca_3[%arg8, %arg7] : memref<4x8xf32>
          %7 = arith.mulf %5, %6 : f32
          %8 = arith.addf %4, %7 : f32
          memref.store %8, %alloca_4[%arg6, %arg7] : memref<4x8xf32>
        }
        scf.reduce 
      }
      scf.for %arg6 = %c0 to %c4 step %c1 {
        scf.for %arg7 = %c0 to %c8 step %c1 {
          %1 = memref.load %alloca_4[%arg6, %arg7] : memref<4x8xf32>
          %2 = arith.truncf %1 : f32 to bf16
          memref.store %2, %alloca_7[%arg6, %arg7] : memref<4x8xbf16>
        }
      }
      %0 = arith.cmpi slt, %arg5, %dim : index
      scf.for %arg6 = %c0 to %c4 step %c1 {
        scf.for %arg7 = %c0 to %c8 step %c1 {
          scf.if %0 {
            %1 = memref.load %alloca_7[%arg6, %arg7] : memref<4x8xbf16>
            memref.store %1, %arg4[%arg5, %arg6, %arg7] : memref<?x4x8xbf16>
          }
        }
      }
    }
    return
  }
}

