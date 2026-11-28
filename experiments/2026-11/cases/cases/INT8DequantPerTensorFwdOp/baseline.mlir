module {
  func.func @tilelang_entry(%arg0: memref<257xi8>, %arg1: memref<1xf32>, %arg2: memref<257xf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<8xf16>
    %alloca_0 = memref.alloca() : memref<8xi8>
    %alloca_1 = memref.alloca() : memref<32xf32>
    %alloca_2 = memref.alloca() : memref<256xf16>
    %c0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_3 = arith.constant 0 : i32
      %cst = arith.constant 0.000000e+00 : f16
      linalg.fill ins(%cst : f16) outs(%alloca_2 : memref<256xf16>)
      %c0_4 = arith.constant 0 : index
      %c32_i32 = arith.constant 32 : i32
      %1 = arith.index_cast %c32_i32 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg4 = %c0_4 to %1 step %c1_5 {
        %cst_9 = arith.constant 0.000000e+00 : f32
        memref.store %cst_9, %alloca_1[%arg4] : memref<32xf32>
      }
      %c0_6 = arith.constant 0 : index
      %c32_i32_7 = arith.constant 32 : i32
      %2 = arith.index_cast %c32_i32_7 : i32 to index
      %c1_8 = arith.constant 1 : index
      scf.for %arg4 = %c0_6 to %2 step %c1_8 {
        %subview = memref.subview %alloca_1[%arg4] [1] [1] : memref<32xf32> to memref<1xf32, strided<[1], offset: ?>>
        %c0_9 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %3 = arith.index_cast %c1_i32 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg5 = %c0_9 to %3 step %c1_10 {
          %c0_11 = arith.constant 0 : index
          %c1_i32_12 = arith.constant 1 : i32
          %4 = arith.index_cast %c1_i32_12 : i32 to index
          %c1_13 = arith.constant 1 : index
          scf.for %arg6 = %c0_11 to %4 step %c1_13 {
            %c0_i32_14 = arith.constant 0 : i32
            %5 = arith.index_cast %c0_i32_14 : i32 to index
            %c0_i32_15 = arith.constant 0 : i32
            %6 = arith.index_cast %c0_i32_15 : i32 to index
            %7 = memref.load %arg1[%6] : memref<1xf32>
            memref.store %7, %subview[%5] : memref<1xf32, strided<[1], offset: ?>>
            %8 = arith.index_cast %arg3 : index to i32
            %c1_i32_16 = arith.constant 1 : i32
            %9 = arith.cmpi slt, %8, %c1_i32_16 : i32
            scf.if %9 {
              %c0_i32_17 = arith.constant 0 : i32
              %10 = arith.index_cast %c0_i32_17 : i32 to index
              %c1_i32_18 = arith.constant 1 : i32
              %11 = arith.index_cast %c1_i32_18 : i32 to index
              %c1_19 = arith.constant 1 : index
              %12 = arith.addi %10, %11 : index
              scf.for %arg7 = %10 to %12 step %c1_19 {
                %c0_i32_26 = arith.constant 0 : i32
                %19 = arith.index_cast %c0_i32_26 : i32 to index
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.index_cast %c8_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                %21 = arith.addi %19, %20 : index
                scf.for %arg8 = %19 to %21 step %c1_27 {
                  %22 = arith.index_cast %arg3 : index to i32
                  %c256_i32 = arith.constant 256 : i32
                  %23 = arith.muli %22, %c256_i32 : i32
                  %24 = arith.index_cast %arg4 : index to i32
                  %c8_i32_28 = arith.constant 8 : i32
                  %25 = arith.muli %24, %c8_i32_28 : i32
                  %26 = arith.addi %23, %25 : i32
                  %27 = arith.index_cast %arg8 : index to i32
                  %28 = arith.addi %26, %27 : i32
                  %29 = arith.index_cast %28 : i32 to index
                  %30 = memref.load %arg0[%29] : memref<257xi8>
                  memref.store %30, %alloca_0[%arg8] : memref<8xi8>
                }
              }
              %c0_i32_20 = arith.constant 0 : i32
              %13 = arith.index_cast %c0_i32_20 : i32 to index
              %c1_i32_21 = arith.constant 1 : i32
              %14 = arith.index_cast %c1_i32_21 : i32 to index
              %c1_22 = arith.constant 1 : index
              %15 = arith.addi %13, %14 : index
              scf.for %arg7 = %13 to %15 step %c1_22 {
                %c0_i32_26 = arith.constant 0 : i32
                %19 = arith.index_cast %c0_i32_26 : i32 to index
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.index_cast %c8_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                %21 = arith.addi %19, %20 : index
                scf.for %arg8 = %19 to %21 step %c1_27 {
                  %22 = memref.load %alloca_0[%arg8] : memref<8xi8>
                  %23 = arith.extsi %22 : i8 to i32
                  %c1258291328_i32 = arith.constant 1258291328 : i32
                  %24 = arith.addi %23, %c1258291328_i32 : i32
                  %25 = arith.bitcast %24 : i32 to f32
                  %cst_28 = arith.constant 0x4B000080 : f32
                  %26 = arith.subf %25, %cst_28 : f32
                  %c0_i32_29 = arith.constant 0 : i32
                  %27 = arith.index_cast %c0_i32_29 : i32 to index
                  %28 = memref.load %subview[%27] : memref<1xf32, strided<[1], offset: ?>>
                  %29 = arith.mulf %26, %28 : f32
                  %30 = arith.truncf %29 : f32 to f16
                  memref.store %30, %alloca[%arg8] : memref<8xf16>
                }
              }
              %c0_i32_23 = arith.constant 0 : i32
              %16 = arith.index_cast %c0_i32_23 : i32 to index
              %c1_i32_24 = arith.constant 1 : i32
              %17 = arith.index_cast %c1_i32_24 : i32 to index
              %c1_25 = arith.constant 1 : index
              %18 = arith.addi %16, %17 : index
              scf.for %arg7 = %16 to %18 step %c1_25 {
                %c0_i32_26 = arith.constant 0 : i32
                %19 = arith.index_cast %c0_i32_26 : i32 to index
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.index_cast %c8_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                %21 = arith.addi %19, %20 : index
                scf.for %arg8 = %19 to %21 step %c1_27 {
                  %22 = arith.index_cast %arg3 : index to i32
                  %c256_i32 = arith.constant 256 : i32
                  %23 = arith.muli %22, %c256_i32 : i32
                  %24 = arith.index_cast %arg4 : index to i32
                  %c8_i32_28 = arith.constant 8 : i32
                  %25 = arith.muli %24, %c8_i32_28 : i32
                  %26 = arith.addi %23, %25 : i32
                  %27 = arith.index_cast %arg8 : index to i32
                  %28 = arith.addi %26, %27 : i32
                  %29 = arith.index_cast %28 : i32 to index
                  %30 = memref.load %alloca[%arg8] : memref<8xf16>
                  memref.store %30, %arg2[%29] : memref<257xf16>
                }
              }
            } else {
              %c0_i32_17 = arith.constant 0 : i32
              %10 = arith.index_cast %c0_i32_17 : i32 to index
              %c1_i32_18 = arith.constant 1 : i32
              %11 = arith.index_cast %c1_i32_18 : i32 to index
              %c1_19 = arith.constant 1 : index
              %12 = arith.addi %10, %11 : index
              scf.for %arg7 = %10 to %12 step %c1_19 {
                %c0_i32_26 = arith.constant 0 : i32
                %19 = arith.index_cast %c0_i32_26 : i32 to index
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.index_cast %c8_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                %21 = arith.addi %19, %20 : index
                scf.for %arg8 = %19 to %21 step %c1_27 {
                  %c256_i32 = arith.constant 256 : i32
                  %22 = arith.index_cast %c256_i32 : i32 to index
                  %23 = memref.load %arg0[%22] : memref<257xi8>
                  memref.store %23, %alloca_0[%arg8] : memref<8xi8>
                }
              }
              %c0_i32_20 = arith.constant 0 : i32
              %13 = arith.index_cast %c0_i32_20 : i32 to index
              %c1_i32_21 = arith.constant 1 : i32
              %14 = arith.index_cast %c1_i32_21 : i32 to index
              %c1_22 = arith.constant 1 : index
              %15 = arith.addi %13, %14 : index
              scf.for %arg7 = %13 to %15 step %c1_22 {
                %c0_i32_26 = arith.constant 0 : i32
                %19 = arith.index_cast %c0_i32_26 : i32 to index
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.index_cast %c8_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                %21 = arith.addi %19, %20 : index
                scf.for %arg8 = %19 to %21 step %c1_27 {
                  %22 = memref.load %alloca_0[%arg8] : memref<8xi8>
                  %23 = arith.extsi %22 : i8 to i32
                  %c1258291328_i32 = arith.constant 1258291328 : i32
                  %24 = arith.addi %23, %c1258291328_i32 : i32
                  %25 = arith.bitcast %24 : i32 to f32
                  %cst_28 = arith.constant 0x4B000080 : f32
                  %26 = arith.subf %25, %cst_28 : f32
                  %c0_i32_29 = arith.constant 0 : i32
                  %27 = arith.index_cast %c0_i32_29 : i32 to index
                  %28 = memref.load %subview[%27] : memref<1xf32, strided<[1], offset: ?>>
                  %29 = arith.mulf %26, %28 : f32
                  %30 = arith.truncf %29 : f32 to f16
                  memref.store %30, %alloca[%arg8] : memref<8xf16>
                }
              }
              %c0_i32_23 = arith.constant 0 : i32
              %16 = arith.index_cast %c0_i32_23 : i32 to index
              %c1_i32_24 = arith.constant 1 : i32
              %17 = arith.index_cast %c1_i32_24 : i32 to index
              %c1_25 = arith.constant 1 : index
              %18 = arith.addi %16, %17 : index
              scf.for %arg7 = %16 to %18 step %c1_25 {
                %c0_i32_26 = arith.constant 0 : i32
                %19 = arith.index_cast %c0_i32_26 : i32 to index
                %c8_i32 = arith.constant 8 : i32
                %20 = arith.index_cast %c8_i32 : i32 to index
                %c1_27 = arith.constant 1 : index
                %21 = arith.addi %19, %20 : index
                scf.for %arg8 = %19 to %21 step %c1_27 {
                  %22 = arith.index_cast %arg3 : index to i32
                  %c256_i32 = arith.constant 256 : i32
                  %23 = arith.muli %22, %c256_i32 : i32
                  %24 = arith.index_cast %arg4 : index to i32
                  %c8_i32_28 = arith.constant 8 : i32
                  %25 = arith.muli %24, %c8_i32_28 : i32
                  %26 = arith.addi %23, %25 : i32
                  %27 = arith.index_cast %arg8 : index to i32
                  %28 = arith.addi %26, %27 : i32
                  %c257_i32 = arith.constant 257 : i32
                  %29 = arith.cmpi slt, %28, %c257_i32 : i32
                  scf.if %29 {
                    %30 = arith.index_cast %arg3 : index to i32
                    %c256_i32_29 = arith.constant 256 : i32
                    %31 = arith.muli %30, %c256_i32_29 : i32
                    %32 = arith.index_cast %arg4 : index to i32
                    %c8_i32_30 = arith.constant 8 : i32
                    %33 = arith.muli %32, %c8_i32_30 : i32
                    %34 = arith.addi %31, %33 : i32
                    %35 = arith.index_cast %arg8 : index to i32
                    %36 = arith.addi %34, %35 : i32
                    %37 = arith.index_cast %36 : i32 to index
                    %38 = memref.load %alloca[%arg8] : memref<8xf16>
                    memref.store %38, %arg2[%37] : memref<257xf16>
                  }
                }
              }
            }
          }
        }
      }
    }
    return
  }
}
