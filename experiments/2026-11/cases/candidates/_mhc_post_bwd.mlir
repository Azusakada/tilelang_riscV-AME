module {
  func.func @tilelang_entry(%arg0: memref<?x4x32xbf16>, %arg1: memref<?x4x4xf32>, %arg2: memref<?x4x32xbf16>, %arg3: memref<?x4xf32>, %arg4: memref<?x32xbf16>, %arg5: memref<?x4x4xf32>, %arg6: memref<?x4x32xbf16>, %arg7: memref<?x4xf32>, %arg8: memref<?x32xbf16>) attributes {llvm.emit_c_interface} {
    %c16 = arith.constant 16 : index
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %c16_i32 = arith.constant 16 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %cst_0 = arith.constant 0.000000e+00 : bf16
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<4xf32>
    %alloca_1 = memref.alloca() : memref<4x4xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %alloca_3 = memref.alloca() : memref<4x4xf32>
    %alloca_4 = memref.alloca() : memref<16xf32>
    %alloca_5 = memref.alloca() : memref<16xf32>
    %alloca_6 = memref.alloca() : memref<4x16xf32>
    %alloca_7 = memref.alloca() : memref<4x16xf32>
    %alloca_8 = memref.alloca() : memref<4x16xf32>
    %alloca_9 = memref.alloca() : memref<16xbf16>
    %alloca_10 = memref.alloca() : memref<16xbf16>
    %alloca_11 = memref.alloca() : memref<4x16xbf16>
    %alloca_12 = memref.alloca() : memref<4x16xbf16>
    %alloca_13 = memref.alloca() : memref<4x16xbf16>
    %dim = memref.dim %arg0, %c0 : memref<?x4x32xbf16>
    scf.for %arg9 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_13 : memref<4x16xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_12 : memref<4x16xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_11 : memref<4x16xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_10 : memref<16xbf16>)
      linalg.fill ins(%cst_0 : bf16) outs(%alloca_9 : memref<16xbf16>)
      linalg.fill ins(%cst : f32) outs(%alloca_8 : memref<4x16xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_7 : memref<4x16xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_6 : memref<4x16xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_5 : memref<16xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_4 : memref<16xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_3 : memref<4x4xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<4xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<4x4xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca : memref<4xf32>)
      scf.for %arg10 = %c0 to %c4 step %c1 {
        scf.for %arg11 = %c0 to %c4 step %c1 {
          %1 = arith.cmpi slt, %arg9, %dim : index
          %2 = scf.if %1 -> (f32) {
            %3 = memref.load %arg1[%arg9, %arg10, %arg11] : memref<?x4x4xf32>
            scf.yield %3 : f32
          } else {
            scf.yield %cst : f32
          }
          memref.store %2, %alloca_3[%arg10, %arg11] : memref<4x4xf32>
        }
      }
      scf.for %arg10 = %c0 to %c4 step %c1 {
        %1 = arith.cmpi slt, %arg9, %dim : index
        %2 = scf.if %1 -> (f32) {
          %3 = memref.load %arg3[%arg9, %arg10] : memref<?x4xf32>
          scf.yield %3 : f32
        } else {
          scf.yield %cst : f32
        }
        memref.store %2, %alloca_2[%arg10] : memref<4xf32>
      }
      scf.for %arg10 = %c0 to %c4 step %c1 {
        scf.for %arg11 = %c0 to %c4 step %c1 {
          memref.store %cst, %alloca_1[%arg10, %arg11] : memref<4x4xf32>
        }
      }
      scf.for %arg10 = %c0 to %c4 step %c1 {
        memref.store %cst, %alloca[%arg10] : memref<4xf32>
      }
      %0 = arith.cmpi slt, %arg9, %dim : index
      scf.for %arg10 = %c0 to %c2 step %c1 {
        %1 = arith.index_cast %arg10 : index to i32
        %2 = arith.muli %1, %c16_i32 : i32
        %3 = arith.index_cast %2 : i32 to index
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            %4 = arith.addi %arg12, %3 : index
            %5 = scf.if %0 -> (bf16) {
              %6 = memref.load %arg0[%arg9, %arg11, %4] : memref<?x4x32xbf16>
              scf.yield %6 : bf16
            } else {
              scf.yield %cst_0 : bf16
            }
            memref.store %5, %alloca_13[%arg11, %arg12] : memref<4x16xbf16>
          }
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            %4 = arith.addi %arg12, %3 : index
            %5 = scf.if %0 -> (bf16) {
              %6 = memref.load %arg2[%arg9, %arg11, %4] : memref<?x4x32xbf16>
              scf.yield %6 : bf16
            } else {
              scf.yield %cst_0 : bf16
            }
            memref.store %5, %alloca_12[%arg11, %arg12] : memref<4x16xbf16>
          }
        }
        scf.for %arg11 = %c0 to %c16 step %c1 {
          %4 = arith.addi %arg11, %3 : index
          %5 = scf.if %0 -> (bf16) {
            %6 = memref.load %arg4[%arg9, %4] : memref<?x32xbf16>
            scf.yield %6 : bf16
          } else {
            scf.yield %cst_0 : bf16
          }
          memref.store %5, %alloca_10[%arg11] : memref<16xbf16>
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            %4 = memref.load %alloca_13[%arg11, %arg12] : memref<4x16xbf16>
            %5 = arith.extf %4 : bf16 to f32
            memref.store %5, %alloca_8[%arg11, %arg12] : memref<4x16xf32>
          }
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            %4 = memref.load %alloca_12[%arg11, %arg12] : memref<4x16xbf16>
            %5 = arith.extf %4 : bf16 to f32
            memref.store %5, %alloca_7[%arg11, %arg12] : memref<4x16xf32>
          }
        }
        scf.for %arg11 = %c0 to %c16 step %c1 {
          %4 = memref.load %alloca_10[%arg11] : memref<16xbf16>
          %5 = arith.extf %4 : bf16 to f32
          memref.store %5, %alloca_5[%arg11] : memref<16xf32>
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            memref.store %cst, %alloca_6[%arg11, %arg12] : memref<4x16xf32>
          }
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c4 step %c1 {
            scf.parallel (%arg13) = (%c0) to (%c16) step (%c1) {
              %4 = memref.load %alloca_6[%arg11, %arg13] : memref<4x16xf32>
              %5 = memref.load %alloca_3[%arg11, %arg12] : memref<4x4xf32>
              %6 = memref.load %alloca_8[%arg12, %arg13] : memref<4x16xf32>
              %7 = arith.mulf %5, %6 : f32
              %8 = arith.addf %4, %7 : f32
              memref.store %8, %alloca_6[%arg11, %arg13] : memref<4x16xf32>
              %9 = memref.load %alloca_1[%arg11, %arg12] : memref<4x4xf32>
              %10 = memref.load %alloca_7[%arg11, %arg13] : memref<4x16xf32>
              %11 = memref.load %alloca_8[%arg12, %arg13] : memref<4x16xf32>
              %12 = arith.mulf %10, %11 : f32
              %13 = arith.addf %9, %12 : f32
              memref.store %13, %alloca_1[%arg11, %arg12] : memref<4x4xf32>
              scf.reduce 
            }
          }
        }
        scf.for %arg11 = %c0 to %c16 step %c1 {
          memref.store %cst, %alloca_4[%arg11] : memref<16xf32>
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.parallel (%arg12) = (%c0) to (%c16) step (%c1) {
            %4 = memref.load %alloca[%arg11] : memref<4xf32>
            %5 = memref.load %alloca_5[%arg12] : memref<16xf32>
            %6 = memref.load %alloca_8[%arg11, %arg12] : memref<4x16xf32>
            %7 = arith.mulf %5, %6 : f32
            %8 = arith.addf %4, %7 : f32
            memref.store %8, %alloca[%arg11] : memref<4xf32>
            %9 = memref.load %alloca_4[%arg12] : memref<16xf32>
            %10 = memref.load %alloca_2[%arg11] : memref<4xf32>
            %11 = memref.load %alloca_8[%arg11, %arg12] : memref<4x16xf32>
            %12 = arith.mulf %10, %11 : f32
            %13 = arith.addf %9, %12 : f32
            memref.store %13, %alloca_4[%arg12] : memref<16xf32>
            scf.reduce 
          }
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            %4 = memref.load %alloca_6[%arg11, %arg12] : memref<4x16xf32>
            %5 = arith.truncf %4 : f32 to bf16
            memref.store %5, %alloca_11[%arg11, %arg12] : memref<4x16xbf16>
          }
        }
        scf.for %arg11 = %c0 to %c16 step %c1 {
          %4 = memref.load %alloca_4[%arg11] : memref<16xf32>
          %5 = arith.truncf %4 : f32 to bf16
          memref.store %5, %alloca_9[%arg11] : memref<16xbf16>
        }
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.for %arg12 = %c0 to %c16 step %c1 {
            %4 = arith.addi %arg12, %3 : index
            scf.if %0 {
              %5 = memref.load %alloca_11[%arg11, %arg12] : memref<4x16xbf16>
              memref.store %5, %arg6[%arg9, %arg11, %4] : memref<?x4x32xbf16>
            }
          }
        }
        scf.for %arg11 = %c0 to %c16 step %c1 {
          %4 = arith.addi %arg11, %3 : index
          scf.if %0 {
            %5 = memref.load %alloca_9[%arg11] : memref<16xbf16>
            memref.store %5, %arg8[%arg9, %4] : memref<?x32xbf16>
          }
        }
      }
      scf.for %arg10 = %c0 to %c4 step %c1 {
        scf.for %arg11 = %c0 to %c4 step %c1 {
          scf.if %0 {
            %1 = memref.load %alloca_1[%arg10, %arg11] : memref<4x4xf32>
            memref.store %1, %arg5[%arg9, %arg10, %arg11] : memref<?x4x4xf32>
          }
        }
      }
      scf.for %arg10 = %c0 to %c4 step %c1 {
        scf.if %0 {
          %1 = memref.load %alloca[%arg10] : memref<4xf32>
          memref.store %1, %arg7[%arg9, %arg10] : memref<?x4xf32>
        }
      }
    }
    return
  }
}

