module {
  func.func @_gemm_basic_main(%arg0: memref<5x16xf16>, %arg1: memref<16x7xf16>, %arg2: memref<5x7xf16>) attributes {llvm.emit_c_interface} {
    %c5 = arith.constant 5 : index
    %c2 = arith.constant 2 : index
    %c8 = arith.constant 8 : index
    %c7_i32 = arith.constant 7 : i32
    %c5_i32 = arith.constant 5 : i32
    %c8_i32 = arith.constant 8 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_0 = arith.constant 0.000000e+00 : f16
    %alloca = memref.alloca() : memref<8x8xf32>
    %alloca_1 = memref.alloca() : memref<8x8xf16>
    %alloca_2 = memref.alloca() : memref<8x8xf16>
    %alloca_3 = memref.alloca() : memref<8x8xf16>
    linalg.fill ins(%cst_0 : f16) outs(%alloca_3 : memref<8x8xf16>)
    linalg.fill ins(%cst_0 : f16) outs(%alloca_2 : memref<8x8xf16>)
    linalg.fill ins(%cst_0 : f16) outs(%alloca_1 : memref<8x8xf16>)
    linalg.fill ins(%cst : f32) outs(%alloca : memref<8x8xf32>)
    scf.for %arg3 = %c0 to %c8 step %c1 {
      scf.for %arg4 = %c0 to %c8 step %c1 {
        memref.store %cst, %alloca[%arg3, %arg4] : memref<8x8xf32>
      }
    }
    scf.for %arg3 = %c0 to %c2 step %c1 {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.muli %0, %c8_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      scf.for %arg4 = %c0 to %c8 step %c1 {
        scf.for %arg5 = %c0 to %c8 step %c1 {
          %3 = arith.addi %arg5, %2 : index
          %4 = arith.cmpi slt, %arg4, %c5 : index
          %5 = scf.if %4 -> (f16) {
            %6 = memref.load %arg0[%arg4, %3] : memref<5x16xf16>
            scf.yield %6 : f16
          } else {
            scf.yield %cst_0 : f16
          }
          memref.store %5, %alloca_3[%arg4, %arg5] : memref<8x8xf16>
        }
      }
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c8, %c8) step (%c1, %c1) {
        %3 = arith.index_cast %arg5 : index to i32
        %4 = arith.cmpi slt, %3, %c7_i32 : i32
        %5 = scf.if %4 -> (f16) {
          %6 = arith.index_cast %arg4 : index to i32
          %7 = arith.addi %1, %6 : i32
          %8 = arith.index_cast %7 : i32 to index
          %9 = memref.load %arg1[%8, %arg5] : memref<16x7xf16>
          scf.yield %9 : f16
        } else {
          scf.yield %cst_0 : f16
        }
        memref.store %5, %alloca_2[%arg4, %arg5] : memref<8x8xf16>
        scf.reduce 
      }
      linalg.matmul ins(%alloca_3, %alloca_2 : memref<8x8xf16>, memref<8x8xf16>) outs(%alloca : memref<8x8xf32>)
    }
    scf.for %arg3 = %c0 to %c8 step %c1 {
      scf.for %arg4 = %c0 to %c8 step %c1 {
        %0 = memref.load %alloca[%arg3, %arg4] : memref<8x8xf32>
        %1 = arith.truncf %0 : f32 to f16
        memref.store %1, %alloca_1[%arg3, %arg4] : memref<8x8xf16>
      }
    }
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c8, %c8) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.cmpi slt, %0, %c5_i32 : i32
      %2 = arith.index_cast %arg4 : index to i32
      %3 = arith.cmpi slt, %2, %c7_i32 : i32
      %4 = arith.andi %1, %3 : i1
      scf.if %4 {
        %5 = memref.load %alloca_1[%arg3, %arg4] : memref<8x8xf16>
        memref.store %5, %arg2[%arg3, %arg4] : memref<5x7xf16>
      }
      scf.reduce 
    }
    return
  }
}

