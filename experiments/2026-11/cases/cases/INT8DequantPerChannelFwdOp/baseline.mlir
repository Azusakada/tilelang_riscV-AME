module {
  func.func @tilelang_entry(%arg0: memref<25xi8>, %arg1: memref<5xf32>, %arg2: memref<25xf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<8xf16>
    %alloca_0 = memref.alloca() : memref<8xi8>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0_i32_2 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c32_i32 = arith.constant 32 : i32
    %0 = arith.index_cast %c32_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_3 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg4 = %c0_3 to %1 step %c1_4 {
        %c0_5 = arith.constant 0 : index
        %c1_i32_6 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_6 : i32 to index
        %c1_7 = arith.constant 1 : index
        scf.for %arg5 = %c0_5 to %2 step %c1_7 {
          %c0_i32_8 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_8 : i32 to index
          %c1_i32_9 = arith.constant 1 : i32
          %4 = arith.index_cast %c1_i32_9 : i32 to index
          %c1_10 = arith.constant 1 : index
          %5 = arith.addi %3, %4 : index
          scf.for %arg6 = %3 to %5 step %c1_10 {
            %c0_i32_11 = arith.constant 0 : i32
            %6 = arith.index_cast %c0_i32_11 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %7 = arith.index_cast %c8_i32 : i32 to index
            %c1_12 = arith.constant 1 : index
            %8 = arith.addi %6, %7 : index
            scf.for %arg7 = %6 to %8 step %c1_12 {
              %9 = arith.index_cast %arg3 : index to i32
              %c8_i32_13 = arith.constant 8 : i32
              %10 = arith.muli %9, %c8_i32_13 : i32
              %11 = arith.index_cast %arg7 : index to i32
              %12 = arith.addi %10, %11 : i32
              %c25_i32 = arith.constant 25 : i32
              %13 = arith.cmpi slt, %12, %c25_i32 : i32
              scf.if %13 {
                %14 = arith.index_cast %arg3 : index to i32
                %c8_i32_14 = arith.constant 8 : i32
                %15 = arith.muli %14, %c8_i32_14 : i32
                %16 = arith.index_cast %arg7 : index to i32
                %17 = arith.addi %15, %16 : i32
                %18 = arith.index_cast %17 : i32 to index
                %19 = arith.index_cast %arg3 : index to i32
                %c8_i32_15 = arith.constant 8 : i32
                %20 = arith.muli %19, %c8_i32_15 : i32
                %21 = arith.index_cast %arg7 : index to i32
                %22 = arith.addi %20, %21 : i32
                %23 = arith.index_cast %22 : i32 to index
                %24 = memref.load %arg0[%23] : memref<25xi8>
                %25 = arith.sitofp %24 : i8 to f32
                %26 = arith.index_cast %arg3 : index to i32
                %c8_i32_16 = arith.constant 8 : i32
                %27 = arith.muli %26, %c8_i32_16 : i32
                %28 = arith.index_cast %arg7 : index to i32
                %29 = arith.addi %27, %28 : i32
                %c5_i32 = arith.constant 5 : i32
                %30 = arith.floordivsi %29, %c5_i32 : i32
                %31 = arith.index_cast %30 : i32 to index
                %32 = memref.load %arg1[%31] : memref<5xf32>
                %33 = arith.mulf %25, %32 : f32
                %34 = arith.truncf %33 : f32 to f16
                memref.store %34, %arg2[%18] : memref<25xf16>
              }
            }
          }
        }
      }
    }
    return
  }
}
