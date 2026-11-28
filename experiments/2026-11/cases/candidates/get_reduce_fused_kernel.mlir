module {
  func.func @tilelang_entry(%arg0: memref<?x256xf32>, %arg1: memref<?x2xf32>, %arg2: memref<?x2xi32>, %arg3: memref<?x256xf32>, %arg4: memref<1xf32>, %arg5: memref<?xf32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %c256 = arith.constant 256 : index
    %c128 = arith.constant 128 : index
    %cst = arith.constant 1.000000e+00 : f32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<128xf32>
    %alloca_1 = memref.alloca() : memref<2xi32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<256xf32>
    %dim = memref.dim %arg1, %c0 : memref<?x2xf32>
    %subview = memref.subview %alloca[0] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg6 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_3 : memref<256xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_2 : memref<2xf32>)
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_1 : memref<2xi32>)
      scf.for %arg7 = %c0 to %c128 step %c1 {
        memref.store %cst_0, %alloca[%arg7] : memref<128xf32>
      }
      scf.for %arg7 = %c0 to %c256 step %c1 {
        memref.store %cst_0, %alloca_3[%arg7] : memref<256xf32>
      }
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %0 = arith.cmpi slt, %arg6, %dim : index
        %1 = scf.if %0 -> (f32) {
          %2 = memref.load %arg1[%arg6, %arg7] : memref<?x2xf32>
          scf.yield %2 : f32
        } else {
          scf.yield %cst_0 : f32
        }
        memref.store %1, %alloca_2[%arg7] : memref<2xf32>
      }
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %0 = arith.cmpi slt, %arg6, %dim : index
        %1 = scf.if %0 -> (i32) {
          %2 = memref.load %arg2[%arg6, %arg7] : memref<?x2xi32>
          scf.yield %2 : i32
        } else {
          scf.yield %c0_i32 : i32
        }
        memref.store %1, %alloca_1[%arg7] : memref<2xi32>
      }
      scf.for %arg7 = %c0 to %c2 step %c1 {
        %0 = memref.load %alloca_1[%arg7] : memref<2xi32>
        %1 = arith.cmpi sge, %0, %c0_i32 : i32
        scf.if %1 {
          memref.store %cst, %subview[%c0] : memref<1xf32, strided<[1]>>
          %2 = memref.load %alloca_2[%arg7] : memref<2xf32>
          memref.store %2, %subview[%c0] : memref<1xf32, strided<[1]>>
          %3 = arith.index_cast %0 : i32 to index
          scf.parallel (%arg8) = (%c0) to (%c256) step (%c1) {
            %4 = memref.load %alloca_3[%arg8] : memref<256xf32>
            %5 = memref.load %arg0[%3, %arg8] : memref<?x256xf32>
            %6 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
            %7 = arith.mulf %5, %6 : f32
            %8 = arith.addf %4, %7 : f32
            memref.store %8, %alloca_3[%arg8] : memref<256xf32>
            scf.reduce 
          }
        }
      }
      scf.parallel (%arg7) = (%c0) to (%c256) step (%c1) {
        %0 = memref.load %alloca_3[%arg7] : memref<256xf32>
        memref.store %0, %arg3[%arg6, %arg7] : memref<?x256xf32>
        scf.reduce 
      }
    }
    return
  }
}

