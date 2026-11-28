module {
  func.func @tilelang_entry(%arg0: memref<?x4xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<2xi64>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x4xi64>
    %c0_0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg1 = %c0_0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_1 = arith.constant 0 : i32
      %c0_2 = arith.constant 0 : index
      %c128_i32 = arith.constant 128 : i32
      %1 = arith.index_cast %c128_i32 : i32 to index
      %c1_3 = arith.constant 1 : index
      scf.for %arg2 = %c0_2 to %1 step %c1_3 {
        %c0_4 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32 : i32 to index
        %c1_5 = arith.constant 1 : index
        scf.for %arg3 = %c0_4 to %2 step %c1_5 {
          %c0_6 = arith.constant 0 : index
          %c1_i32_7 = arith.constant 1 : i32
          %3 = arith.index_cast %c1_i32_7 : i32 to index
          %c1_8 = arith.constant 1 : index
          scf.for %arg4 = %c0_6 to %3 step %c1_8 {
            %c0_i32_9 = arith.constant 0 : i32
            %4 = arith.index_cast %c0_i32_9 : i32 to index
            %5 = arith.index_cast %dim : index to i32
            %c255_i32 = arith.constant 255 : i32
            %6 = arith.addi %5, %c255_i32 : i32
            %7 = arith.index_cast %arg2 : index to i32
            %8 = arith.subi %6, %7 : i32
            %9 = arith.index_cast %arg1 : index to i32
            %c128_i32_10 = arith.constant 128 : i32
            %10 = arith.muli %9, %c128_i32_10 : i32
            %11 = arith.subi %8, %10 : i32
            %c256_i32 = arith.constant 256 : i32
            %12 = arith.floordivsi %11, %c256_i32 : i32
            %13 = arith.index_cast %12 : i32 to index
            %c1_11 = arith.constant 1 : index
            %14 = arith.addi %4, %13 : index
            scf.for %arg5 = %4 to %14 step %c1_11 {
              %c0_i32_12 = arith.constant 0 : i32
              %15 = arith.index_cast %c0_i32_12 : i32 to index
              %c1_i32_13 = arith.constant 1 : i32
              %16 = arith.index_cast %c1_i32_13 : i32 to index
              %c1_14 = arith.constant 1 : index
              %17 = arith.addi %15, %16 : index
              scf.for %arg6 = %15 to %17 step %c1_14 {
                %c0_i32_17 = arith.constant 0 : i32
                %21 = arith.index_cast %c0_i32_17 : i32 to index
                %c0_i64 = arith.constant 0 : i64
                memref.store %c0_i64, %alloca[%21] : memref<2xi64>
              }
              %c0_i32_15 = arith.constant 0 : i32
              %18 = arith.index_cast %c0_i32_15 : i32 to index
              %c4_i32 = arith.constant 4 : i32
              %19 = arith.index_cast %c4_i32 : i32 to index
              %c1_16 = arith.constant 1 : index
              %20 = arith.addi %18, %19 : index
              scf.for %arg6 = %18 to %20 step %c1_16 {
                %21 = arith.index_cast %arg5 : index to i32
                %c256_i32_17 = arith.constant 256 : i32
                %22 = arith.muli %21, %c256_i32_17 : i32
                %23 = arith.index_cast %arg1 : index to i32
                %c128_i32_18 = arith.constant 128 : i32
                %24 = arith.muli %23, %c128_i32_18 : i32
                %25 = arith.addi %22, %24 : i32
                %26 = arith.index_cast %arg2 : index to i32
                %27 = arith.addi %25, %26 : i32
                %28 = arith.index_cast %27 : i32 to index
                %29 = memref.load %arg0[%28, %arg6] : memref<?x4xi64>
                %c0_i64 = arith.constant 0 : i64
                %30 = arith.cmpi sle, %c0_i64, %29 : i64
                %31 = scf.if %30 -> (i64) {
                  %c1_i64 = arith.constant 1 : i64
                  %48 = arith.shli %c1_i64, %29 : i64
                  scf.yield %48 : i64
                } else {
                  %c0_i64_28 = arith.constant 0 : i64
                  scf.yield %c0_i64_28 : i64
                }
                %c0_i32_19 = arith.constant 0 : i32
                %32 = arith.index_cast %c0_i32_19 : i32 to index
                %33 = memref.load %alloca[%32] : memref<2xi64>
                %34 = arith.andi %31, %33 : i64
                %c0_i64_20 = arith.constant 0 : i64
                %c1_i32_21 = arith.constant 1 : i32
                %35 = arith.index_cast %c1_i32_21 : i32 to index
                %36 = memref.load %alloca[%35] : memref<2xi64>
                %37 = arith.andi %c0_i64_20, %36 : i64
                %38 = arith.ori %34, %37 : i64
                %c0_i32_22 = arith.constant 0 : i32
                %39 = arith.index_cast %c0_i32_22 : i32 to index
                %c0_i32_23 = arith.constant 0 : i32
                %40 = arith.index_cast %c0_i32_23 : i32 to index
                %41 = memref.load %alloca[%40] : memref<2xi64>
                %42 = arith.ori %41, %31 : i64
                memref.store %42, %alloca[%39] : memref<2xi64>
                %c1_i32_24 = arith.constant 1 : i32
                %43 = arith.index_cast %c1_i32_24 : i32 to index
                %c1_i32_25 = arith.constant 1 : i32
                %44 = arith.index_cast %c1_i32_25 : i32 to index
                %45 = memref.load %alloca[%44] : memref<2xi64>
                %c0_i64_26 = arith.constant 0 : i64
                %46 = arith.ori %45, %c0_i64_26 : i64
                memref.store %46, %alloca[%43] : memref<2xi64>
                %c0_i64_27 = arith.constant 0 : i64
                %47 = arith.cmpi ne, %38, %c0_i64_27 : i64
                scf.if %47 {
                  %48 = arith.index_cast %arg5 : index to i32
                  %c256_i32_28 = arith.constant 256 : i32
                  %49 = arith.muli %48, %c256_i32_28 : i32
                  %50 = arith.index_cast %arg1 : index to i32
                  %c128_i32_29 = arith.constant 128 : i32
                  %51 = arith.muli %50, %c128_i32_29 : i32
                  %52 = arith.addi %49, %51 : i32
                  %53 = arith.index_cast %arg2 : index to i32
                  %54 = arith.addi %52, %53 : i32
                  %55 = arith.index_cast %54 : i32 to index
                  %c-1_i64 = arith.constant -1 : i64
                  memref.store %c-1_i64, %arg0[%55, %arg6] : memref<?x4xi64>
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
