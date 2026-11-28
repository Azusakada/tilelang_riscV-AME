module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xf32>, %arg2: memref<256xi8>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c256 = arith.constant 256 : index
    %c512 = arith.constant 512 : index
    %c4_i32 = arith.constant 4 : i32
    %c0_i8 = arith.constant 0 : i8
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xi8>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %alloca_1 = memref.alloca() : memref<512xf32>
    linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<512xf32>)
    linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<512xf32>)
    linalg.fill ins(%c0_i8 : i8) outs(%alloca : memref<512xi8>)
    scf.for %arg3 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg3, %c256 : index
      %1 = scf.if %0 -> (f32) {
        %2 = memref.load %arg0[%arg3] : memref<256xf32>
        scf.yield %2 : f32
      } else {
        scf.yield %cst : f32
      }
      memref.store %1, %alloca_1[%arg3] : memref<512xf32>
    }
    scf.for %arg3 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg3, %c256 : index
      %1 = scf.if %0 -> (f32) {
        %2 = memref.load %arg1[%arg3] : memref<256xf32>
        scf.yield %2 : f32
      } else {
        scf.yield %cst : f32
      }
      memref.store %1, %alloca_0[%arg3] : memref<512xf32>
    }
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.muli %0, %c4_i32 : i32
      %2 = arith.index_cast %arg4 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_1[%4] : memref<512xf32>
      %6 = arith.cmpf une, %5, %cst : f32
      %7 = memref.load %alloca_0[%4] : memref<512xf32>
      %8 = arith.cmpf une, %7, %cst : f32
      %9 = arith.andi %6, %8 : i1
      %10 = arith.extui %9 : i1 to i8
      memref.store %10, %alloca[%4] : memref<512xi8>
      scf.reduce 
    }
    scf.for %arg3 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg3, %c256 : index
      scf.if %0 {
        %1 = memref.load %alloca[%arg3] : memref<512xi8>
        memref.store %1, %arg2[%arg3] : memref<256xi8>
      }
    }
    return
  }
}

