module {
  func.func @tilelang_entry(%arg0: memref<?x4xi64>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c2 = arith.constant 2 : index
    %c-1_i64 = arith.constant -1 : i64
    %c1_i64 = arith.constant 1 : i64
    %c0_i64 = arith.constant 0 : i64
    %c256_i32 = arith.constant 256 : i32
    %c255_i32 = arith.constant 255 : i32
    %c128_i32 = arith.constant 128 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<2xi64>
    %dim = memref.dim %arg0, %c0 : memref<?x4xi64>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c255_i32 : i32
    scf.for %arg1 = %c0 to %c2 step %c1 {
      %2 = arith.index_cast %arg1 : index to i32
      %3 = arith.muli %2, %c128_i32 : i32
      scf.for %arg2 = %c0 to %c128 step %c1 {
        %4 = arith.index_cast %arg2 : index to i32
        %5 = arith.subi %1, %4 : i32
        %6 = arith.subi %5, %3 : i32
        %7 = arith.floordivsi %6, %c256_i32 : i32
        %8 = arith.index_cast %7 : i32 to index
        scf.for %arg3 = %c0 to %8 step %c1 {
          memref.store %c0_i64, %alloca[%c0] : memref<2xi64>
          %9 = arith.index_cast %arg3 : index to i32
          %10 = arith.muli %9, %c256_i32 : i32
          %11 = arith.addi %10, %3 : i32
          %12 = arith.addi %11, %4 : i32
          %13 = arith.index_cast %12 : i32 to index
          scf.for %arg4 = %c0 to %c4 step %c1 {
            %14 = memref.load %arg0[%13, %arg4] : memref<?x4xi64>
            %15 = arith.cmpi sge, %14, %c0_i64 : i64
            %16 = scf.if %15 -> (i64) {
              %22 = arith.shli %c1_i64, %14 : i64
              scf.yield %22 : i64
            } else {
              scf.yield %c0_i64 : i64
            }
            %17 = memref.load %alloca[%c0] : memref<2xi64>
            %18 = arith.andi %16, %17 : i64
            %19 = arith.ori %17, %16 : i64
            memref.store %19, %alloca[%c0] : memref<2xi64>
            %20 = memref.load %alloca[%c1] : memref<2xi64>
            memref.store %20, %alloca[%c1] : memref<2xi64>
            %21 = arith.cmpi ne, %18, %c0_i64 : i64
            scf.if %21 {
              memref.store %c-1_i64, %arg0[%13, %arg4] : memref<?x4xi64>
            }
          }
        }
      }
    }
    return
  }
}

