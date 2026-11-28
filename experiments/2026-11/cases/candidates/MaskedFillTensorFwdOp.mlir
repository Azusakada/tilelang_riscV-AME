module {
  func.func @tilelang_entry(%arg0: memref<2048xf32>, %arg1: memref<2048xi8>, %arg2: memref<1xf32>, %arg3: memref<2048xf32>) attributes {llvm.emit_c_interface} {
    %c128 = arith.constant 128 : index
    %c512 = arith.constant 512 : index
    %c4 = arith.constant 4 : index
    %c512_i32 = arith.constant 512 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c0_i8 = arith.constant 0 : i8
    %c1 = arith.constant 1 : index
    %c4_i32 = arith.constant 4 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_0 = memref.alloca() : memref<512xi8>
    scf.for %arg4 = %c0 to %c4 step %c1 {
      linalg.fill ins(%c0_i8 : i8) outs(%alloca_0 : memref<512xi8>)
      linalg.fill ins(%cst : f32) outs(%alloca : memref<512xf32>)
      %0 = arith.index_cast %arg4 : index to i32
      %1 = arith.muli %0, %c512_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %4 = arith.addi %arg5, %2 : index
        %5 = memref.load %arg1[%4] : memref<2048xi8>
        memref.store %5, %alloca_0[%arg5] : memref<512xi8>
      }
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %4 = arith.addi %arg5, %2 : index
        %5 = memref.load %arg0[%4] : memref<2048xf32>
        memref.store %5, %alloca[%arg5] : memref<512xf32>
      }
      %3 = memref.load %arg2[%c0] : memref<1xf32>
      scf.parallel (%arg5, %arg6) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
        %4 = arith.index_cast %arg5 : index to i32
        %5 = arith.muli %4, %c4_i32 : i32
        %6 = arith.index_cast %arg6 : index to i32
        %7 = arith.addi %5, %6 : i32
        %8 = arith.index_cast %7 : i32 to index
        %9 = memref.load %alloca_0[%8] : memref<512xi8>
        %10 = arith.cmpi ne, %9, %c0_i8 : i8
        %11 = scf.if %10 -> (f32) {
          scf.yield %3 : f32
        } else {
          %12 = memref.load %alloca[%8] : memref<512xf32>
          scf.yield %12 : f32
        }
        memref.store %11, %alloca[%8] : memref<512xf32>
        scf.reduce 
      }
      scf.for %arg5 = %c0 to %c512 step %c1 {
        %4 = arith.addi %arg5, %2 : index
        %5 = memref.load %alloca[%arg5] : memref<512xf32>
        memref.store %5, %arg3[%4] : memref<2048xf32>
      }
    }
    return
  }
}

