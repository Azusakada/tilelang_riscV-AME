module {
  func.func @tilelang_entry(%arg0: memref<?x4xi64>, %arg1: memref<?x4xi64>, %arg2: i32, %arg3: i32, %arg4: i32, %arg5: i32) attributes {llvm.emit_c_interface} {
    %c128 = arith.constant 128 : index
    %c-1_i64 = arith.constant -1 : i64
    %c0_i64 = arith.constant 0 : i64
    %c1 = arith.constant 1 : index
    %c128_i32 = arith.constant 128 : i32
    %c127_i32 = arith.constant 127 : i32
    %c4_i32 = arith.constant 4 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<128xi64>
    %dim = memref.dim %arg0, %c0 : memref<?x4xi64>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.muli %0, %c4_i32 : i32
    %2 = arith.addi %1, %c127_i32 : i32
    %3 = arith.floordivsi %2, %c128_i32 : i32
    %4 = arith.index_cast %3 : i32 to index
    scf.for %arg6 = %c0 to %4 step %c1 {
      %5 = arith.index_cast %arg6 : index to i32
      %6 = arith.muli %5, %c128_i32 : i32
      scf.for %arg7 = %c0 to %c128 step %c1 {
        scf.for %arg8 = %c0 to %c128 step %c1 {
          memref.store %c0_i64, %alloca[%arg8] : memref<128xi64>
        }
        %subview = memref.subview %alloca[%arg7] [1] [1] : memref<128xi64> to memref<1xi64, strided<[1], offset: ?>>
        %7 = arith.index_cast %arg7 : index to i32
        %8 = arith.addi %6, %7 : i32
        %9 = arith.cmpi slt, %8, %1 : i32
        scf.if %9 {
          %10 = arith.index_cast %8 : i32 to index
          %11 = arith.index_cast %1 : i32 to index
          %reinterpret_cast = memref.reinterpret_cast %arg0 to offset: [0], sizes: [%11], strides: [1] : memref<?x4xi64> to memref<?xi64>
          %12 = memref.load %reinterpret_cast[%10] : memref<?xi64>
          memref.store %12, %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
          %13 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
          %14 = arith.cmpi slt, %13, %c0_i64 : i64
          %15 = arith.extsi %arg2 : i32 to i64
          %16 = arith.divsi %13, %15 : i64
          %17 = arith.extsi %arg4 : i32 to i64
          %18 = arith.remsi %16, %17 : i64
          %19 = arith.extsi %arg5 : i32 to i64
          %20 = arith.cmpi ne, %18, %19 : i64
          %21 = arith.ori %14, %20 : i1
          scf.if %21 {
            %reinterpret_cast_0 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [%11], strides: [1] : memref<?x4xi64> to memref<?xi64>
            memref.store %c-1_i64, %reinterpret_cast_0[%10] : memref<?xi64>
          } else {
            %22 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
            %23 = arith.muli %arg5, %arg2 : i32
            %24 = arith.extsi %23 : i32 to i64
            %25 = arith.subi %22, %24 : i64
            memref.store %25, %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
            %26 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
            %27 = arith.extsi %arg3 : i32 to i64
            %28 = arith.divsi %26, %27 : i64
            %29 = arith.subi %27, %15 : i64
            %30 = arith.muli %28, %29 : i64
            %31 = arith.subi %26, %30 : i64
            memref.store %31, %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
            %32 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
            %33 = arith.cmpi slt, %32, %c0_i64 : i64
            %34 = scf.if %33 -> (i64) {
              scf.yield %c-1_i64 : i64
            } else {
              %35 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
              scf.yield %35 : i64
            }
            %reinterpret_cast_0 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [%11], strides: [1] : memref<?x4xi64> to memref<?xi64>
            memref.store %34, %reinterpret_cast_0[%10] : memref<?xi64>
          }
        }
      }
    }
    return
  }
}

