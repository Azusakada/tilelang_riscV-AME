module {
  func.func @tilelang_entry(%arg0: memref<1x?x24xf32>, %arg1: memref<1x?xf32>, %arg2: memref<3xf32>, %arg3: memref<24xf32>, %arg4: memref<?x4x8xbf16>, %arg5: memref<?x4xf32>, %arg6: memref<?x16xf32>, %arg7: memref<?x8xbf16>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c3 = arith.constant 3 : index
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %c24 = arith.constant 24 : index
    %c96 = arith.constant 96 : index
    %cst = arith.constant 9.99999997E-7 : f32
    %c8_i32 = arith.constant 8 : i32
    %cst_0 = arith.constant 2.000000e+00 : f32
    %cst_1 = arith.constant 1.000000e+00 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_2 = arith.constant 9.99999974E-6 : f32
    %cst_3 = arith.constant 3.200000e+01 : f32
    %c32_i32 = arith.constant 32 : i32
    %cst_4 = arith.constant 0.000000e+00 : bf16
    %cst_5 = arith.constant 0.000000e+00 : f32
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %alloca = memref.alloca() : memref<8xf32>
    %alloca_6 = memref.alloca() : memref<4x8xf32>
    %alloca_7 = memref.alloca() : memref<4xf32>
    %alloca_8 = memref.alloca() : memref<4xf32>
    %alloca_9 = memref.alloca() : memref<4xf32>
    %alloca_10 = memref.alloca() : memref<4x4xf32>
    %alloca_11 = memref.alloca() : memref<24xf32>
    %alloca_12 = memref.alloca() : memref<1xf32>
    %alloca_13 = memref.alloca() : memref<4x8xbf16>
    %alloca_14 = memref.alloca() : memref<4xf32>
    %alloca_15 = memref.alloca() : memref<24xf32>
    %dim = memref.dim %arg0, %c1 : memref<1x?x24xf32>
    scf.for %arg8 = %c0 to %dim step %c1 {
      linalg.fill ins(%cst_5 : f32) outs(%alloca_15 : memref<24xf32>)
      linalg.fill ins(%cst_5 : f32) outs(%alloca_14 : memref<4xf32>)
      linalg.fill ins(%cst_4 : bf16) outs(%alloca_13 : memref<4x8xbf16>)
      scf.for %arg9 = %c0 to %c96 step %c1 {
        linalg.fill ins(%cst_5 : f32) outs(%alloca_12 : memref<1xf32>)
        linalg.fill ins(%cst_5 : f32) outs(%alloca_11 : memref<24xf32>)
        linalg.fill ins(%cst_5 : f32) outs(%alloca_10 : memref<4x4xf32>)
        linalg.fill ins(%cst_5 : f32) outs(%alloca_9 : memref<4xf32>)
        linalg.fill ins(%cst_5 : f32) outs(%alloca_8 : memref<4xf32>)
        linalg.fill ins(%cst_5 : f32) outs(%alloca_7 : memref<4xf32>)
        %0 = arith.index_cast %arg9 : index to i32
        %1 = arith.cmpi slt, %0, %c32_i32 : i32
        scf.if %1 {
          scf.for %arg10 = %c0 to %c24 step %c1 {
            memref.store %cst_5, %alloca_11[%arg10] : memref<24xf32>
          }
          memref.store %cst_5, %alloca_12[%c0] : memref<1xf32>
          %2 = memref.load %alloca_12[%c0] : memref<1xf32>
          %3 = memref.load %arg1[%c0, %arg8] : memref<1x?xf32>
          %4 = arith.addf %2, %3 : f32
          memref.store %4, %alloca_12[%c0] : memref<1xf32>
          %5 = memref.load %alloca_12[%c0] : memref<1xf32>
          %6 = arith.divf %5, %cst_3 : f32
          %7 = arith.addf %6, %cst_2 : f32
          %8 = math.rsqrt %7 : f32
          memref.store %8, %alloca_12[%c0] : memref<1xf32>
          scf.parallel (%arg10) = (%c0) to (%c24) step (%c1) {
            memref.store %cst_5, %alloca_11[%arg10] : memref<24xf32>
            %177 = memref.load %alloca_11[%arg10] : memref<24xf32>
            %178 = memref.load %arg0[%c0, %arg8, %arg10] : memref<1x?x24xf32>
            %179 = arith.addf %177, %178 : f32
            memref.store %179, %alloca_11[%arg10] : memref<24xf32>
            %180 = memref.load %alloca_11[%arg10] : memref<24xf32>
            %181 = memref.load %alloca_12[%c0] : memref<1xf32>
            %182 = arith.mulf %180, %181 : f32
            memref.store %182, %alloca_11[%arg10] : memref<24xf32>
            scf.reduce 
          }
          memref.copy %alloca_11, %alloca_15 : memref<24xf32> to memref<24xf32>
          scf.parallel (%arg10) = (%c0) to (%c4) step (%c1) {
            %177 = arith.index_cast %arg10 : index to i32
            %178 = arith.addi %177, %c4_i32 : i32
            %179 = arith.index_cast %178 : i32 to index
            %180 = memref.load %alloca_15[%179] : memref<24xf32>
            %181 = memref.load %arg2[%c1] : memref<3xf32>
            %182 = arith.mulf %180, %181 : f32
            %183 = memref.load %arg3[%179] : memref<24xf32>
            %184 = arith.addf %182, %183 : f32
            %185 = arith.subf %cst_5, %184 : f32
            %186 = math.exp %185 : f32
            %187 = arith.addf %186, %cst_1 : f32
            %188 = arith.divf %cst_1, %187 : f32
            %189 = arith.mulf %188, %cst_0 : f32
            memref.store %189, %arg5[%arg8, %arg10] : memref<?x4xf32>
            scf.reduce 
          }
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = arith.index_cast %arg10 : index to i32
            %178 = arith.muli %177, %c4_i32 : i32
            %179 = arith.index_cast %arg11 : index to i32
            %180 = arith.addi %178, %179 : i32
            %181 = arith.addi %180, %c8_i32 : i32
            %182 = arith.index_cast %181 : i32 to index
            %183 = memref.load %alloca_15[%182] : memref<24xf32>
            %184 = memref.load %arg2[%c2] : memref<3xf32>
            %185 = arith.mulf %183, %184 : f32
            %186 = memref.load %arg3[%182] : memref<24xf32>
            %187 = arith.addf %185, %186 : f32
            memref.store %187, %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            scf.reduce 
          }
          %9 = memref.load %alloca_10[%c0, %c0] : memref<4x4xf32>
          %10 = memref.load %alloca_10[%c0, %c1] : memref<4x4xf32>
          %11 = arith.cmpf ogt, %9, %10 : f32
          %12 = arith.select %11, %9, %10 : f32
          %13 = memref.load %alloca_10[%c0, %c2] : memref<4x4xf32>
          %14 = arith.cmpf ogt, %12, %13 : f32
          %15 = arith.select %14, %12, %13 : f32
          %16 = memref.load %alloca_10[%c0, %c3] : memref<4x4xf32>
          %17 = arith.cmpf ogt, %15, %16 : f32
          %18 = arith.select %17, %15, %16 : f32
          memref.store %18, %alloca_7[%c0] : memref<4xf32>
          %19 = memref.load %alloca_10[%c1, %c0] : memref<4x4xf32>
          %20 = memref.load %alloca_10[%c1, %c1] : memref<4x4xf32>
          %21 = arith.cmpf ogt, %19, %20 : f32
          %22 = arith.select %21, %19, %20 : f32
          %23 = memref.load %alloca_10[%c1, %c2] : memref<4x4xf32>
          %24 = arith.cmpf ogt, %22, %23 : f32
          %25 = arith.select %24, %22, %23 : f32
          %26 = memref.load %alloca_10[%c1, %c3] : memref<4x4xf32>
          %27 = arith.cmpf ogt, %25, %26 : f32
          %28 = arith.select %27, %25, %26 : f32
          memref.store %28, %alloca_7[%c1] : memref<4xf32>
          %29 = memref.load %alloca_10[%c2, %c0] : memref<4x4xf32>
          %30 = memref.load %alloca_10[%c2, %c1] : memref<4x4xf32>
          %31 = arith.cmpf ogt, %29, %30 : f32
          %32 = arith.select %31, %29, %30 : f32
          %33 = memref.load %alloca_10[%c2, %c2] : memref<4x4xf32>
          %34 = arith.cmpf ogt, %32, %33 : f32
          %35 = arith.select %34, %32, %33 : f32
          %36 = memref.load %alloca_10[%c2, %c3] : memref<4x4xf32>
          %37 = arith.cmpf ogt, %35, %36 : f32
          %38 = arith.select %37, %35, %36 : f32
          memref.store %38, %alloca_7[%c2] : memref<4xf32>
          %39 = memref.load %alloca_10[%c3, %c0] : memref<4x4xf32>
          %40 = memref.load %alloca_10[%c3, %c1] : memref<4x4xf32>
          %41 = arith.cmpf ogt, %39, %40 : f32
          %42 = arith.select %41, %39, %40 : f32
          %43 = memref.load %alloca_10[%c3, %c2] : memref<4x4xf32>
          %44 = arith.cmpf ogt, %42, %43 : f32
          %45 = arith.select %44, %42, %43 : f32
          %46 = memref.load %alloca_10[%c3, %c3] : memref<4x4xf32>
          %47 = arith.cmpf ogt, %45, %46 : f32
          %48 = arith.select %47, %45, %46 : f32
          memref.store %48, %alloca_7[%c3] : memref<4xf32>
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = memref.load %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            %178 = memref.load %alloca_7[%arg10] : memref<4xf32>
            %179 = arith.subf %177, %178 : f32
            %180 = math.exp %179 : f32
            memref.store %180, %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            scf.reduce 
          }
          %49 = memref.load %alloca_10[%c0, %c0] : memref<4x4xf32>
          %50 = arith.addf %49, %cst_5 : f32
          %51 = memref.load %alloca_10[%c0, %c1] : memref<4x4xf32>
          %52 = arith.addf %50, %51 : f32
          %53 = memref.load %alloca_10[%c0, %c2] : memref<4x4xf32>
          %54 = arith.addf %52, %53 : f32
          %55 = memref.load %alloca_10[%c0, %c3] : memref<4x4xf32>
          %56 = arith.addf %54, %55 : f32
          memref.store %56, %alloca_9[%c0] : memref<4xf32>
          %57 = memref.load %alloca_10[%c1, %c0] : memref<4x4xf32>
          %58 = arith.addf %57, %cst_5 : f32
          %59 = memref.load %alloca_10[%c1, %c1] : memref<4x4xf32>
          %60 = arith.addf %58, %59 : f32
          %61 = memref.load %alloca_10[%c1, %c2] : memref<4x4xf32>
          %62 = arith.addf %60, %61 : f32
          %63 = memref.load %alloca_10[%c1, %c3] : memref<4x4xf32>
          %64 = arith.addf %62, %63 : f32
          memref.store %64, %alloca_9[%c1] : memref<4xf32>
          %65 = memref.load %alloca_10[%c2, %c0] : memref<4x4xf32>
          %66 = arith.addf %65, %cst_5 : f32
          %67 = memref.load %alloca_10[%c2, %c1] : memref<4x4xf32>
          %68 = arith.addf %66, %67 : f32
          %69 = memref.load %alloca_10[%c2, %c2] : memref<4x4xf32>
          %70 = arith.addf %68, %69 : f32
          %71 = memref.load %alloca_10[%c2, %c3] : memref<4x4xf32>
          %72 = arith.addf %70, %71 : f32
          memref.store %72, %alloca_9[%c2] : memref<4xf32>
          %73 = memref.load %alloca_10[%c3, %c0] : memref<4x4xf32>
          %74 = arith.addf %73, %cst_5 : f32
          %75 = memref.load %alloca_10[%c3, %c1] : memref<4x4xf32>
          %76 = arith.addf %74, %75 : f32
          %77 = memref.load %alloca_10[%c3, %c2] : memref<4x4xf32>
          %78 = arith.addf %76, %77 : f32
          %79 = memref.load %alloca_10[%c3, %c3] : memref<4x4xf32>
          %80 = arith.addf %78, %79 : f32
          memref.store %80, %alloca_9[%c3] : memref<4xf32>
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = memref.load %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            %178 = memref.load %alloca_9[%arg10] : memref<4xf32>
            %179 = arith.divf %177, %178 : f32
            %180 = arith.addf %179, %cst : f32
            memref.store %180, %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            scf.reduce 
          }
          %81 = memref.load %alloca_10[%c0, %c0] : memref<4x4xf32>
          %82 = arith.addf %81, %cst_5 : f32
          %83 = memref.load %alloca_10[%c1, %c0] : memref<4x4xf32>
          %84 = arith.addf %82, %83 : f32
          %85 = memref.load %alloca_10[%c2, %c0] : memref<4x4xf32>
          %86 = arith.addf %84, %85 : f32
          %87 = memref.load %alloca_10[%c3, %c0] : memref<4x4xf32>
          %88 = arith.addf %86, %87 : f32
          memref.store %88, %alloca_8[%c0] : memref<4xf32>
          %89 = memref.load %alloca_10[%c0, %c1] : memref<4x4xf32>
          %90 = arith.addf %89, %cst_5 : f32
          %91 = memref.load %alloca_10[%c1, %c1] : memref<4x4xf32>
          %92 = arith.addf %90, %91 : f32
          %93 = memref.load %alloca_10[%c2, %c1] : memref<4x4xf32>
          %94 = arith.addf %92, %93 : f32
          %95 = memref.load %alloca_10[%c3, %c1] : memref<4x4xf32>
          %96 = arith.addf %94, %95 : f32
          memref.store %96, %alloca_8[%c1] : memref<4xf32>
          %97 = memref.load %alloca_10[%c0, %c2] : memref<4x4xf32>
          %98 = arith.addf %97, %cst_5 : f32
          %99 = memref.load %alloca_10[%c1, %c2] : memref<4x4xf32>
          %100 = arith.addf %98, %99 : f32
          %101 = memref.load %alloca_10[%c2, %c2] : memref<4x4xf32>
          %102 = arith.addf %100, %101 : f32
          %103 = memref.load %alloca_10[%c3, %c2] : memref<4x4xf32>
          %104 = arith.addf %102, %103 : f32
          memref.store %104, %alloca_8[%c2] : memref<4xf32>
          %105 = memref.load %alloca_10[%c0, %c3] : memref<4x4xf32>
          %106 = arith.addf %105, %cst_5 : f32
          %107 = memref.load %alloca_10[%c1, %c3] : memref<4x4xf32>
          %108 = arith.addf %106, %107 : f32
          %109 = memref.load %alloca_10[%c2, %c3] : memref<4x4xf32>
          %110 = arith.addf %108, %109 : f32
          %111 = memref.load %alloca_10[%c3, %c3] : memref<4x4xf32>
          %112 = arith.addf %110, %111 : f32
          memref.store %112, %alloca_8[%c3] : memref<4xf32>
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = memref.load %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            %178 = memref.load %alloca_8[%arg11] : memref<4xf32>
            %179 = arith.addf %178, %cst : f32
            %180 = arith.divf %177, %179 : f32
            memref.store %180, %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            scf.reduce 
          }
          %113 = memref.load %alloca_10[%c0, %c0] : memref<4x4xf32>
          %114 = arith.addf %113, %cst_5 : f32
          %115 = memref.load %alloca_10[%c0, %c1] : memref<4x4xf32>
          %116 = arith.addf %114, %115 : f32
          %117 = memref.load %alloca_10[%c0, %c2] : memref<4x4xf32>
          %118 = arith.addf %116, %117 : f32
          %119 = memref.load %alloca_10[%c0, %c3] : memref<4x4xf32>
          %120 = arith.addf %118, %119 : f32
          memref.store %120, %alloca_9[%c0] : memref<4xf32>
          %121 = memref.load %alloca_10[%c1, %c0] : memref<4x4xf32>
          %122 = arith.addf %121, %cst_5 : f32
          %123 = memref.load %alloca_10[%c1, %c1] : memref<4x4xf32>
          %124 = arith.addf %122, %123 : f32
          %125 = memref.load %alloca_10[%c1, %c2] : memref<4x4xf32>
          %126 = arith.addf %124, %125 : f32
          %127 = memref.load %alloca_10[%c1, %c3] : memref<4x4xf32>
          %128 = arith.addf %126, %127 : f32
          memref.store %128, %alloca_9[%c1] : memref<4xf32>
          %129 = memref.load %alloca_10[%c2, %c0] : memref<4x4xf32>
          %130 = arith.addf %129, %cst_5 : f32
          %131 = memref.load %alloca_10[%c2, %c1] : memref<4x4xf32>
          %132 = arith.addf %130, %131 : f32
          %133 = memref.load %alloca_10[%c2, %c2] : memref<4x4xf32>
          %134 = arith.addf %132, %133 : f32
          %135 = memref.load %alloca_10[%c2, %c3] : memref<4x4xf32>
          %136 = arith.addf %134, %135 : f32
          memref.store %136, %alloca_9[%c2] : memref<4xf32>
          %137 = memref.load %alloca_10[%c3, %c0] : memref<4x4xf32>
          %138 = arith.addf %137, %cst_5 : f32
          %139 = memref.load %alloca_10[%c3, %c1] : memref<4x4xf32>
          %140 = arith.addf %138, %139 : f32
          %141 = memref.load %alloca_10[%c3, %c2] : memref<4x4xf32>
          %142 = arith.addf %140, %141 : f32
          %143 = memref.load %alloca_10[%c3, %c3] : memref<4x4xf32>
          %144 = arith.addf %142, %143 : f32
          memref.store %144, %alloca_9[%c3] : memref<4xf32>
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = memref.load %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            %178 = memref.load %alloca_9[%arg10] : memref<4xf32>
            %179 = arith.addf %178, %cst : f32
            %180 = arith.divf %177, %179 : f32
            memref.store %180, %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            scf.reduce 
          }
          %145 = memref.load %alloca_10[%c0, %c0] : memref<4x4xf32>
          %146 = arith.addf %145, %cst_5 : f32
          %147 = memref.load %alloca_10[%c1, %c0] : memref<4x4xf32>
          %148 = arith.addf %146, %147 : f32
          %149 = memref.load %alloca_10[%c2, %c0] : memref<4x4xf32>
          %150 = arith.addf %148, %149 : f32
          %151 = memref.load %alloca_10[%c3, %c0] : memref<4x4xf32>
          %152 = arith.addf %150, %151 : f32
          memref.store %152, %alloca_8[%c0] : memref<4xf32>
          %153 = memref.load %alloca_10[%c0, %c1] : memref<4x4xf32>
          %154 = arith.addf %153, %cst_5 : f32
          %155 = memref.load %alloca_10[%c1, %c1] : memref<4x4xf32>
          %156 = arith.addf %154, %155 : f32
          %157 = memref.load %alloca_10[%c2, %c1] : memref<4x4xf32>
          %158 = arith.addf %156, %157 : f32
          %159 = memref.load %alloca_10[%c3, %c1] : memref<4x4xf32>
          %160 = arith.addf %158, %159 : f32
          memref.store %160, %alloca_8[%c1] : memref<4xf32>
          %161 = memref.load %alloca_10[%c0, %c2] : memref<4x4xf32>
          %162 = arith.addf %161, %cst_5 : f32
          %163 = memref.load %alloca_10[%c1, %c2] : memref<4x4xf32>
          %164 = arith.addf %162, %163 : f32
          %165 = memref.load %alloca_10[%c2, %c2] : memref<4x4xf32>
          %166 = arith.addf %164, %165 : f32
          %167 = memref.load %alloca_10[%c3, %c2] : memref<4x4xf32>
          %168 = arith.addf %166, %167 : f32
          memref.store %168, %alloca_8[%c2] : memref<4xf32>
          %169 = memref.load %alloca_10[%c0, %c3] : memref<4x4xf32>
          %170 = arith.addf %169, %cst_5 : f32
          %171 = memref.load %alloca_10[%c1, %c3] : memref<4x4xf32>
          %172 = arith.addf %170, %171 : f32
          %173 = memref.load %alloca_10[%c2, %c3] : memref<4x4xf32>
          %174 = arith.addf %172, %173 : f32
          %175 = memref.load %alloca_10[%c3, %c3] : memref<4x4xf32>
          %176 = arith.addf %174, %175 : f32
          memref.store %176, %alloca_8[%c3] : memref<4xf32>
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = memref.load %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            %178 = memref.load %alloca_8[%arg11] : memref<4xf32>
            %179 = arith.addf %178, %cst : f32
            %180 = arith.divf %177, %179 : f32
            memref.store %180, %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            scf.reduce 
          }
          scf.parallel (%arg10, %arg11) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
            %177 = arith.index_cast %arg10 : index to i32
            %178 = arith.muli %177, %c4_i32 : i32
            %179 = arith.index_cast %arg11 : index to i32
            %180 = arith.addi %178, %179 : i32
            %181 = arith.index_cast %180 : i32 to index
            %182 = memref.load %alloca_10[%arg10, %arg11] : memref<4x4xf32>
            memref.store %182, %arg6[%arg8, %181] : memref<?x16xf32>
            scf.reduce 
          }
        } else {
          scf.parallel (%arg10) = (%c0) to (%c4) step (%c1) {
            %2 = memref.load %alloca_15[%arg10] : memref<24xf32>
            %3 = memref.load %arg2[%c0] : memref<3xf32>
            %4 = arith.mulf %2, %3 : f32
            %5 = memref.load %arg3[%arg10] : memref<24xf32>
            %6 = arith.addf %4, %5 : f32
            %7 = arith.subf %cst_5, %6 : f32
            %8 = math.exp %7 : f32
            %9 = arith.addf %8, %cst_1 : f32
            %10 = arith.divf %cst_1, %9 : f32
            %11 = arith.addf %10, %cst : f32
            memref.store %11, %alloca_14[%arg10] : memref<4xf32>
            scf.reduce 
          }
        }
      }
      scf.for %arg9 = %c0 to %c96 step %c1 {
        linalg.fill ins(%cst_5 : f32) outs(%alloca_6 : memref<4x8xf32>)
        linalg.fill ins(%cst_5 : f32) outs(%alloca : memref<8xf32>)
        %0 = arith.index_cast %arg9 : index to i32
        %1 = arith.cmpi slt, %0, %c32_i32 : i32
        scf.if %1 {
        } else {
          scf.for %arg10 = %c0 to %c4 step %c1 {
            scf.for %arg11 = %c0 to %c8 step %c1 {
              %3 = arith.cmpi slt, %arg8, %dim : index
              %4 = scf.if %3 -> (bf16) {
                %5 = memref.load %arg4[%arg8, %arg10, %arg11] : memref<?x4x8xbf16>
                scf.yield %5 : bf16
              } else {
                scf.yield %cst_4 : bf16
              }
              memref.store %4, %alloca_13[%arg10, %arg11] : memref<4x8xbf16>
            }
          }
          scf.for %arg10 = %c0 to %c4 step %c1 {
            scf.for %arg11 = %c0 to %c8 step %c1 {
              %3 = memref.load %alloca_13[%arg10, %arg11] : memref<4x8xbf16>
              %4 = arith.extf %3 : bf16 to f32
              memref.store %4, %alloca_6[%arg10, %arg11] : memref<4x8xf32>
            }
          }
          scf.for %arg10 = %c0 to %c8 step %c1 {
            memref.store %cst_5, %alloca[%arg10] : memref<8xf32>
          }
          scf.for %arg10 = %c0 to %c4 step %c1 {
            %3 = memref.load %alloca_14[%arg10] : memref<4xf32>
            scf.parallel (%arg11) = (%c0) to (%c8) step (%c1) {
              %4 = memref.load %alloca[%arg11] : memref<8xf32>
              %5 = memref.load %alloca_6[%arg10, %arg11] : memref<4x8xf32>
              %6 = arith.mulf %3, %5 : f32
              %7 = arith.addf %4, %6 : f32
              memref.store %7, %alloca[%arg11] : memref<8xf32>
              scf.reduce 
            }
          }
          %2 = arith.cmpi slt, %arg8, %dim : index
          scf.for %arg10 = %c0 to %c8 step %c1 {
            scf.if %2 {
              %3 = memref.load %alloca[%arg10] : memref<8xf32>
              %4 = arith.truncf %3 : f32 to bf16
              memref.store %4, %arg7[%arg8, %arg10] : memref<?x8xbf16>
            }
          }
        }
      }
    }
    return
  }
}

