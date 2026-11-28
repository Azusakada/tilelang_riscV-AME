module {
  func.func @tilelang_entry(%arg0: memref<?x4xi64>, %arg1: memref<?x4xi64>, %arg2: i32, %arg3: i32, %arg4: i32, %arg5: i32) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xi64>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x4xi64>
    %c0_0 = arith.constant 0 : index
    %0 = arith.index_cast %dim : index to i32
    %c4_i32 = arith.constant 4 : i32
    %1 = arith.muli %0, %c4_i32 : i32
    %c127_i32 = arith.constant 127 : i32
    %2 = arith.addi %1, %c127_i32 : i32
    %c128_i32 = arith.constant 128 : i32
    %3 = arith.floordivsi %2, %c128_i32 : i32
    %4 = arith.index_cast %3 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg6 = %c0_0 to %4 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      %c0_i32_1 = arith.constant 0 : i32
      %c0_2 = arith.constant 0 : index
      %c128_i32_3 = arith.constant 128 : i32
      %5 = arith.index_cast %c128_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg7 = %c0_2 to %5 step %c1_4 {
        %c0_5 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %6 = arith.index_cast %c1_i32 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg8 = %c0_5 to %6 step %c1_6 {
          %c0_7 = arith.constant 0 : index
          %c1_i32_8 = arith.constant 1 : i32
          %7 = arith.index_cast %c1_i32_8 : i32 to index
          %c1_9 = arith.constant 1 : index
          scf.for %arg9 = %c0_7 to %7 step %c1_9 {
            %c0_10 = arith.constant 0 : index
            %c128_i32_11 = arith.constant 128 : i32
            %8 = arith.index_cast %c128_i32_11 : i32 to index
            %c1_12 = arith.constant 1 : index
            scf.for %arg10 = %c0_10 to %8 step %c1_12 {
              %c0_i64 = arith.constant 0 : i64
              memref.store %c0_i64, %alloca[%arg10] : memref<128xi64>
            }
            %subview = memref.subview %alloca[%arg7] [1] [1] : memref<128xi64> to memref<1xi64, strided<[1], offset: ?>>
            %9 = arith.index_cast %arg6 : index to i32
            %c128_i32_13 = arith.constant 128 : i32
            %10 = arith.muli %9, %c128_i32_13 : i32
            %11 = arith.index_cast %arg7 : index to i32
            %12 = arith.addi %10, %11 : i32
            %13 = arith.index_cast %dim : index to i32
            %c4_i32_14 = arith.constant 4 : i32
            %14 = arith.muli %13, %c4_i32_14 : i32
            %15 = arith.cmpi slt, %12, %14 : i32
            scf.if %15 {
              %c0_i32_15 = arith.constant 0 : i32
              %16 = arith.index_cast %c0_i32_15 : i32 to index
              %17 = arith.index_cast %arg6 : index to i32
              %c128_i32_16 = arith.constant 128 : i32
              %18 = arith.muli %17, %c128_i32_16 : i32
              %19 = arith.index_cast %arg7 : index to i32
              %20 = arith.addi %18, %19 : i32
              %21 = arith.index_cast %20 : i32 to index
              %22 = arith.index_cast %dim : index to i32
              %c4_i32_17 = arith.constant 4 : i32
              %23 = arith.muli %22, %c4_i32_17 : i32
              %24 = arith.index_cast %23 : i32 to index
              %reinterpret_cast = memref.reinterpret_cast %arg0 to offset: [0], sizes: [%24], strides: [1] : memref<?x4xi64> to memref<?xi64>
              %25 = memref.load %reinterpret_cast[%21] : memref<?xi64>
              memref.store %25, %subview[%16] : memref<1xi64, strided<[1], offset: ?>>
              %c0_i32_18 = arith.constant 0 : i32
              %26 = arith.index_cast %c0_i32_18 : i32 to index
              %27 = memref.load %subview[%26] : memref<1xi64, strided<[1], offset: ?>>
              %c0_i64 = arith.constant 0 : i64
              %28 = arith.cmpi slt, %27, %c0_i64 : i64
              %c0_i32_19 = arith.constant 0 : i32
              %29 = arith.index_cast %c0_i32_19 : i32 to index
              %30 = memref.load %subview[%29] : memref<1xi64, strided<[1], offset: ?>>
              %31 = arith.extsi %arg2 : i32 to i64
              %32 = arith.divsi %30, %31 : i64
              %33 = arith.extsi %arg4 : i32 to i64
              %34 = arith.remsi %32, %33 : i64
              %35 = arith.extsi %arg5 : i32 to i64
              %36 = arith.cmpi ne, %34, %35 : i64
              %37 = arith.ori %28, %36 : i1
              scf.if %37 {
                %38 = arith.index_cast %arg6 : index to i32
                %c128_i32_20 = arith.constant 128 : i32
                %39 = arith.muli %38, %c128_i32_20 : i32
                %40 = arith.index_cast %arg7 : index to i32
                %41 = arith.addi %39, %40 : i32
                %42 = arith.index_cast %41 : i32 to index
                %c-1_i64 = arith.constant -1 : i64
                %43 = arith.index_cast %dim : index to i32
                %c4_i32_21 = arith.constant 4 : i32
                %44 = arith.muli %43, %c4_i32_21 : i32
                %45 = arith.index_cast %44 : i32 to index
                %reinterpret_cast_22 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [%45], strides: [1] : memref<?x4xi64> to memref<?xi64>
                memref.store %c-1_i64, %reinterpret_cast_22[%42] : memref<?xi64>
              } else {
                %c0_i32_20 = arith.constant 0 : i32
                %38 = arith.index_cast %c0_i32_20 : i32 to index
                %c0_i32_21 = arith.constant 0 : i32
                %39 = arith.index_cast %c0_i32_21 : i32 to index
                %40 = memref.load %subview[%39] : memref<1xi64, strided<[1], offset: ?>>
                %41 = arith.muli %arg5, %arg2 : i32
                %42 = arith.extsi %41 : i32 to i64
                %43 = arith.subi %40, %42 : i64
                memref.store %43, %subview[%38] : memref<1xi64, strided<[1], offset: ?>>
                %c0_i32_22 = arith.constant 0 : i32
                %44 = arith.index_cast %c0_i32_22 : i32 to index
                %45 = memref.load %subview[%44] : memref<1xi64, strided<[1], offset: ?>>
                %46 = arith.extsi %arg3 : i32 to i64
                %47 = arith.divsi %45, %46 : i64
                %c0_i32_23 = arith.constant 0 : i32
                %48 = arith.index_cast %c0_i32_23 : i32 to index
                %c0_i32_24 = arith.constant 0 : i32
                %49 = arith.index_cast %c0_i32_24 : i32 to index
                %50 = memref.load %subview[%49] : memref<1xi64, strided<[1], offset: ?>>
                %51 = arith.extsi %arg3 : i32 to i64
                %52 = arith.extsi %arg2 : i32 to i64
                %53 = arith.subi %51, %52 : i64
                %54 = arith.muli %47, %53 : i64
                %55 = arith.subi %50, %54 : i64
                memref.store %55, %subview[%48] : memref<1xi64, strided<[1], offset: ?>>
                %56 = arith.index_cast %arg6 : index to i32
                %c128_i32_25 = arith.constant 128 : i32
                %57 = arith.muli %56, %c128_i32_25 : i32
                %58 = arith.index_cast %arg7 : index to i32
                %59 = arith.addi %57, %58 : i32
                %60 = arith.index_cast %59 : i32 to index
                %c0_i32_26 = arith.constant 0 : i32
                %61 = arith.index_cast %c0_i32_26 : i32 to index
                %62 = memref.load %subview[%61] : memref<1xi64, strided<[1], offset: ?>>
                %c0_i64_27 = arith.constant 0 : i64
                %63 = arith.cmpi slt, %62, %c0_i64_27 : i64
                %64 = scf.if %63 -> (i64) {
                  %c-1_i64 = arith.constant -1 : i64
                  scf.yield %c-1_i64 : i64
                } else {
                  %c0_i32_30 = arith.constant 0 : i32
                  %68 = arith.index_cast %c0_i32_30 : i32 to index
                  %69 = memref.load %subview[%68] : memref<1xi64, strided<[1], offset: ?>>
                  scf.yield %69 : i64
                }
                %65 = arith.index_cast %dim : index to i32
                %c4_i32_28 = arith.constant 4 : i32
                %66 = arith.muli %65, %c4_i32_28 : i32
                %67 = arith.index_cast %66 : i32 to index
                %reinterpret_cast_29 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [%67], strides: [1] : memref<?x4xi64> to memref<?xi64>
                memref.store %64, %reinterpret_cast_29[%60] : memref<?xi64>
              }
            }
          }
        }
      }
    }
    return
  }
}
