module {
  func.func @tilelang_entry(%arg0: memref<64x8xf32>, %arg1: memref<64x4xf32>, %arg2: memref<64x4xf32>, %arg3: memref<64x8xf32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_0 = memref.alloca() : memref<2xf32>
    %alloca_1 = memref.alloca() : memref<4xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    scf.for %arg4 = %c0 to %c128 step %c1 {
      %0 = arith.index_cast %arg4 : index to i32
      %1 = arith.floordivsi %0, %c2_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      %3 = arith.muli %1, %c2_i32 : i32
      %4 = arith.subi %0, %3 : i32
      %5 = arith.muli %4, %c4_i32 : i32
      scf.for %arg5 = %c0 to %c4 step %c1 {
        %7 = arith.index_cast %arg5 : index to i32
        %8 = arith.addi %5, %7 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %arg0[%2, %9] : memref<64x8xf32>
        memref.store %10, %alloca_2[%arg5] : memref<4xf32>
      }
      %6 = arith.muli %4, %c2_i32 : i32
      scf.for %arg5 = %c0 to %c2 step %c1 {
        %7 = arith.index_cast %arg5 : index to i32
        %8 = arith.addi %6, %7 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %arg1[%2, %9] : memref<64x4xf32>
        memref.store %10, %alloca_0[%arg5] : memref<2xf32>
      }
      scf.for %arg5 = %c0 to %c2 step %c1 {
        %7 = arith.index_cast %arg5 : index to i32
        %8 = arith.addi %6, %7 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %arg2[%2, %9] : memref<64x4xf32>
        memref.store %10, %alloca[%arg5] : memref<2xf32>
      }
      scf.for %arg5 = %c0 to %c2 step %c1 {
        %7 = arith.index_cast %arg5 : index to i32
        %8 = arith.muli %7, %c2_i32 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %alloca_2[%9] : memref<4xf32>
        %11 = arith.addi %8, %c1_i32 : i32
        %12 = arith.index_cast %11 : i32 to index
        %13 = memref.load %alloca_2[%12] : memref<4xf32>
        %14 = memref.load %alloca_0[%arg5] : memref<2xf32>
        %15 = memref.load %alloca[%arg5] : memref<2xf32>
        %16 = arith.mulf %10, %14 : f32
        %17 = arith.mulf %13, %15 : f32
        %18 = arith.subf %16, %17 : f32
        memref.store %18, %alloca_1[%9] : memref<4xf32>
        %19 = arith.mulf %13, %14 : f32
        %20 = arith.mulf %10, %15 : f32
        %21 = arith.addf %19, %20 : f32
        memref.store %21, %alloca_1[%12] : memref<4xf32>
      }
      scf.for %arg5 = %c0 to %c4 step %c1 {
        %7 = arith.index_cast %arg5 : index to i32
        %8 = arith.addi %5, %7 : i32
        %9 = arith.index_cast %8 : i32 to index
        %10 = memref.load %alloca_1[%arg5] : memref<4xf32>
        memref.store %10, %arg3[%2, %9] : memref<64x8xf32>
      }
    }
    return
  }
}

