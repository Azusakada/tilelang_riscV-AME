module {
  func.func @tilelang_entry(%arg0: memref<25xi8>, %arg1: memref<5xf32>, %arg2: memref<25xf16>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c5_i32 = arith.constant 5 : i32
    %c25_i32 = arith.constant 25 : i32
    %c8_i32 = arith.constant 8 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %c32 = arith.constant 32 : index
    scf.for %arg3 = %c0 to %c32 step %c1 {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.muli %0, %c8_i32 : i32
      scf.for %arg4 = %c0 to %c8 step %c1 {
        %2 = arith.index_cast %arg4 : index to i32
        %3 = arith.addi %1, %2 : i32
        %4 = arith.cmpi slt, %3, %c25_i32 : i32
        scf.if %4 {
          %5 = arith.index_cast %3 : i32 to index
          %6 = memref.load %arg0[%5] : memref<25xi8>
          %7 = arith.sitofp %6 : i8 to f32
          %8 = arith.floordivsi %3, %c5_i32 : i32
          %9 = arith.index_cast %8 : i32 to index
          %10 = memref.load %arg1[%9] : memref<5xf32>
          %11 = arith.mulf %7, %10 : f32
          %12 = arith.truncf %11 : f32 to f16
          memref.store %12, %arg2[%5] : memref<25xf16>
        }
      }
    }
    return
  }
}

