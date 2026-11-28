module {
  func.func @tilelang_entry(%arg0: memref<64x8xf32>, %arg1: memref<64x4xf32>, %arg2: memref<64x4xf32>, %arg3: memref<64x8xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_0 = memref.alloca() : memref<2xf32>
    %alloca_1 = memref.alloca() : memref<4xf32>
    %alloca_2 = memref.alloca() : memref<4xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c128_i32 = arith.constant 128 : i32
    %0 = arith.index_cast %c128_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg4 = %c0 to %0 step %c1 {
      %c0_5 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32 : i32 to index
      %c1_6 = arith.constant 1 : index
      scf.for %arg5 = %c0_5 to %1 step %c1_6 {
        %c0_7 = arith.constant 0 : index
        %c1_i32_8 = arith.constant 1 : i32
        %2 = arith.index_cast %c1_i32_8 : i32 to index
        %c1_9 = arith.constant 1 : index
        scf.for %arg6 = %c0_7 to %2 step %c1_9 {
          %c0_i32_10 = arith.constant 0 : i32
          %3 = arith.index_cast %c0_i32_10 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %4 = arith.index_cast %c4_i32 : i32 to index
          %c1_11 = arith.constant 1 : index
          %5 = arith.addi %3, %4 : index
          scf.for %arg7 = %3 to %5 step %c1_11 {
            %18 = arith.index_cast %arg4 : index to i32
            %c2_i32_23 = arith.constant 2 : i32
            %19 = arith.floordivsi %18, %c2_i32_23 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = arith.index_cast %arg4 : index to i32
            %c2_i32_24 = arith.constant 2 : i32
            %22 = arith.floordivsi %21, %c2_i32_24 : i32
            %23 = arith.muli %22, %c2_i32_24 : i32
            %24 = arith.subi %21, %23 : i32
            %c4_i32_25 = arith.constant 4 : i32
            %25 = arith.muli %24, %c4_i32_25 : i32
            %26 = arith.index_cast %arg7 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %29 = memref.load %arg0[%20, %28] : memref<64x8xf32>
            memref.store %29, %alloca_2[%arg7] : memref<4xf32>
          }
          %c0_i32_12 = arith.constant 0 : i32
          %6 = arith.index_cast %c0_i32_12 : i32 to index
          %c2_i32 = arith.constant 2 : i32
          %7 = arith.index_cast %c2_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %8 = arith.addi %6, %7 : index
          scf.for %arg7 = %6 to %8 step %c1_13 {
            %18 = arith.index_cast %arg4 : index to i32
            %c2_i32_23 = arith.constant 2 : i32
            %19 = arith.floordivsi %18, %c2_i32_23 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = arith.index_cast %arg4 : index to i32
            %c2_i32_24 = arith.constant 2 : i32
            %22 = arith.floordivsi %21, %c2_i32_24 : i32
            %23 = arith.muli %22, %c2_i32_24 : i32
            %24 = arith.subi %21, %23 : i32
            %c2_i32_25 = arith.constant 2 : i32
            %25 = arith.muli %24, %c2_i32_25 : i32
            %26 = arith.index_cast %arg7 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %29 = memref.load %arg1[%20, %28] : memref<64x4xf32>
            memref.store %29, %alloca_0[%arg7] : memref<2xf32>
          }
          %c0_i32_14 = arith.constant 0 : i32
          %9 = arith.index_cast %c0_i32_14 : i32 to index
          %c2_i32_15 = arith.constant 2 : i32
          %10 = arith.index_cast %c2_i32_15 : i32 to index
          %c1_16 = arith.constant 1 : index
          %11 = arith.addi %9, %10 : index
          scf.for %arg7 = %9 to %11 step %c1_16 {
            %18 = arith.index_cast %arg4 : index to i32
            %c2_i32_23 = arith.constant 2 : i32
            %19 = arith.floordivsi %18, %c2_i32_23 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = arith.index_cast %arg4 : index to i32
            %c2_i32_24 = arith.constant 2 : i32
            %22 = arith.floordivsi %21, %c2_i32_24 : i32
            %23 = arith.muli %22, %c2_i32_24 : i32
            %24 = arith.subi %21, %23 : i32
            %c2_i32_25 = arith.constant 2 : i32
            %25 = arith.muli %24, %c2_i32_25 : i32
            %26 = arith.index_cast %arg7 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %29 = memref.load %arg2[%20, %28] : memref<64x4xf32>
            memref.store %29, %alloca[%arg7] : memref<2xf32>
          }
          %c0_i32_17 = arith.constant 0 : i32
          %12 = arith.index_cast %c0_i32_17 : i32 to index
          %c2_i32_18 = arith.constant 2 : i32
          %13 = arith.index_cast %c2_i32_18 : i32 to index
          %c1_19 = arith.constant 1 : index
          %14 = arith.addi %12, %13 : index
          scf.for %arg7 = %12 to %14 step %c1_19 {
            %18 = arith.index_cast %arg7 : index to i32
            %c2_i32_23 = arith.constant 2 : i32
            %19 = arith.muli %18, %c2_i32_23 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = memref.load %alloca_2[%20] : memref<4xf32>
            %22 = arith.index_cast %arg7 : index to i32
            %c2_i32_24 = arith.constant 2 : i32
            %23 = arith.muli %22, %c2_i32_24 : i32
            %c1_i32_25 = arith.constant 1 : i32
            %24 = arith.addi %23, %c1_i32_25 : i32
            %25 = arith.index_cast %24 : i32 to index
            %26 = memref.load %alloca_2[%25] : memref<4xf32>
            %27 = memref.load %alloca_0[%arg7] : memref<2xf32>
            %28 = memref.load %alloca[%arg7] : memref<2xf32>
            %29 = arith.index_cast %arg7 : index to i32
            %c2_i32_26 = arith.constant 2 : i32
            %30 = arith.muli %29, %c2_i32_26 : i32
            %31 = arith.index_cast %30 : i32 to index
            %32 = arith.mulf %21, %27 : f32
            %33 = arith.mulf %26, %28 : f32
            %34 = arith.subf %32, %33 : f32
            memref.store %34, %alloca_1[%31] : memref<4xf32>
            %35 = arith.index_cast %arg7 : index to i32
            %c2_i32_27 = arith.constant 2 : i32
            %36 = arith.muli %35, %c2_i32_27 : i32
            %c1_i32_28 = arith.constant 1 : i32
            %37 = arith.addi %36, %c1_i32_28 : i32
            %38 = arith.index_cast %37 : i32 to index
            %39 = arith.mulf %26, %27 : f32
            %40 = arith.mulf %21, %28 : f32
            %41 = arith.addf %39, %40 : f32
            memref.store %41, %alloca_1[%38] : memref<4xf32>
          }
          %c0_i32_20 = arith.constant 0 : i32
          %15 = arith.index_cast %c0_i32_20 : i32 to index
          %c4_i32_21 = arith.constant 4 : i32
          %16 = arith.index_cast %c4_i32_21 : i32 to index
          %c1_22 = arith.constant 1 : index
          %17 = arith.addi %15, %16 : index
          scf.for %arg7 = %15 to %17 step %c1_22 {
            %18 = arith.index_cast %arg4 : index to i32
            %c2_i32_23 = arith.constant 2 : i32
            %19 = arith.floordivsi %18, %c2_i32_23 : i32
            %20 = arith.index_cast %19 : i32 to index
            %21 = arith.index_cast %arg4 : index to i32
            %c2_i32_24 = arith.constant 2 : i32
            %22 = arith.floordivsi %21, %c2_i32_24 : i32
            %23 = arith.muli %22, %c2_i32_24 : i32
            %24 = arith.subi %21, %23 : i32
            %c4_i32_25 = arith.constant 4 : i32
            %25 = arith.muli %24, %c4_i32_25 : i32
            %26 = arith.index_cast %arg7 : index to i32
            %27 = arith.addi %25, %26 : i32
            %28 = arith.index_cast %27 : i32 to index
            %29 = memref.load %alloca_1[%arg7] : memref<4xf32>
            memref.store %29, %arg3[%20, %28] : memref<64x8xf32>
          }
        }
      }
    }
    return
  }
}
