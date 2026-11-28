module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xi8>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<512xi8>
    %alloca_0 = memref.alloca() : memref<512xf32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %c0 = arith.constant 0 : index
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.index_cast %c1_i32 : i32 to index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %0 step %c1 {
      %c0_2 = arith.constant 0 : index
      %c1_i32_3 = arith.constant 1 : i32
      %1 = arith.index_cast %c1_i32_3 : i32 to index
      %c1_4 = arith.constant 1 : index
      scf.for %arg3 = %c0_2 to %1 step %c1_4 {
        %cst = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<512xf32>)
        %c0_i8 = arith.constant 0 : i8
        linalg.fill ins(%c0_i8 : i8) outs(%alloca : memref<512xi8>)
        %c0_5 = arith.constant 0 : index
        %c512_i32 = arith.constant 512 : i32
        %2 = arith.index_cast %c512_i32 : i32 to index
        %c1_6 = arith.constant 1 : index
        scf.for %arg4 = %c0_5 to %2 step %c1_6 {
          %true = arith.constant true
          %c512_i32_12 = arith.constant 512 : i32
          %7 = arith.index_cast %c512_i32_12 : i32 to index
          %c0_13 = arith.constant 0 : index
          %8 = arith.cmpi sge, %arg4, %c0_13 : index
          %9 = arith.andi %true, %8 : i1
          %10 = arith.cmpi slt, %arg4, %7 : index
          %11 = arith.andi %9, %10 : i1
          scf.if %11 {
            %true_14 = arith.constant true
            %c256_i32 = arith.constant 256 : i32
            %12 = arith.index_cast %c256_i32 : i32 to index
            %c0_15 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg4, %c0_15 : index
            %14 = arith.andi %true_14, %13 : i1
            %15 = arith.cmpi slt, %arg4, %12 : index
            %16 = arith.andi %14, %15 : i1
            %17 = scf.if %16 -> (f32) {
              %18 = memref.load %arg0[%arg4] : memref<256xf32>
              scf.yield %18 : f32
            } else {
              %cst_16 = arith.constant 0.000000e+00 : f32
              scf.yield %cst_16 : f32
            }
            memref.store %17, %alloca_0[%arg4] : memref<512xf32>
          }
        }
        %c0_i32_7 = arith.constant 0 : i32
        %3 = arith.index_cast %c0_i32_7 : i32 to index
        %c128_i32 = arith.constant 128 : i32
        %4 = arith.index_cast %c128_i32 : i32 to index
        %c1_8 = arith.constant 1 : index
        %5 = arith.addi %3, %4 : index
        scf.parallel (%arg4) = (%3) to (%5) step (%c1_8) {
          %c0_i32_12 = arith.constant 0 : i32
          %7 = arith.index_cast %c0_i32_12 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %8 = arith.index_cast %c4_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          %9 = arith.addi %7, %8 : index
          scf.parallel (%arg5) = (%7) to (%9) step (%c1_13) {
            %10 = arith.index_cast %arg4 : index to i32
            %c4_i32_14 = arith.constant 4 : i32
            %11 = arith.muli %10, %c4_i32_14 : i32
            %12 = arith.index_cast %arg5 : index to i32
            %13 = arith.addi %11, %12 : i32
            %14 = arith.index_cast %13 : i32 to index
            %15 = arith.index_cast %arg4 : index to i32
            %c4_i32_15 = arith.constant 4 : i32
            %16 = arith.muli %15, %c4_i32_15 : i32
            %17 = arith.index_cast %arg5 : index to i32
            %18 = arith.addi %16, %17 : i32
            %19 = arith.index_cast %18 : i32 to index
            %20 = memref.load %alloca_0[%19] : memref<512xf32>
            %21 = math.absf %20 : f32
            %cst_16 = arith.constant 0x7F800000 : f32
            %22 = arith.cmpf une, %21, %cst_16 : f32
            %23 = arith.index_cast %arg4 : index to i32
            %c4_i32_17 = arith.constant 4 : i32
            %24 = arith.muli %23, %c4_i32_17 : i32
            %25 = arith.index_cast %arg5 : index to i32
            %26 = arith.addi %24, %25 : i32
            %27 = arith.index_cast %26 : i32 to index
            %28 = memref.load %alloca_0[%27] : memref<512xf32>
            %29 = arith.cmpf uno, %28, %28 : f32
            %30 = arith.ori %22, %29 : i1
            %31 = arith.index_cast %arg4 : index to i32
            %c4_i32_18 = arith.constant 4 : i32
            %32 = arith.muli %31, %c4_i32_18 : i32
            %33 = arith.index_cast %arg5 : index to i32
            %34 = arith.addi %32, %33 : i32
            %35 = arith.index_cast %34 : i32 to index
            %36 = memref.load %alloca_0[%35] : memref<512xf32>
            %37 = arith.cmpf uno, %36, %36 : f32
            %true = arith.constant true
            %38 = arith.xori %37, %true : i1
            %39 = arith.andi %30, %38 : i1
            %40 = scf.if %39 -> (i8) {
              %c1_i8 = arith.constant 1 : i8
              scf.yield %c1_i8 : i8
            } else {
              %c0_i8_19 = arith.constant 0 : i8
              scf.yield %c0_i8_19 : i8
            }
            memref.store %40, %alloca[%14] : memref<512xi8>
            scf.reduce 
          }
          scf.reduce 
        }
        %c0_9 = arith.constant 0 : index
        %c512_i32_10 = arith.constant 512 : i32
        %6 = arith.index_cast %c512_i32_10 : i32 to index
        %c1_11 = arith.constant 1 : index
        scf.for %arg4 = %c0_9 to %6 step %c1_11 {
          %true = arith.constant true
          %c256_i32 = arith.constant 256 : i32
          %7 = arith.index_cast %c256_i32 : i32 to index
          %c0_12 = arith.constant 0 : index
          %8 = arith.cmpi sge, %arg4, %c0_12 : index
          %9 = arith.andi %true, %8 : i1
          %10 = arith.cmpi slt, %arg4, %7 : index
          %11 = arith.andi %9, %10 : i1
          scf.if %11 {
            %true_13 = arith.constant true
            %c512_i32_14 = arith.constant 512 : i32
            %12 = arith.index_cast %c512_i32_14 : i32 to index
            %c0_15 = arith.constant 0 : index
            %13 = arith.cmpi sge, %arg4, %c0_15 : index
            %14 = arith.andi %true_13, %13 : i1
            %15 = arith.cmpi slt, %arg4, %12 : index
            %16 = arith.andi %14, %15 : i1
            %17 = scf.if %16 -> (i8) {
              %18 = memref.load %alloca[%arg4] : memref<512xi8>
              scf.yield %18 : i8
            } else {
              %c0_i8_16 = arith.constant 0 : i8
              scf.yield %c0_i8_16 : i8
            }
            memref.store %17, %arg1[%arg4] : memref<256xi8>
          }
        }
      }
    }
    return
  }
}
