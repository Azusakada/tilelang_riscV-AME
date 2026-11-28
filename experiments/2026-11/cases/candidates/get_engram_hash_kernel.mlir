module {
  func.func @tilelang_entry(%arg0: memref<?x3xi32>, %arg1: memref<2x3xi64>, %arg2: memref<2x2x8xi32>, %arg3: memref<2x16xi32>, %arg4: memref<2x?x16xi32>) attributes {llvm.emit_c_interface} {
    %c16 = arith.constant 16 : index
    %c8 = arith.constant 8 : index
    %c3 = arith.constant 3 : index
    %c32 = arith.constant 32 : index
    %c2 = arith.constant 2 : index
    %c8_i32 = arith.constant 8 : i32
    %c0_i64 = arith.constant 0 : i64
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c32_i32 = arith.constant 32 : i32
    %c31_i32 = arith.constant 31 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<32xi64>
    %alloca_0 = memref.alloca() : memref<16xi32>
    %alloca_1 = memref.alloca() : memref<16xi32>
    %alloca_2 = memref.alloca() : memref<2x8xi32>
    %alloca_3 = memref.alloca() : memref<3xi64>
    %alloca_4 = memref.alloca() : memref<3xi32>
    %dim = memref.dim %arg0, %c0 : memref<?x3xi32>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c31_i32 : i32
    %2 = arith.floordivsi %1, %c32_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    scf.for %arg5 = %c0 to %c2 step %c1 {
      scf.for %arg6 = %c0 to %3 step %c1 {
        %4 = arith.index_cast %arg6 : index to i32
        %5 = arith.muli %4, %c32_i32 : i32
        scf.for %arg7 = %c0 to %c32 step %c1 {
          scf.for %arg8 = %c0 to %c32 step %c1 {
            memref.store %c0_i64, %alloca[%arg8] : memref<32xi64>
          }
          %subview = memref.subview %alloca[%arg7] [1] [1] : memref<32xi64> to memref<1xi64, strided<[1], offset: ?>>
          %6 = arith.index_cast %arg7 : index to i32
          %7 = arith.addi %5, %6 : i32
          %8 = arith.cmpi sgt, %0, %7 : i32
          scf.if %8 {
            scf.for %arg8 = %c0 to %c3 step %c1 {
              %11 = memref.load %arg1[%arg5, %arg8] : memref<2x3xi64>
              memref.store %11, %alloca_3[%arg8] : memref<3xi64>
            }
            scf.for %arg8 = %c0 to %c2 step %c1 {
              scf.for %arg9 = %c0 to %c8 step %c1 {
                %11 = memref.load %arg2[%arg5, %arg8, %arg9] : memref<2x2x8xi32>
                memref.store %11, %alloca_2[%arg8, %arg9] : memref<2x8xi32>
              }
            }
            scf.for %arg8 = %c0 to %c16 step %c1 {
              %11 = memref.load %arg3[%arg5, %arg8] : memref<2x16xi32>
              memref.store %11, %alloca_1[%arg8] : memref<16xi32>
            }
            %9 = arith.index_cast %7 : i32 to index
            scf.for %arg8 = %c0 to %c3 step %c1 {
              %11 = arith.cmpi slt, %9, %dim : index
              %12 = scf.if %11 -> (i32) {
                %13 = memref.load %arg0[%9, %arg8] : memref<?x3xi32>
                scf.yield %13 : i32
              } else {
                scf.yield %c0_i32 : i32
              }
              memref.store %12, %alloca_4[%arg8] : memref<3xi32>
            }
            memref.store %c0_i64, %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
            scf.for %arg8 = %c0 to %c3 step %c1 {
              %11 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
              %12 = memref.load %alloca_4[%arg8] : memref<3xi32>
              %13 = arith.extsi %12 : i32 to i64
              %14 = memref.load %alloca_3[%arg8] : memref<3xi64>
              %15 = arith.muli %13, %14 : i64
              %16 = arith.xori %11, %15 : i64
              memref.store %16, %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
              %17 = arith.index_cast %arg8 : index to i32
              %18 = arith.cmpi sgt, %17, %c0_i32 : i32
              scf.if %18 {
                %19 = arith.muli %17, %c8_i32 : i32
                %20 = arith.subi %17, %c1_i32 : i32
                %21 = arith.index_cast %20 : i32 to index
                scf.for %arg9 = %c0 to %c8 step %c1 {
                  %22 = arith.index_cast %arg9 : index to i32
                  %23 = arith.addi %19, %22 : i32
                  %24 = arith.subi %23, %c8_i32 : i32
                  %25 = arith.index_cast %24 : i32 to index
                  %26 = memref.load %subview[%c0] : memref<1xi64, strided<[1], offset: ?>>
                  %27 = memref.load %alloca_2[%21, %arg9] : memref<2x8xi32>
                  %28 = arith.extsi %27 : i32 to i64
                  %29 = arith.floordivsi %26, %28 : i64
                  %30 = arith.muli %29, %28 : i64
                  %31 = arith.subi %26, %30 : i64
                  %32 = memref.load %alloca_1[%25] : memref<16xi32>
                  %33 = arith.extsi %32 : i32 to i64
                  %34 = arith.addi %31, %33 : i64
                  %35 = arith.trunci %34 : i64 to i32
                  memref.store %35, %alloca_0[%25] : memref<16xi32>
                }
              }
            }
            %10 = arith.cmpi slt, %9, %dim : index
            scf.for %arg8 = %c0 to %c16 step %c1 {
              scf.if %10 {
                %11 = memref.load %alloca_0[%arg8] : memref<16xi32>
                memref.store %11, %arg4[%arg5, %9, %arg8] : memref<2x?x16xi32>
              }
            }
          }
        }
      }
    }
    return
  }
}

