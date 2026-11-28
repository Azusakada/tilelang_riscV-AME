module {
  func.func @tilelang_entry(%arg0: memref<257xi8>, %arg1: memref<1xf32>, %arg2: memref<257xf16>) attributes {llvm.emit_c_interface} {
    %c256 = arith.constant 256 : index
    %c8 = arith.constant 8 : index
    %c32 = arith.constant 32 : index
    %c2 = arith.constant 2 : index
    %c257_i32 = arith.constant 257 : i32
    %cst = arith.constant 0x4B000080 : f32
    %c1258291328_i32 = arith.constant 1258291328 : i32
    %c256_i32 = arith.constant 256 : i32
    %c8_i32 = arith.constant 8 : i32
    %c1_i32 = arith.constant 1 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %cst_1 = arith.constant 0.000000e+00 : f16
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<8xf16>
    %alloca_2 = memref.alloca() : memref<8xi8>
    %alloca_3 = memref.alloca() : memref<32xf32>
    %alloca_4 = memref.alloca() : memref<256xf16>
    scf.for %arg3 = %c0 to %c2 step %c1 {
      linalg.fill ins(%cst_1 : f16) outs(%alloca_4 : memref<256xf16>)
      scf.for %arg4 = %c0 to %c32 step %c1 {
        memref.store %cst_0, %alloca_3[%arg4] : memref<32xf32>
      }
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.cmpi slt, %0, %c1_i32 : i32
      scf.for %arg4 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_3[%arg4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %2 = memref.load %arg1[%c0] : memref<1xf32>
        memref.store %2, %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
        scf.if %1 {
          %3 = arith.muli %0, %c256_i32 : i32
          %4 = arith.index_cast %arg4 : index to i32
          %5 = arith.muli %4, %c8_i32 : i32
          %6 = arith.addi %3, %5 : i32
          scf.for %arg5 = %c0 to %c8 step %c1 {
            %7 = arith.index_cast %arg5 : index to i32
            %8 = arith.addi %6, %7 : i32
            %9 = arith.index_cast %8 : i32 to index
            %10 = memref.load %arg0[%9] : memref<257xi8>
            memref.store %10, %alloca_2[%arg5] : memref<8xi8>
          }
          scf.for %arg5 = %c0 to %c8 step %c1 {
            %7 = memref.load %alloca_2[%arg5] : memref<8xi8>
            %8 = arith.extsi %7 : i8 to i32
            %9 = arith.addi %8, %c1258291328_i32 : i32
            %10 = arith.bitcast %9 : i32 to f32
            %11 = arith.subf %10, %cst : f32
            %12 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
            %13 = arith.mulf %11, %12 : f32
            %14 = arith.truncf %13 : f32 to f16
            memref.store %14, %alloca[%arg5] : memref<8xf16>
          }
          scf.for %arg5 = %c0 to %c8 step %c1 {
            %7 = arith.index_cast %arg5 : index to i32
            %8 = arith.addi %6, %7 : i32
            %9 = arith.index_cast %8 : i32 to index
            %10 = memref.load %alloca[%arg5] : memref<8xf16>
            memref.store %10, %arg2[%9] : memref<257xf16>
          }
        } else {
          scf.for %arg5 = %c0 to %c8 step %c1 {
            %7 = memref.load %arg0[%c256] : memref<257xi8>
            memref.store %7, %alloca_2[%arg5] : memref<8xi8>
          }
          scf.for %arg5 = %c0 to %c8 step %c1 {
            %7 = memref.load %alloca_2[%arg5] : memref<8xi8>
            %8 = arith.extsi %7 : i8 to i32
            %9 = arith.addi %8, %c1258291328_i32 : i32
            %10 = arith.bitcast %9 : i32 to f32
            %11 = arith.subf %10, %cst : f32
            %12 = memref.load %subview[%c0] : memref<1xf32, strided<[1], offset: ?>>
            %13 = arith.mulf %11, %12 : f32
            %14 = arith.truncf %13 : f32 to f16
            memref.store %14, %alloca[%arg5] : memref<8xf16>
          }
          %3 = arith.muli %0, %c256_i32 : i32
          %4 = arith.index_cast %arg4 : index to i32
          %5 = arith.muli %4, %c8_i32 : i32
          %6 = arith.addi %3, %5 : i32
          scf.for %arg5 = %c0 to %c8 step %c1 {
            %7 = arith.index_cast %arg5 : index to i32
            %8 = arith.addi %6, %7 : i32
            %9 = arith.cmpi slt, %8, %c257_i32 : i32
            scf.if %9 {
              %10 = arith.index_cast %8 : i32 to index
              %11 = memref.load %alloca[%arg5] : memref<8xf16>
              memref.store %11, %arg2[%10] : memref<257xf16>
            }
          }
        }
      }
    }
    return
  }
}

