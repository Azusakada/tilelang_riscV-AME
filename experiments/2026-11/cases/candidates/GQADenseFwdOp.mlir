module {
  func.func @tilelang_entry(%arg0: memref<1x2x16xf32>, %arg1: memref<1x?x1x16xf32>, %arg2: memref<1x?x1x16xf32>, %arg3: memref<1x2x16xf32>) attributes {llvm.emit_c_interface} {
    %c7 = arith.constant 7 : index
    %c6 = arith.constant 6 : index
    %c5 = arith.constant 5 : index
    %c4 = arith.constant 4 : index
    %c3 = arith.constant 3 : index
    %c8 = arith.constant 8 : index
    %cst = arith.constant 0xFF800000 : f32
    %c16 = arith.constant 16 : index
    %c2 = arith.constant 2 : index
    %cst_0 = arith.constant 0.360673755 : f32
    %c8_i32 = arith.constant 8 : i32
    %c7_i32 = arith.constant 7 : i32
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %alloca = memref.alloca() : memref<2xf32>
    %alloca_2 = memref.alloca() : memref<2xf32>
    %alloca_3 = memref.alloca() : memref<2xf32>
    %alloca_4 = memref.alloca() : memref<2xf32>
    %alloca_5 = memref.alloca() : memref<2xf32>
    %alloca_6 = memref.alloca() : memref<2x16xf32>
    %alloca_7 = memref.alloca() : memref<2x8xf32>
    %alloca_8 = memref.alloca() : memref<2x8xf32>
    %alloca_9 = memref.alloca() : memref<2x16xf32>
    %alloca_10 = memref.alloca() : memref<8x16xf32>
    %alloca_11 = memref.alloca() : memref<8x16xf32>
    %alloca_12 = memref.alloca() : memref<2x16xf32>
    %dim = memref.dim %arg1, %c1 : memref<1x?x1x16xf32>
    linalg.fill ins(%cst_1 : f32) outs(%alloca_12 : memref<2x16xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_11 : memref<8x16xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_10 : memref<8x16xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_9 : memref<2x16xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_8 : memref<2x8xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_7 : memref<2x8xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_6 : memref<2x16xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_5 : memref<2xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_4 : memref<2xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_3 : memref<2xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca_2 : memref<2xf32>)
    linalg.fill ins(%cst_1 : f32) outs(%alloca : memref<2xf32>)
    %subview = memref.subview %arg0[0, 0, 0] [1, 2, 16] [1, 1, 1] : memref<1x2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
    memref.copy %subview, %alloca_12 : memref<2x16xf32, strided<[16, 1]>> to memref<2x16xf32>
    scf.for %arg4 = %c0 to %c2 step %c1 {
      scf.for %arg5 = %c0 to %c16 step %c1 {
        memref.store %cst_1, %alloca_6[%arg4, %arg5] : memref<2x16xf32>
      }
    }
    scf.for %arg4 = %c0 to %c2 step %c1 {
      memref.store %cst_1, %alloca[%arg4] : memref<2xf32>
    }
    scf.for %arg4 = %c0 to %c2 step %c1 {
      memref.store %cst, %alloca_5[%arg4] : memref<2xf32>
    }
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c7_i32 : i32
    %2 = arith.floordivsi %1, %c8_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    scf.for %arg4 = %c0 to %3 step %c1 {
      %4 = arith.index_cast %arg4 : index to i32
      %5 = arith.muli %4, %c8_i32 : i32
      %6 = arith.index_cast %5 : i32 to index
      scf.for %arg5 = %c0 to %c8 step %c1 {
        %89 = arith.addi %arg5, %6 : index
        scf.for %arg6 = %c0 to %c16 step %c1 {
          %90 = arith.cmpi slt, %89, %dim : index
          %91 = scf.if %90 -> (f32) {
            %92 = memref.load %arg1[%c0, %89, %c0, %arg6] : memref<1x?x1x16xf32>
            scf.yield %92 : f32
          } else {
            scf.yield %cst_1 : f32
          }
          memref.store %91, %alloca_11[%arg5, %arg6] : memref<8x16xf32>
        }
      }
      scf.for %arg5 = %c0 to %c2 step %c1 {
        scf.for %arg6 = %c0 to %c8 step %c1 {
          memref.store %cst_1, %alloca_8[%arg5, %arg6] : memref<2x8xf32>
        }
      }
      linalg.matmul_transpose_b ins(%alloca_12, %alloca_11 : memref<2x16xf32>, memref<8x16xf32>) outs(%alloca_8 : memref<2x8xf32>)
      scf.parallel (%arg5, %arg6) = (%c0, %c0) to (%c2, %c8) step (%c1, %c1) {
        %89 = arith.index_cast %arg6 : index to i32
        %90 = arith.addi %5, %89 : i32
        %91 = arith.cmpi slt, %90, %0 : i32
        %92 = scf.if %91 -> (f32) {
          %93 = memref.load %alloca_8[%arg5, %arg6] : memref<2x8xf32>
          scf.yield %93 : f32
        } else {
          scf.yield %cst : f32
        }
        memref.store %92, %alloca_8[%arg5, %arg6] : memref<2x8xf32>
        scf.reduce 
      }
      memref.copy %alloca_5, %alloca_4 : memref<2xf32> to memref<2xf32>
      scf.for %arg5 = %c0 to %c2 step %c1 {
        memref.store %cst, %alloca_5[%arg5] : memref<2xf32>
      }
      %7 = memref.load %alloca_5[%c0] : memref<2xf32>
      %8 = memref.load %alloca_8[%c0, %c0] : memref<2x8xf32>
      %9 = arith.cmpf ogt, %7, %8 : f32
      %10 = arith.select %9, %7, %8 : f32
      %11 = memref.load %alloca_8[%c0, %c1] : memref<2x8xf32>
      %12 = arith.cmpf ogt, %10, %11 : f32
      %13 = arith.select %12, %10, %11 : f32
      %14 = memref.load %alloca_8[%c0, %c2] : memref<2x8xf32>
      %15 = arith.cmpf ogt, %13, %14 : f32
      %16 = arith.select %15, %13, %14 : f32
      %17 = memref.load %alloca_8[%c0, %c3] : memref<2x8xf32>
      %18 = arith.cmpf ogt, %16, %17 : f32
      %19 = arith.select %18, %16, %17 : f32
      %20 = memref.load %alloca_8[%c0, %c4] : memref<2x8xf32>
      %21 = arith.cmpf ogt, %19, %20 : f32
      %22 = arith.select %21, %19, %20 : f32
      %23 = memref.load %alloca_8[%c0, %c5] : memref<2x8xf32>
      %24 = arith.cmpf ogt, %22, %23 : f32
      %25 = arith.select %24, %22, %23 : f32
      %26 = memref.load %alloca_8[%c0, %c6] : memref<2x8xf32>
      %27 = arith.cmpf ogt, %25, %26 : f32
      %28 = arith.select %27, %25, %26 : f32
      %29 = memref.load %alloca_8[%c0, %c7] : memref<2x8xf32>
      %30 = arith.cmpf ogt, %28, %29 : f32
      %31 = arith.select %30, %28, %29 : f32
      memref.store %31, %alloca_5[%c0] : memref<2xf32>
      %32 = memref.load %alloca_5[%c1] : memref<2xf32>
      %33 = memref.load %alloca_8[%c1, %c0] : memref<2x8xf32>
      %34 = arith.cmpf ogt, %32, %33 : f32
      %35 = arith.select %34, %32, %33 : f32
      %36 = memref.load %alloca_8[%c1, %c1] : memref<2x8xf32>
      %37 = arith.cmpf ogt, %35, %36 : f32
      %38 = arith.select %37, %35, %36 : f32
      %39 = memref.load %alloca_8[%c1, %c2] : memref<2x8xf32>
      %40 = arith.cmpf ogt, %38, %39 : f32
      %41 = arith.select %40, %38, %39 : f32
      %42 = memref.load %alloca_8[%c1, %c3] : memref<2x8xf32>
      %43 = arith.cmpf ogt, %41, %42 : f32
      %44 = arith.select %43, %41, %42 : f32
      %45 = memref.load %alloca_8[%c1, %c4] : memref<2x8xf32>
      %46 = arith.cmpf ogt, %44, %45 : f32
      %47 = arith.select %46, %44, %45 : f32
      %48 = memref.load %alloca_8[%c1, %c5] : memref<2x8xf32>
      %49 = arith.cmpf ogt, %47, %48 : f32
      %50 = arith.select %49, %47, %48 : f32
      %51 = memref.load %alloca_8[%c1, %c6] : memref<2x8xf32>
      %52 = arith.cmpf ogt, %50, %51 : f32
      %53 = arith.select %52, %50, %51 : f32
      %54 = memref.load %alloca_8[%c1, %c7] : memref<2x8xf32>
      %55 = arith.cmpf ogt, %53, %54 : f32
      %56 = arith.select %55, %53, %54 : f32
      memref.store %56, %alloca_5[%c1] : memref<2xf32>
      scf.parallel (%arg5) = (%c0) to (%c2) step (%c1) {
        %89 = memref.load %alloca_4[%arg5] : memref<2xf32>
        %90 = arith.mulf %89, %cst_0 : f32
        %91 = memref.load %alloca_5[%arg5] : memref<2xf32>
        %92 = arith.mulf %91, %cst_0 : f32
        %93 = arith.subf %90, %92 : f32
        %94 = math.exp2 %93 : f32
        memref.store %94, %alloca_3[%arg5] : memref<2xf32>
        scf.reduce 
      }
      scf.parallel (%arg5, %arg6) = (%c0, %c0) to (%c2, %c8) step (%c1, %c1) {
        %89 = memref.load %alloca_8[%arg5, %arg6] : memref<2x8xf32>
        %90 = arith.mulf %89, %cst_0 : f32
        %91 = memref.load %alloca_5[%arg5] : memref<2xf32>
        %92 = arith.mulf %91, %cst_0 : f32
        %93 = arith.subf %90, %92 : f32
        %94 = math.exp2 %93 : f32
        memref.store %94, %alloca_8[%arg5, %arg6] : memref<2x8xf32>
        scf.reduce 
      }
      %57 = memref.load %alloca_8[%c0, %c0] : memref<2x8xf32>
      %58 = arith.addf %57, %cst_1 : f32
      %59 = memref.load %alloca_8[%c0, %c1] : memref<2x8xf32>
      %60 = arith.addf %58, %59 : f32
      %61 = memref.load %alloca_8[%c0, %c2] : memref<2x8xf32>
      %62 = arith.addf %60, %61 : f32
      %63 = memref.load %alloca_8[%c0, %c3] : memref<2x8xf32>
      %64 = arith.addf %62, %63 : f32
      %65 = memref.load %alloca_8[%c0, %c4] : memref<2x8xf32>
      %66 = arith.addf %64, %65 : f32
      %67 = memref.load %alloca_8[%c0, %c5] : memref<2x8xf32>
      %68 = arith.addf %66, %67 : f32
      %69 = memref.load %alloca_8[%c0, %c6] : memref<2x8xf32>
      %70 = arith.addf %68, %69 : f32
      %71 = memref.load %alloca_8[%c0, %c7] : memref<2x8xf32>
      %72 = arith.addf %70, %71 : f32
      memref.store %72, %alloca_2[%c0] : memref<2xf32>
      %73 = memref.load %alloca_8[%c1, %c0] : memref<2x8xf32>
      %74 = arith.addf %73, %cst_1 : f32
      %75 = memref.load %alloca_8[%c1, %c1] : memref<2x8xf32>
      %76 = arith.addf %74, %75 : f32
      %77 = memref.load %alloca_8[%c1, %c2] : memref<2x8xf32>
      %78 = arith.addf %76, %77 : f32
      %79 = memref.load %alloca_8[%c1, %c3] : memref<2x8xf32>
      %80 = arith.addf %78, %79 : f32
      %81 = memref.load %alloca_8[%c1, %c4] : memref<2x8xf32>
      %82 = arith.addf %80, %81 : f32
      %83 = memref.load %alloca_8[%c1, %c5] : memref<2x8xf32>
      %84 = arith.addf %82, %83 : f32
      %85 = memref.load %alloca_8[%c1, %c6] : memref<2x8xf32>
      %86 = arith.addf %84, %85 : f32
      %87 = memref.load %alloca_8[%c1, %c7] : memref<2x8xf32>
      %88 = arith.addf %86, %87 : f32
      memref.store %88, %alloca_2[%c1] : memref<2xf32>
      scf.parallel (%arg5) = (%c0) to (%c2) step (%c1) {
        %89 = memref.load %alloca[%arg5] : memref<2xf32>
        %90 = memref.load %alloca_3[%arg5] : memref<2xf32>
        %91 = arith.mulf %89, %90 : f32
        %92 = memref.load %alloca_2[%arg5] : memref<2xf32>
        %93 = arith.addf %91, %92 : f32
        memref.store %93, %alloca[%arg5] : memref<2xf32>
        scf.reduce 
      }
      memref.copy %alloca_8, %alloca_7 : memref<2x8xf32> to memref<2x8xf32>
      scf.parallel (%arg5, %arg6) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
        %89 = memref.load %alloca_6[%arg5, %arg6] : memref<2x16xf32>
        %90 = memref.load %alloca_3[%arg5] : memref<2xf32>
        %91 = arith.mulf %89, %90 : f32
        memref.store %91, %alloca_6[%arg5, %arg6] : memref<2x16xf32>
        scf.reduce 
      }
      scf.for %arg5 = %c0 to %c8 step %c1 {
        %89 = arith.addi %arg5, %6 : index
        scf.for %arg6 = %c0 to %c16 step %c1 {
          %90 = arith.cmpi slt, %89, %dim : index
          %91 = scf.if %90 -> (f32) {
            %92 = memref.load %arg2[%c0, %89, %c0, %arg6] : memref<1x?x1x16xf32>
            scf.yield %92 : f32
          } else {
            scf.yield %cst_1 : f32
          }
          memref.store %91, %alloca_10[%arg5, %arg6] : memref<8x16xf32>
        }
      }
      linalg.matmul ins(%alloca_7, %alloca_10 : memref<2x8xf32>, memref<8x16xf32>) outs(%alloca_6 : memref<2x16xf32>)
    }
    scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c2, %c16) step (%c1, %c1) {
      %4 = memref.load %alloca_6[%arg4, %arg5] : memref<2x16xf32>
      %5 = memref.load %alloca[%arg4] : memref<2xf32>
      %6 = arith.divf %4, %5 : f32
      memref.store %6, %alloca_6[%arg4, %arg5] : memref<2x16xf32>
      scf.reduce 
    }
    scf.parallel (%arg4) = (%c0) to (%c2) step (%c1) {
      %4 = memref.load %alloca[%arg4] : memref<2xf32>
      %5 = math.log2 %4 : f32
      %6 = memref.load %alloca_5[%arg4] : memref<2xf32>
      %7 = arith.mulf %6, %cst_0 : f32
      %8 = arith.addf %5, %7 : f32
      memref.store %8, %alloca[%arg4] : memref<2xf32>
      scf.reduce 
    }
    memref.copy %alloca_6, %alloca_9 : memref<2x16xf32> to memref<2x16xf32>
    %subview_13 = memref.subview %arg3[0, 0, 0] [1, 2, 16] [1, 1, 1] : memref<1x2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
    memref.copy %alloca_9, %subview_13 : memref<2x16xf32> to memref<2x16xf32, strided<[16, 1]>>
    return
  }
}

