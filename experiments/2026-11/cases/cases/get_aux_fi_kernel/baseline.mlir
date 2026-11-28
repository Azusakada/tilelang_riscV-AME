module {
  func.func @tilelang_entry(%arg0: memref<?x3xi64>, %arg1: memref<4xf32>, %arg2: i32) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<128xi32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x3xi64>
    %c0_0 = arith.constant 0 : index
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.index_cast %c2_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0_0 to %0 step %c1 {
      %c0_i32 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32 : i32) outs(%alloca : memref<128xi32>)
      %c0_i32_1 = arith.constant 0 : i32
      %c0_i32_2 = arith.constant 0 : i32
      %c0_3 = arith.constant 0 : index
      %c128_i32 = arith.constant 128 : i32
      %1 = arith.index_cast %c128_i32 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg4 = %c0_3 to %1 step %c1_4 {
        %c0_15 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %4 = arith.index_cast %c1_i32 : i32 to index
        %c1_16 = arith.constant 1 : index
        scf.for %arg5 = %c0_15 to %4 step %c1_16 {
          %c0_17 = arith.constant 0 : index
          %c1_i32_18 = arith.constant 1 : i32
          %5 = arith.index_cast %c1_i32_18 : i32 to index
          %c1_19 = arith.constant 1 : index
          scf.for %arg6 = %c0_17 to %5 step %c1_19 {
            %c0_i32_20 = arith.constant 0 : i32
            %c0_21 = arith.constant 0 : index
            %c128_i32_22 = arith.constant 128 : i32
            %6 = arith.index_cast %c128_i32_22 : i32 to index
            %c1_23 = arith.constant 1 : index
            scf.for %arg7 = %c0_21 to %6 step %c1_23 {
              memref.store %c0_i32_20, %alloca[%arg7] : memref<128xi32>
            }
          }
        }
      }
      %c0_i32_5 = arith.constant 0 : i32
      %c0_i32_6 = arith.constant 0 : i32
      %c0_7 = arith.constant 0 : index
      %c128_i32_8 = arith.constant 128 : i32
      %2 = arith.index_cast %c128_i32_8 : i32 to index
      %c1_9 = arith.constant 1 : index
      scf.for %arg4 = %c0_7 to %2 step %c1_9 {
        %c0_15 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %4 = arith.index_cast %c1_i32 : i32 to index
        %c1_16 = arith.constant 1 : index
        scf.for %arg5 = %c0_15 to %4 step %c1_16 {
          %c0_17 = arith.constant 0 : index
          %c1_i32_18 = arith.constant 1 : i32
          %5 = arith.index_cast %c1_i32_18 : i32 to index
          %c1_19 = arith.constant 1 : index
          scf.for %arg6 = %c0_17 to %5 step %c1_19 {
            %c0_i32_20 = arith.constant 0 : i32
            %6 = arith.index_cast %c0_i32_20 : i32 to index
            %7 = arith.index_cast %dim : index to i32
            %c255_i32 = arith.constant 255 : i32
            %8 = arith.addi %7, %c255_i32 : i32
            %9 = arith.index_cast %arg4 : index to i32
            %10 = arith.subi %8, %9 : i32
            %11 = arith.index_cast %arg3 : index to i32
            %c128_i32_21 = arith.constant 128 : i32
            %12 = arith.muli %11, %c128_i32_21 : i32
            %13 = arith.subi %10, %12 : i32
            %c256_i32 = arith.constant 256 : i32
            %14 = arith.floordivsi %13, %c256_i32 : i32
            %15 = arith.index_cast %14 : i32 to index
            %c1_22 = arith.constant 1 : index
            %16 = arith.addi %6, %15 : index
            scf.for %arg7 = %6 to %16 step %c1_22 {
              %c0_i32_23 = arith.constant 0 : i32
              %17 = arith.index_cast %c0_i32_23 : i32 to index
              %c3_i32 = arith.constant 3 : i32
              %18 = arith.index_cast %c3_i32 : i32 to index
              %c1_24 = arith.constant 1 : index
              %19 = arith.addi %17, %18 : index
              scf.for %arg8 = %17 to %19 step %c1_24 {
                %20 = arith.index_cast %arg7 : index to i32
                %c256_i32_25 = arith.constant 256 : i32
                %21 = arith.muli %20, %c256_i32_25 : i32
                %22 = arith.index_cast %arg3 : index to i32
                %c128_i32_26 = arith.constant 128 : i32
                %23 = arith.muli %22, %c128_i32_26 : i32
                %24 = arith.addi %21, %23 : i32
                %25 = arith.index_cast %arg4 : index to i32
                %26 = arith.addi %24, %25 : i32
                %27 = arith.index_cast %26 : i32 to index
                %28 = memref.load %arg0[%27, %arg8] : memref<?x3xi64>
                %29 = arith.trunci %28 : i64 to i32
                %c0_i32_27 = arith.constant 0 : i32
                %30 = arith.cmpi sle, %c0_i32_27, %29 : i32
                scf.if %30 {
                  %31 = arith.index_cast %29 : i32 to index
                  %32 = memref.load %alloca[%31] : memref<128xi32>
                  %c1_i32_28 = arith.constant 1 : i32
                  %33 = arith.addi %32, %c1_i32_28 : i32
                  memref.store %33, %alloca[%31] : memref<128xi32>
                }
              }
            }
          }
        }
      }
      %c0_i32_10 = arith.constant 0 : i32
      %c0_i32_11 = arith.constant 0 : i32
      %c0_12 = arith.constant 0 : index
      %c128_i32_13 = arith.constant 128 : i32
      %3 = arith.index_cast %c128_i32_13 : i32 to index
      %c1_14 = arith.constant 1 : index
      scf.for %arg4 = %c0_12 to %3 step %c1_14 {
        %c0_15 = arith.constant 0 : index
        %c1_i32 = arith.constant 1 : i32
        %4 = arith.index_cast %c1_i32 : i32 to index
        %c1_16 = arith.constant 1 : index
        scf.for %arg5 = %c0_15 to %4 step %c1_16 {
          %c0_17 = arith.constant 0 : index
          %c1_i32_18 = arith.constant 1 : i32
          %5 = arith.index_cast %c1_i32_18 : i32 to index
          %c1_19 = arith.constant 1 : index
          scf.for %arg6 = %c0_17 to %5 step %c1_19 {
            %c0_i32_20 = arith.constant 0 : i32
            %6 = arith.index_cast %c0_i32_20 : i32 to index
            %c131_i32 = arith.constant 131 : i32
            %7 = arith.index_cast %arg4 : index to i32
            %8 = arith.subi %c131_i32, %7 : i32
            %c128_i32_21 = arith.constant 128 : i32
            %9 = arith.floordivsi %8, %c128_i32_21 : i32
            %10 = arith.index_cast %9 : i32 to index
            %c1_22 = arith.constant 1 : index
            %11 = arith.addi %6, %10 : index
            scf.for %arg7 = %6 to %11 step %c1_22 {
              %c0_i32_23 = arith.constant 0 : i32
              %12 = arith.index_cast %arg7 : index to i32
              %c128_i32_24 = arith.constant 128 : i32
              %13 = arith.muli %12, %c128_i32_24 : i32
              %14 = arith.index_cast %arg4 : index to i32
              %15 = arith.addi %13, %14 : i32
              %16 = arith.index_cast %15 : i32 to index
              %17 = memref.load %alloca[%16] : memref<128xi32>
              %18 = arith.cmpi slt, %c0_i32_23, %17 : i32
              scf.if %18 {
                %19 = arith.index_cast %arg7 : index to i32
                %c128_i32_25 = arith.constant 128 : i32
                %20 = arith.muli %19, %c128_i32_25 : i32
                %21 = arith.index_cast %arg4 : index to i32
                %22 = arith.addi %20, %21 : i32
                %23 = arith.index_cast %22 : i32 to index
                %24 = memref.load %arg1[%23] : memref<4xf32>
                %25 = arith.index_cast %arg7 : index to i32
                %c128_i32_26 = arith.constant 128 : i32
                %26 = arith.muli %25, %c128_i32_26 : i32
                %27 = arith.index_cast %arg4 : index to i32
                %28 = arith.addi %26, %27 : i32
                %29 = arith.index_cast %28 : i32 to index
                %30 = memref.load %alloca[%29] : memref<128xi32>
                %c4_i32 = arith.constant 4 : i32
                %31 = arith.muli %30, %c4_i32 : i32
                %32 = arith.sitofp %31 : i32 to f32
                %33 = arith.index_cast %dim : index to i32
                %34 = arith.muli %33, %arg2 : i32
                %35 = arith.sitofp %34 : i32 to f32
                %36 = arith.divf %32, %35 : f32
                %37 = arith.addf %24, %36 : f32
                memref.store %37, %arg1[%23] : memref<4xf32>
              }
            }
          }
        }
      }
    }
    return
  }
}
