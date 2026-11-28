module {
  func.func @tilelang_entry(%arg0: memref<?x64xf32>, %arg1: memref<?x1xf32>, %arg2: memref<?x64xf32>, %arg3: memref<?x1xf32, strided<[?, 1]>>, %arg4: memref<?x1xi32>, %arg5: memref<?xi32>) attributes {llvm.emit_c_interface} {
    %c64 = arith.constant 64 : index
    %cst = arith.constant 0.000000e+00 : f32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xf32>
    %alloca_0 = memref.alloca() : memref<64xf32>
    %alloca_1 = memref.alloca() : memref<1xi32>
    %dim = memref.dim %arg0, %c0 : memref<?x64xf32>
    %dim_2 = memref.dim %arg2, %c0 : memref<?x64xf32>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.index_cast %dim_2 : index to i32
    %2 = arith.cmpi sgt, %0, %1 : i32
    %3 = arith.select %2, %0, %1 : i32
    %4 = arith.index_cast %3 : i32 to index
    scf.for %arg6 = %c0 to %4 step %c1 {
      %5 = arith.index_cast %arg6 : index to i32
      %6 = arith.cmpi slt, %5, %1 : i32
      %7 = arith.cmpi slt, %arg6, %dim : index
      scf.for %arg7 = %c0 to %c64 step %c1 {
        linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<64xf32>)
        linalg.fill ins(%cst : f32) outs(%alloca : memref<1xf32>)
        scf.if %6 {
          %11 = memref.load %arg5[%arg6] : memref<?xi32>
          %12 = arith.cmpi slt, %11, %c0_i32 : i32
          scf.if %12 {
            scf.parallel (%arg8) = (%c0) to (%c64) step (%c1) {
              memref.store %cst, %arg2[%arg6, %arg8] : memref<?x64xf32>
              scf.reduce 
            }
          }
        }
        %8 = scf.if %7 -> (i32) {
          %11 = memref.load %arg4[%arg6, %c0] : memref<?x1xi32>
          scf.yield %11 : i32
        } else {
          scf.yield %c0_i32 : i32
        }
        memref.store %8, %alloca_1[%c0] : memref<1xi32>
        scf.for %arg8 = %c0 to %c64 step %c1 {
          %11 = scf.if %7 -> (f32) {
            %12 = memref.load %arg0[%arg6, %arg8] : memref<?x64xf32>
            scf.yield %12 : f32
          } else {
            scf.yield %cst : f32
          }
          memref.store %11, %alloca_0[%arg8] : memref<64xf32>
        }
        %9 = memref.load %alloca_1[%c0] : memref<1xi32>
        %10 = arith.cmpi sge, %9, %c0_i32 : i32
        scf.if %10 {
          scf.parallel (%arg8) = (%c0) to (%c64) step (%c1) {
            %11 = memref.load %alloca_1[%c0] : memref<1xi32>
            %12 = arith.index_cast %11 : i32 to index
            %13 = memref.load %alloca_0[%arg8] : memref<64xf32>
            memref.store %13, %arg2[%12, %arg8] : memref<?x64xf32>
            scf.reduce 
          }
        }
      }
    }
    return
  }
}

