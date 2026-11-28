module {
  func.func @tilelang_entry(%arg0: memref<25xi8>, %arg1: memref<5xf32>, %arg2: memref<25xf16>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<56xf32>
    %alloca_0 = memref.alloca() : memref<256xf16>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0_i32_2 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f16
    linalg.fill ins(%cst : f16) outs(%alloca_0 : memref<256xf16>)
    %cst_3 = arith.constant 0.000000e+00 : f32
    linalg.fill ins(%cst_3 : f32) outs(%alloca : memref<56xf32>)
    %c0 = arith.constant 0 : index
    %c32_i32 = arith.constant 32 : i32
    %0 = arith.index_cast %c32_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %0 step %c1 {
      %c0_4 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_5 = arith.constant 1 : index
      scf.for %arg4 = %c0_4 to %1 step %c1_5 {
        %c0_6 = arith.constant 0 : index
        %c1_i32_7 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_7 : i32 to index
        %c1_8 = arith.constant 1 : index
        scf.for %arg5 = %c0_6 to %2 step %c1_8 {
          %c0_i32_9 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_9 : i32 to index
          %c1_i32_10 = arith.constant 1 : i32
          %4 = arith.index_cast %c1_i32_10 : i32 to index
          %c1_11 = arith.constant 1 : index
          %5 = arith.addi %3, %4 : index
          scf.for %arg6 = %3 to %5 step %c1_11 {
            %c0_i32_12 = arith.constant 0 : i32
            %6 = arith.index_cast %c0_i32_12 : i32 to index
            %c8_i32 = arith.constant 8 : i32
            %7 = arith.index_cast %c8_i32 : i32 to index
            %c1_13 = arith.constant 1 : index
            %8 = arith.addi %6, %7 : index
            scf.for %arg7 = %6 to %8 step %c1_13 {
              %9 = arith.index_cast %arg3 : index to i32
              %c8_i32_14 = arith.constant 8 : i32
              %10 = arith.muli %9, %c8_i32_14 : i32
              %11 = arith.index_cast %arg7 : index to i32
              %12 = arith.addi %10, %11 : i32
              %c25_i32 = arith.constant 25 : i32
              %13 = arith.cmpi slt, %12, %c25_i32 : i32
              scf.if %13 {
                %14 = arith.index_cast %arg3 : index to i32
                %c8_i32_15 = arith.constant 8 : i32
                %15 = arith.muli %14, %c8_i32_15 : i32
                %16 = arith.index_cast %arg7 : index to i32
                %17 = arith.addi %15, %16 : i32
                %18 = arith.index_cast %17 : i32 to index
                %19 = arith.index_cast %arg3 : index to i32
                %c8_i32_16 = arith.constant 8 : i32
                %20 = arith.muli %19, %c8_i32_16 : i32
                %21 = arith.index_cast %arg7 : index to i32
                %22 = arith.addi %20, %21 : i32
                %23 = arith.index_cast %22 : i32 to index
                %24 = memref.load %arg0[%23] : memref<25xi8>
                %25 = arith.extsi %24 : i8 to i32
                %c1258291328_i32 = arith.constant 1258291328 : i32
                %26 = arith.addi %25, %c1258291328_i32 : i32
                %27 = arith.bitcast %26 : i32 to f32
                %cst_17 = arith.constant 0x4B000080 : f32
                %28 = arith.subf %27, %cst_17 : f32
                %29 = arith.index_cast %arg3 : index to i32
                %c8_i32_18 = arith.constant 8 : i32
                %30 = arith.muli %29, %c8_i32_18 : i32
                %31 = arith.index_cast %arg7 : index to i32
                %32 = arith.addi %30, %31 : i32
                %c5_i32 = arith.constant 5 : i32
                %33 = arith.floordivsi %32, %c5_i32 : i32
                %34 = arith.index_cast %33 : i32 to index
                %35 = memref.load %arg1[%34] : memref<5xf32>
                %36 = arith.mulf %28, %35 : f32
                %37 = arith.truncf %36 : f32 to f16
                memref.store %37, %arg2[%18] : memref<25xf16>
              }
            }
          }
        }
      }
    }
    return
  }
}
