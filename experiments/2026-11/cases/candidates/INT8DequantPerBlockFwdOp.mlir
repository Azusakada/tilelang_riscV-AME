module {
  func.func @tilelang_entry(%arg0: memref<25xi8>, %arg1: memref<5xf32>, %arg2: memref<25xf16>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c32 = arith.constant 32 : index
    %c5_i32 = arith.constant 5 : i32
    %cst = arith.constant 0x4B000080 : f32
    %c1258291328_i32 = arith.constant 1258291328 : i32
    %c25_i32 = arith.constant 25 : i32
    %c8_i32 = arith.constant 8 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_0 = arith.constant 0.000000e+00 : f32
    %cst_1 = arith.constant 0.000000e+00 : f16
    %alloca = memref.alloca() : memref<56xf32>
    %alloca_2 = memref.alloca() : memref<256xf16>
    linalg.fill ins(%cst_1 : f16) outs(%alloca_2 : memref<256xf16>)
    linalg.fill ins(%cst_0 : f32) outs(%alloca : memref<56xf32>)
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
          %7 = arith.extsi %6 : i8 to i32
          %8 = arith.addi %7, %c1258291328_i32 : i32
          %9 = arith.bitcast %8 : i32 to f32
          %10 = arith.subf %9, %cst : f32
          %11 = arith.floordivsi %3, %c5_i32 : i32
          %12 = arith.index_cast %11 : i32 to index
          %13 = memref.load %arg1[%12] : memref<5xf32>
          %14 = arith.mulf %10, %13 : f32
          %15 = arith.truncf %14 : f32 to f16
          memref.store %15, %arg2[%5] : memref<25xf16>
        }
      }
    }
    return
  }
}

