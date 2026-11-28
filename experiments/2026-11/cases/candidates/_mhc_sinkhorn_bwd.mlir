module {
  func.func @tilelang_entry(%arg0: memref<?x4x4xf32>, %arg1: memref<?x4x4xf32>, %arg2: memref<?x4x4xf32>) attributes {llvm.emit_c_interface} {
    %c3 = arith.constant 3 : index
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 9.99999997E-7 : f32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1x4x4xf32>
    %alloca_1 = memref.alloca() : memref<1x4xf32>
    %alloca_2 = memref.alloca() : memref<1x4x4xf32>
    %alloca_3 = memref.alloca() : memref<1x4xf32>
    %alloca_4 = memref.alloca() : memref<1x4xf32>
    %alloca_5 = memref.alloca() : memref<1x4xf32>
    %alloca_6 = memref.alloca() : memref<1x4xf32>
    %alloca_7 = memref.alloca() : memref<1x4x4xf32>
    %alloca_8 = memref.alloca() : memref<1x4x4xf32>
    %alloca_9 = memref.alloca() : memref<2x1x4xf32>
    %alloca_10 = memref.alloca() : memref<2x1x4x4xf32>
    %dim = memref.dim %arg0, %c0 : memref<?x4x4xf32>
    %subview = memref.subview %alloca_7[0, 0, 0] [1, 4, 4] [1, 1, 1] : memref<1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    %subview_11 = memref.subview %alloca_10[0, 0, 0, 0] [1, 1, 4, 4] [1, 1, 1, 1] : memref<2x1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    %subview_12 = memref.subview %alloca_10[1, 0, 0, 0] [1, 1, 4, 4] [1, 1, 1, 1] : memref<2x1x4x4xf32> to memref<4x4xf32, strided<[4, 1], offset: 16>>
    %subview_13 = memref.subview %alloca_4[0, 0] [1, 4] [1, 1] : memref<1x4xf32> to memref<4xf32, strided<[1]>>
    %subview_14 = memref.subview %alloca_9[1, 0, 0] [1, 1, 4] [1, 1, 1] : memref<2x1x4xf32> to memref<4xf32, strided<[1], offset: 4>>
    %subview_15 = memref.subview %alloca[0, 0, 0] [1, 4, 4] [1, 1, 1] : memref<1x4x4xf32> to memref<4x4xf32, strided<[4, 1]>>
    scf.for %arg3 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_10 : memref<2x1x4x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_9 : memref<2x1x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_8 : memref<1x4x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_7 : memref<1x4x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_6 : memref<1x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_5 : memref<1x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_4 : memref<1x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_3 : memref<1x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_2 : memref<1x4x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_1 : memref<1x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca : memref<1x4x4xf32>)
      scf.for %arg4 = %c0 to %c4 step %c1 {
        scf.for %arg5 = %c0 to %c4 step %c1 {
          %169 = arith.cmpi slt, %arg3, %dim : index
          %170 = scf.if %169 -> (f32) {
            %171 = memref.load %arg0[%arg3, %arg4, %arg5] : memref<?x4x4xf32>
            scf.yield %171 : f32
          } else {
            scf.yield %cst_0 : f32
          }
          memref.store %170, %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        }
      }
      scf.for %arg4 = %c0 to %c4 step %c1 {
        scf.for %arg5 = %c0 to %c4 step %c1 {
          %169 = arith.cmpi slt, %arg3, %dim : index
          %170 = scf.if %169 -> (f32) {
            %171 = memref.load %arg1[%arg3, %arg4, %arg5] : memref<?x4x4xf32>
            scf.yield %171 : f32
          } else {
            scf.yield %cst_0 : f32
          }
          memref.store %170, %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        }
      }
      %0 = memref.load %alloca_7[%c0, %c0, %c0] : memref<1x4x4xf32>
      %1 = memref.load %alloca_7[%c0, %c0, %c1] : memref<1x4x4xf32>
      %2 = arith.cmpf ogt, %0, %1 : f32
      %3 = arith.select %2, %0, %1 : f32
      %4 = memref.load %alloca_7[%c0, %c0, %c2] : memref<1x4x4xf32>
      %5 = arith.cmpf ogt, %3, %4 : f32
      %6 = arith.select %5, %3, %4 : f32
      %7 = memref.load %alloca_7[%c0, %c0, %c3] : memref<1x4x4xf32>
      %8 = arith.cmpf ogt, %6, %7 : f32
      %9 = arith.select %8, %6, %7 : f32
      memref.store %9, %alloca_1[%c0, %c0] : memref<1x4xf32>
      %10 = memref.load %alloca_7[%c0, %c1, %c0] : memref<1x4x4xf32>
      %11 = memref.load %alloca_7[%c0, %c1, %c1] : memref<1x4x4xf32>
      %12 = arith.cmpf ogt, %10, %11 : f32
      %13 = arith.select %12, %10, %11 : f32
      %14 = memref.load %alloca_7[%c0, %c1, %c2] : memref<1x4x4xf32>
      %15 = arith.cmpf ogt, %13, %14 : f32
      %16 = arith.select %15, %13, %14 : f32
      %17 = memref.load %alloca_7[%c0, %c1, %c3] : memref<1x4x4xf32>
      %18 = arith.cmpf ogt, %16, %17 : f32
      %19 = arith.select %18, %16, %17 : f32
      memref.store %19, %alloca_1[%c0, %c1] : memref<1x4xf32>
      %20 = memref.load %alloca_7[%c0, %c2, %c0] : memref<1x4x4xf32>
      %21 = memref.load %alloca_7[%c0, %c2, %c1] : memref<1x4x4xf32>
      %22 = arith.cmpf ogt, %20, %21 : f32
      %23 = arith.select %22, %20, %21 : f32
      %24 = memref.load %alloca_7[%c0, %c2, %c2] : memref<1x4x4xf32>
      %25 = arith.cmpf ogt, %23, %24 : f32
      %26 = arith.select %25, %23, %24 : f32
      %27 = memref.load %alloca_7[%c0, %c2, %c3] : memref<1x4x4xf32>
      %28 = arith.cmpf ogt, %26, %27 : f32
      %29 = arith.select %28, %26, %27 : f32
      memref.store %29, %alloca_1[%c0, %c2] : memref<1x4xf32>
      %30 = memref.load %alloca_7[%c0, %c3, %c0] : memref<1x4x4xf32>
      %31 = memref.load %alloca_7[%c0, %c3, %c1] : memref<1x4x4xf32>
      %32 = arith.cmpf ogt, %30, %31 : f32
      %33 = arith.select %32, %30, %31 : f32
      %34 = memref.load %alloca_7[%c0, %c3, %c2] : memref<1x4x4xf32>
      %35 = arith.cmpf ogt, %33, %34 : f32
      %36 = arith.select %35, %33, %34 : f32
      %37 = memref.load %alloca_7[%c0, %c3, %c3] : memref<1x4x4xf32>
      %38 = arith.cmpf ogt, %36, %37 : f32
      %39 = arith.select %38, %36, %37 : f32
      memref.store %39, %alloca_1[%c0, %c3] : memref<1x4xf32>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca_1[%c0, %arg4] : memref<1x4xf32>
        %171 = arith.subf %169, %170 : f32
        %172 = math.exp %171 : f32
        memref.store %172, %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      %40 = memref.load %alloca_7[%c0, %c0, %c0] : memref<1x4x4xf32>
      %41 = arith.addf %40, %cst_0 : f32
      %42 = memref.load %alloca_7[%c0, %c0, %c1] : memref<1x4x4xf32>
      %43 = arith.addf %41, %42 : f32
      %44 = memref.load %alloca_7[%c0, %c0, %c2] : memref<1x4x4xf32>
      %45 = arith.addf %43, %44 : f32
      %46 = memref.load %alloca_7[%c0, %c0, %c3] : memref<1x4x4xf32>
      %47 = arith.addf %45, %46 : f32
      memref.store %47, %alloca_6[%c0, %c0] : memref<1x4xf32>
      %48 = memref.load %alloca_7[%c0, %c1, %c0] : memref<1x4x4xf32>
      %49 = arith.addf %48, %cst_0 : f32
      %50 = memref.load %alloca_7[%c0, %c1, %c1] : memref<1x4x4xf32>
      %51 = arith.addf %49, %50 : f32
      %52 = memref.load %alloca_7[%c0, %c1, %c2] : memref<1x4x4xf32>
      %53 = arith.addf %51, %52 : f32
      %54 = memref.load %alloca_7[%c0, %c1, %c3] : memref<1x4x4xf32>
      %55 = arith.addf %53, %54 : f32
      memref.store %55, %alloca_6[%c0, %c1] : memref<1x4xf32>
      %56 = memref.load %alloca_7[%c0, %c2, %c0] : memref<1x4x4xf32>
      %57 = arith.addf %56, %cst_0 : f32
      %58 = memref.load %alloca_7[%c0, %c2, %c1] : memref<1x4x4xf32>
      %59 = arith.addf %57, %58 : f32
      %60 = memref.load %alloca_7[%c0, %c2, %c2] : memref<1x4x4xf32>
      %61 = arith.addf %59, %60 : f32
      %62 = memref.load %alloca_7[%c0, %c2, %c3] : memref<1x4x4xf32>
      %63 = arith.addf %61, %62 : f32
      memref.store %63, %alloca_6[%c0, %c2] : memref<1x4xf32>
      %64 = memref.load %alloca_7[%c0, %c3, %c0] : memref<1x4x4xf32>
      %65 = arith.addf %64, %cst_0 : f32
      %66 = memref.load %alloca_7[%c0, %c3, %c1] : memref<1x4x4xf32>
      %67 = arith.addf %65, %66 : f32
      %68 = memref.load %alloca_7[%c0, %c3, %c2] : memref<1x4x4xf32>
      %69 = arith.addf %67, %68 : f32
      %70 = memref.load %alloca_7[%c0, %c3, %c3] : memref<1x4x4xf32>
      %71 = arith.addf %69, %70 : f32
      memref.store %71, %alloca_6[%c0, %c3] : memref<1x4xf32>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca_6[%c0, %arg4] : memref<1x4xf32>
        %171 = arith.divf %169, %170 : f32
        memref.store %171, %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      memref.copy %subview, %subview_11 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32, strided<[4, 1]>>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = arith.addf %169, %cst : f32
        memref.store %170, %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      memref.copy %subview, %subview_12 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32, strided<[4, 1], offset: 16>>
      %72 = memref.load %alloca_7[%c0, %c0, %c0] : memref<1x4x4xf32>
      %73 = arith.addf %72, %cst_0 : f32
      %74 = memref.load %alloca_7[%c0, %c1, %c0] : memref<1x4x4xf32>
      %75 = arith.addf %73, %74 : f32
      %76 = memref.load %alloca_7[%c0, %c2, %c0] : memref<1x4x4xf32>
      %77 = arith.addf %75, %76 : f32
      %78 = memref.load %alloca_7[%c0, %c3, %c0] : memref<1x4x4xf32>
      %79 = arith.addf %77, %78 : f32
      memref.store %79, %alloca_4[%c0, %c0] : memref<1x4xf32>
      %80 = memref.load %alloca_7[%c0, %c0, %c1] : memref<1x4x4xf32>
      %81 = arith.addf %80, %cst_0 : f32
      %82 = memref.load %alloca_7[%c0, %c1, %c1] : memref<1x4x4xf32>
      %83 = arith.addf %81, %82 : f32
      %84 = memref.load %alloca_7[%c0, %c2, %c1] : memref<1x4x4xf32>
      %85 = arith.addf %83, %84 : f32
      %86 = memref.load %alloca_7[%c0, %c3, %c1] : memref<1x4x4xf32>
      %87 = arith.addf %85, %86 : f32
      memref.store %87, %alloca_4[%c0, %c1] : memref<1x4xf32>
      %88 = memref.load %alloca_7[%c0, %c0, %c2] : memref<1x4x4xf32>
      %89 = arith.addf %88, %cst_0 : f32
      %90 = memref.load %alloca_7[%c0, %c1, %c2] : memref<1x4x4xf32>
      %91 = arith.addf %89, %90 : f32
      %92 = memref.load %alloca_7[%c0, %c2, %c2] : memref<1x4x4xf32>
      %93 = arith.addf %91, %92 : f32
      %94 = memref.load %alloca_7[%c0, %c3, %c2] : memref<1x4x4xf32>
      %95 = arith.addf %93, %94 : f32
      memref.store %95, %alloca_4[%c0, %c2] : memref<1x4xf32>
      %96 = memref.load %alloca_7[%c0, %c0, %c3] : memref<1x4x4xf32>
      %97 = arith.addf %96, %cst_0 : f32
      %98 = memref.load %alloca_7[%c0, %c1, %c3] : memref<1x4x4xf32>
      %99 = arith.addf %97, %98 : f32
      %100 = memref.load %alloca_7[%c0, %c2, %c3] : memref<1x4x4xf32>
      %101 = arith.addf %99, %100 : f32
      %102 = memref.load %alloca_7[%c0, %c3, %c3] : memref<1x4x4xf32>
      %103 = arith.addf %101, %102 : f32
      memref.store %103, %alloca_4[%c0, %c3] : memref<1x4xf32>
      memref.copy %subview_13, %subview_14 : memref<4xf32, strided<[1]>> to memref<4xf32, strided<[1], offset: 4>>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca_4[%c0, %arg5] : memref<1x4xf32>
        %171 = arith.addf %170, %cst : f32
        %172 = arith.divf %169, %171 : f32
        memref.store %172, %alloca_7[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      memref.copy %subview_12, %subview_15 : memref<4x4xf32, strided<[4, 1], offset: 16>> to memref<4x4xf32, strided<[4, 1]>>
      memref.copy %subview_14, %subview_13 : memref<4xf32, strided<[1], offset: 4>> to memref<4xf32, strided<[1]>>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %171 = arith.mulf %169, %170 : f32
        memref.store %171, %alloca_2[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      %104 = memref.load %alloca_2[%c0, %c0, %c0] : memref<1x4x4xf32>
      %105 = arith.addf %104, %cst_0 : f32
      %106 = memref.load %alloca_2[%c0, %c1, %c0] : memref<1x4x4xf32>
      %107 = arith.addf %105, %106 : f32
      %108 = memref.load %alloca_2[%c0, %c2, %c0] : memref<1x4x4xf32>
      %109 = arith.addf %107, %108 : f32
      %110 = memref.load %alloca_2[%c0, %c3, %c0] : memref<1x4x4xf32>
      %111 = arith.addf %109, %110 : f32
      memref.store %111, %alloca_3[%c0, %c0] : memref<1x4xf32>
      %112 = memref.load %alloca_2[%c0, %c0, %c1] : memref<1x4x4xf32>
      %113 = arith.addf %112, %cst_0 : f32
      %114 = memref.load %alloca_2[%c0, %c1, %c1] : memref<1x4x4xf32>
      %115 = arith.addf %113, %114 : f32
      %116 = memref.load %alloca_2[%c0, %c2, %c1] : memref<1x4x4xf32>
      %117 = arith.addf %115, %116 : f32
      %118 = memref.load %alloca_2[%c0, %c3, %c1] : memref<1x4x4xf32>
      %119 = arith.addf %117, %118 : f32
      memref.store %119, %alloca_3[%c0, %c1] : memref<1x4xf32>
      %120 = memref.load %alloca_2[%c0, %c0, %c2] : memref<1x4x4xf32>
      %121 = arith.addf %120, %cst_0 : f32
      %122 = memref.load %alloca_2[%c0, %c1, %c2] : memref<1x4x4xf32>
      %123 = arith.addf %121, %122 : f32
      %124 = memref.load %alloca_2[%c0, %c2, %c2] : memref<1x4x4xf32>
      %125 = arith.addf %123, %124 : f32
      %126 = memref.load %alloca_2[%c0, %c3, %c2] : memref<1x4x4xf32>
      %127 = arith.addf %125, %126 : f32
      memref.store %127, %alloca_3[%c0, %c2] : memref<1x4xf32>
      %128 = memref.load %alloca_2[%c0, %c0, %c3] : memref<1x4x4xf32>
      %129 = arith.addf %128, %cst_0 : f32
      %130 = memref.load %alloca_2[%c0, %c1, %c3] : memref<1x4x4xf32>
      %131 = arith.addf %129, %130 : f32
      %132 = memref.load %alloca_2[%c0, %c2, %c3] : memref<1x4x4xf32>
      %133 = arith.addf %131, %132 : f32
      %134 = memref.load %alloca_2[%c0, %c3, %c3] : memref<1x4x4xf32>
      %135 = arith.addf %133, %134 : f32
      memref.store %135, %alloca_3[%c0, %c3] : memref<1x4xf32>
      scf.parallel (%arg4) = (%c0) to (%c4) step (%c1) {
        %169 = memref.load %alloca_3[%c0, %arg4] : memref<1x4xf32>
        %170 = memref.load %alloca_4[%c0, %arg4] : memref<1x4xf32>
        %171 = arith.addf %170, %cst : f32
        %172 = arith.divf %169, %171 : f32
        memref.store %172, %alloca_3[%c0, %arg4] : memref<1x4xf32>
        scf.reduce 
      }
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca_3[%c0, %arg5] : memref<1x4xf32>
        %171 = arith.subf %169, %170 : f32
        %172 = memref.load %alloca_4[%c0, %arg5] : memref<1x4xf32>
        %173 = arith.addf %172, %cst : f32
        %174 = arith.divf %171, %173 : f32
        memref.store %174, %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      memref.copy %subview_11, %subview_15 : memref<4x4xf32, strided<[4, 1]>> to memref<4x4xf32, strided<[4, 1]>>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %171 = arith.mulf %169, %170 : f32
        memref.store %171, %alloca_2[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      %136 = memref.load %alloca_2[%c0, %c0, %c0] : memref<1x4x4xf32>
      %137 = arith.addf %136, %cst_0 : f32
      %138 = memref.load %alloca_2[%c0, %c0, %c1] : memref<1x4x4xf32>
      %139 = arith.addf %137, %138 : f32
      %140 = memref.load %alloca_2[%c0, %c0, %c2] : memref<1x4x4xf32>
      %141 = arith.addf %139, %140 : f32
      %142 = memref.load %alloca_2[%c0, %c0, %c3] : memref<1x4x4xf32>
      %143 = arith.addf %141, %142 : f32
      memref.store %143, %alloca_6[%c0, %c0] : memref<1x4xf32>
      %144 = memref.load %alloca_2[%c0, %c1, %c0] : memref<1x4x4xf32>
      %145 = arith.addf %144, %cst_0 : f32
      %146 = memref.load %alloca_2[%c0, %c1, %c1] : memref<1x4x4xf32>
      %147 = arith.addf %145, %146 : f32
      %148 = memref.load %alloca_2[%c0, %c1, %c2] : memref<1x4x4xf32>
      %149 = arith.addf %147, %148 : f32
      %150 = memref.load %alloca_2[%c0, %c1, %c3] : memref<1x4x4xf32>
      %151 = arith.addf %149, %150 : f32
      memref.store %151, %alloca_6[%c0, %c1] : memref<1x4xf32>
      %152 = memref.load %alloca_2[%c0, %c2, %c0] : memref<1x4x4xf32>
      %153 = arith.addf %152, %cst_0 : f32
      %154 = memref.load %alloca_2[%c0, %c2, %c1] : memref<1x4x4xf32>
      %155 = arith.addf %153, %154 : f32
      %156 = memref.load %alloca_2[%c0, %c2, %c2] : memref<1x4x4xf32>
      %157 = arith.addf %155, %156 : f32
      %158 = memref.load %alloca_2[%c0, %c2, %c3] : memref<1x4x4xf32>
      %159 = arith.addf %157, %158 : f32
      memref.store %159, %alloca_6[%c0, %c2] : memref<1x4xf32>
      %160 = memref.load %alloca_2[%c0, %c3, %c0] : memref<1x4x4xf32>
      %161 = arith.addf %160, %cst_0 : f32
      %162 = memref.load %alloca_2[%c0, %c3, %c1] : memref<1x4x4xf32>
      %163 = arith.addf %161, %162 : f32
      %164 = memref.load %alloca_2[%c0, %c3, %c2] : memref<1x4x4xf32>
      %165 = arith.addf %163, %164 : f32
      %166 = memref.load %alloca_2[%c0, %c3, %c3] : memref<1x4x4xf32>
      %167 = arith.addf %165, %166 : f32
      memref.store %167, %alloca_6[%c0, %c3] : memref<1x4xf32>
      scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
        %169 = memref.load %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %170 = memref.load %alloca_6[%c0, %arg4] : memref<1x4xf32>
        %171 = arith.subf %169, %170 : f32
        %172 = memref.load %alloca[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        %173 = arith.mulf %171, %172 : f32
        memref.store %173, %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
        scf.reduce 
      }
      %168 = arith.cmpi slt, %arg3, %dim : index
      scf.for %arg4 = %c0 to %c4 step %c1 {
        scf.for %arg5 = %c0 to %c4 step %c1 {
          scf.if %168 {
            %169 = memref.load %alloca_8[%c0, %arg4, %arg5] : memref<1x4x4xf32>
            memref.store %169, %arg2[%arg3, %arg4, %arg5] : memref<?x4x4xf32>
          }
        }
      }
    }
    return
  }
}

