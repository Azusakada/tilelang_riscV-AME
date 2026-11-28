module {
  func.func @tilelang_entry(%arg0: memref<1024xf32>, %arg1: memref<1024xf32>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1024xf32>
    %alloca_0 = memref.alloca() : memref<1024xf32>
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
        linalg.fill ins(%cst : f32) outs(%alloca_0 : memref<1024xf32>)
        %cst_5 = arith.constant 0.000000e+00 : f32
        linalg.fill ins(%cst_5 : f32) outs(%alloca : memref<1024xf32>)
        %subview = memref.subview %arg0[0] [1024] [1] : memref<1024xf32> to memref<1024xf32, strided<[1]>>
        %subview_6 = memref.subview %alloca_0[0] [1024] [1] : memref<1024xf32> to memref<1024xf32, strided<[1]>>
        memref.copy %subview, %subview_6 : memref<1024xf32, strided<[1]>> to memref<1024xf32, strided<[1]>>
        %c0_i32_7 = arith.constant 0 : i32
        %2 = arith.index_cast %c0_i32_7 : i32 to index
        %c256_i32 = arith.constant 256 : i32
        %3 = arith.index_cast %c256_i32 : i32 to index
        %c1_8 = arith.constant 1 : index
        %4 = arith.addi %2, %3 : index
        scf.parallel (%arg4) = (%2) to (%4) step (%c1_8) {
          %c0_i32_11 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_11 : i32 to index
          %c4_i32 = arith.constant 4 : i32
          %6 = arith.index_cast %c4_i32 : i32 to index
          %c1_12 = arith.constant 1 : index
          %7 = arith.addi %5, %6 : index
          scf.parallel (%arg5) = (%5) to (%7) step (%c1_12) {
            %8 = arith.index_cast %arg4 : index to i32
            %c4_i32_13 = arith.constant 4 : i32
            %9 = arith.muli %8, %c4_i32_13 : i32
            %10 = arith.index_cast %arg5 : index to i32
            %11 = arith.addi %9, %10 : i32
            %12 = arith.index_cast %11 : i32 to index
            %13 = arith.index_cast %arg4 : index to i32
            %c4_i32_14 = arith.constant 4 : i32
            %14 = arith.muli %13, %c4_i32_14 : i32
            %15 = arith.index_cast %arg5 : index to i32
            %16 = arith.addi %14, %15 : i32
            %17 = arith.index_cast %16 : i32 to index
            %18 = memref.load %alloca_0[%17] : memref<1024xf32>
            %19 = arith.cmpf uno, %18, %18 : f32
            %20 = scf.if %19 -> (f32) {
              %cst_15 = arith.constant 2.500000e-01 : f32
              scf.yield %cst_15 : f32
            } else {
              %21 = arith.index_cast %arg4 : index to i32
              %c4_i32_15 = arith.constant 4 : i32
              %22 = arith.muli %21, %c4_i32_15 : i32
              %23 = arith.index_cast %arg5 : index to i32
              %24 = arith.addi %22, %23 : i32
              %25 = arith.index_cast %24 : i32 to index
              %26 = memref.load %alloca_0[%25] : memref<1024xf32>
              %27 = math.absf %26 : f32
              %cst_16 = arith.constant 0x7F800000 : f32
              %28 = arith.cmpf oeq, %27, %cst_16 : f32
              %29 = scf.if %28 -> (f32) {
                %cst_17 = arith.constant 0.000000e+00 : f32
                %30 = arith.index_cast %arg4 : index to i32
                %c4_i32_18 = arith.constant 4 : i32
                %31 = arith.muli %30, %c4_i32_18 : i32
                %32 = arith.index_cast %arg5 : index to i32
                %33 = arith.addi %31, %32 : i32
                %34 = arith.index_cast %33 : i32 to index
                %35 = memref.load %alloca_0[%34] : memref<1024xf32>
                %36 = arith.cmpf olt, %cst_17, %35 : f32
                %37 = scf.if %36 -> (f32) {
                  %cst_19 = arith.constant 8.000000e+00 : f32
                  scf.yield %cst_19 : f32
                } else {
                  %cst_19 = arith.constant -8.000000e+00 : f32
                  scf.yield %cst_19 : f32
                }
                scf.yield %37 : f32
              } else {
                %30 = arith.index_cast %arg4 : index to i32
                %c4_i32_17 = arith.constant 4 : i32
                %31 = arith.muli %30, %c4_i32_17 : i32
                %32 = arith.index_cast %arg5 : index to i32
                %33 = arith.addi %31, %32 : i32
                %34 = arith.index_cast %33 : i32 to index
                %35 = memref.load %alloca_0[%34] : memref<1024xf32>
                scf.yield %35 : f32
              }
              scf.yield %29 : f32
            }
            memref.store %20, %alloca[%12] : memref<1024xf32>
            scf.reduce 
          }
          scf.reduce 
        }
        %subview_9 = memref.subview %alloca[0] [1024] [1] : memref<1024xf32> to memref<1024xf32, strided<[1]>>
        %subview_10 = memref.subview %arg1[0] [1024] [1] : memref<1024xf32> to memref<1024xf32, strided<[1]>>
        memref.copy %subview_9, %subview_10 : memref<1024xf32, strided<[1]>> to memref<1024xf32, strided<[1]>>
      }
    }
    return
  }
}
