module {
  func.func @tilelang_entry(%arg0: memref<256xi32>, %arg1: memref<256xi32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c256 = arith.constant 256 : index
    %c512 = arith.constant 512 : index
    %c-1_i32 = arith.constant -1 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %c0_i32 = arith.constant 0 : i32
    %alloca = memref.alloca() : memref<512xi32>
    %alloca_0 = memref.alloca() : memref<512xi32>
    linalg.fill ins(%c0_i32 : i32) outs(%alloca_0 : memref<512xi32>)
    linalg.fill ins(%c0_i32 : i32) outs(%alloca : memref<512xi32>)
    scf.for %arg2 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg2, %c256 : index
      %1 = scf.if %0 -> (i32) {
        %2 = memref.load %arg0[%arg2] : memref<256xi32>
        scf.yield %2 : i32
      } else {
        scf.yield %c0_i32 : i32
      }
      memref.store %1, %alloca_0[%arg2] : memref<512xi32>
    }
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg2 : index to i32
      %1 = arith.muli %0, %c4_i32 : i32
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_0[%4] : memref<512xi32>
      %6 = arith.xori %5, %c-1_i32 : i32
      memref.store %6, %alloca[%4] : memref<512xi32>
      scf.reduce 
    }
    scf.for %arg2 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg2, %c256 : index
      scf.if %0 {
        %1 = memref.load %alloca[%arg2] : memref<512xi32>
        memref.store %1, %arg1[%arg2] : memref<256xi32>
      }
    }
    return
  }
}

