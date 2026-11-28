module {
  func.func @tilelang_entry(%arg0: memref<?x4x4xf32>, %arg1: memref<?x4x4xf32>) attributes {llvm.emit_c_interface} {
    %c3 = arith.constant 3 : index
    %c4 = arith.constant 4 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 9.99999997E-7 : f32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c2_i32 = arith.constant 2 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<2x4xf32>
    %alloca_1 = memref.alloca() : memref<2x4xf32>
    %alloca_2 = memref.alloca() : memref<2x4xf32>
    %alloca_3 = memref.alloca() : memref<2x4x4xf32>
    %dim = memref.dim %arg0, %c0 : memref<?x4x4xf32>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c1_i32 : i32
    %2 = arith.floordivsi %1, %c2_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    scf.for %arg2 = %c0 to %3 step %c1 {
      linalg.fill ins(%cst_0 : f32) outs(%alloca_3 : memref<2x4x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_2 : memref<2x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_1 : memref<2x4xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca : memref<2x4xf32>)
      %4 = arith.index_cast %arg2 : index to i32
      %5 = arith.muli %4, %c2_i32 : i32
      %6 = arith.index_cast %5 : i32 to index
      scf.for %arg3 = %c0 to %c2 step %c1 {
        %215 = arith.addi %arg3, %6 : index
        scf.for %arg4 = %c0 to %c4 step %c1 {
          scf.for %arg5 = %c0 to %c4 step %c1 {
            %216 = arith.cmpi slt, %215, %dim : index
            %217 = scf.if %216 -> (f32) {
              %218 = memref.load %arg0[%215, %arg4, %arg5] : memref<?x4x4xf32>
              scf.yield %218 : f32
            } else {
              scf.yield %cst_0 : f32
            }
            memref.store %217, %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
          }
        }
      }
      %7 = memref.load %alloca_3[%c0, %c0, %c0] : memref<2x4x4xf32>
      %8 = memref.load %alloca_3[%c0, %c0, %c1] : memref<2x4x4xf32>
      %9 = arith.cmpf ogt, %7, %8 : f32
      %10 = arith.select %9, %7, %8 : f32
      %11 = memref.load %alloca_3[%c0, %c0, %c2] : memref<2x4x4xf32>
      %12 = arith.cmpf ogt, %10, %11 : f32
      %13 = arith.select %12, %10, %11 : f32
      %14 = memref.load %alloca_3[%c0, %c0, %c3] : memref<2x4x4xf32>
      %15 = arith.cmpf ogt, %13, %14 : f32
      %16 = arith.select %15, %13, %14 : f32
      memref.store %16, %alloca[%c0, %c0] : memref<2x4xf32>
      %17 = memref.load %alloca_3[%c0, %c1, %c0] : memref<2x4x4xf32>
      %18 = memref.load %alloca_3[%c0, %c1, %c1] : memref<2x4x4xf32>
      %19 = arith.cmpf ogt, %17, %18 : f32
      %20 = arith.select %19, %17, %18 : f32
      %21 = memref.load %alloca_3[%c0, %c1, %c2] : memref<2x4x4xf32>
      %22 = arith.cmpf ogt, %20, %21 : f32
      %23 = arith.select %22, %20, %21 : f32
      %24 = memref.load %alloca_3[%c0, %c1, %c3] : memref<2x4x4xf32>
      %25 = arith.cmpf ogt, %23, %24 : f32
      %26 = arith.select %25, %23, %24 : f32
      memref.store %26, %alloca[%c0, %c1] : memref<2x4xf32>
      %27 = memref.load %alloca_3[%c0, %c2, %c0] : memref<2x4x4xf32>
      %28 = memref.load %alloca_3[%c0, %c2, %c1] : memref<2x4x4xf32>
      %29 = arith.cmpf ogt, %27, %28 : f32
      %30 = arith.select %29, %27, %28 : f32
      %31 = memref.load %alloca_3[%c0, %c2, %c2] : memref<2x4x4xf32>
      %32 = arith.cmpf ogt, %30, %31 : f32
      %33 = arith.select %32, %30, %31 : f32
      %34 = memref.load %alloca_3[%c0, %c2, %c3] : memref<2x4x4xf32>
      %35 = arith.cmpf ogt, %33, %34 : f32
      %36 = arith.select %35, %33, %34 : f32
      memref.store %36, %alloca[%c0, %c2] : memref<2x4xf32>
      %37 = memref.load %alloca_3[%c0, %c3, %c0] : memref<2x4x4xf32>
      %38 = memref.load %alloca_3[%c0, %c3, %c1] : memref<2x4x4xf32>
      %39 = arith.cmpf ogt, %37, %38 : f32
      %40 = arith.select %39, %37, %38 : f32
      %41 = memref.load %alloca_3[%c0, %c3, %c2] : memref<2x4x4xf32>
      %42 = arith.cmpf ogt, %40, %41 : f32
      %43 = arith.select %42, %40, %41 : f32
      %44 = memref.load %alloca_3[%c0, %c3, %c3] : memref<2x4x4xf32>
      %45 = arith.cmpf ogt, %43, %44 : f32
      %46 = arith.select %45, %43, %44 : f32
      memref.store %46, %alloca[%c0, %c3] : memref<2x4xf32>
      %47 = memref.load %alloca_3[%c1, %c0, %c0] : memref<2x4x4xf32>
      %48 = memref.load %alloca_3[%c1, %c0, %c1] : memref<2x4x4xf32>
      %49 = arith.cmpf ogt, %47, %48 : f32
      %50 = arith.select %49, %47, %48 : f32
      %51 = memref.load %alloca_3[%c1, %c0, %c2] : memref<2x4x4xf32>
      %52 = arith.cmpf ogt, %50, %51 : f32
      %53 = arith.select %52, %50, %51 : f32
      %54 = memref.load %alloca_3[%c1, %c0, %c3] : memref<2x4x4xf32>
      %55 = arith.cmpf ogt, %53, %54 : f32
      %56 = arith.select %55, %53, %54 : f32
      memref.store %56, %alloca[%c1, %c0] : memref<2x4xf32>
      %57 = memref.load %alloca_3[%c1, %c1, %c0] : memref<2x4x4xf32>
      %58 = memref.load %alloca_3[%c1, %c1, %c1] : memref<2x4x4xf32>
      %59 = arith.cmpf ogt, %57, %58 : f32
      %60 = arith.select %59, %57, %58 : f32
      %61 = memref.load %alloca_3[%c1, %c1, %c2] : memref<2x4x4xf32>
      %62 = arith.cmpf ogt, %60, %61 : f32
      %63 = arith.select %62, %60, %61 : f32
      %64 = memref.load %alloca_3[%c1, %c1, %c3] : memref<2x4x4xf32>
      %65 = arith.cmpf ogt, %63, %64 : f32
      %66 = arith.select %65, %63, %64 : f32
      memref.store %66, %alloca[%c1, %c1] : memref<2x4xf32>
      %67 = memref.load %alloca_3[%c1, %c2, %c0] : memref<2x4x4xf32>
      %68 = memref.load %alloca_3[%c1, %c2, %c1] : memref<2x4x4xf32>
      %69 = arith.cmpf ogt, %67, %68 : f32
      %70 = arith.select %69, %67, %68 : f32
      %71 = memref.load %alloca_3[%c1, %c2, %c2] : memref<2x4x4xf32>
      %72 = arith.cmpf ogt, %70, %71 : f32
      %73 = arith.select %72, %70, %71 : f32
      %74 = memref.load %alloca_3[%c1, %c2, %c3] : memref<2x4x4xf32>
      %75 = arith.cmpf ogt, %73, %74 : f32
      %76 = arith.select %75, %73, %74 : f32
      memref.store %76, %alloca[%c1, %c2] : memref<2x4xf32>
      %77 = memref.load %alloca_3[%c1, %c3, %c0] : memref<2x4x4xf32>
      %78 = memref.load %alloca_3[%c1, %c3, %c1] : memref<2x4x4xf32>
      %79 = arith.cmpf ogt, %77, %78 : f32
      %80 = arith.select %79, %77, %78 : f32
      %81 = memref.load %alloca_3[%c1, %c3, %c2] : memref<2x4x4xf32>
      %82 = arith.cmpf ogt, %80, %81 : f32
      %83 = arith.select %82, %80, %81 : f32
      %84 = memref.load %alloca_3[%c1, %c3, %c3] : memref<2x4x4xf32>
      %85 = arith.cmpf ogt, %83, %84 : f32
      %86 = arith.select %85, %83, %84 : f32
      memref.store %86, %alloca[%c1, %c3] : memref<2x4xf32>
      scf.parallel (%arg3, %arg4, %arg5) = (%c0, %c0, %c0) to (%c2, %c4, %c4) step (%c1, %c1, %c1) {
        %215 = memref.load %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
        %216 = memref.load %alloca[%arg3, %arg4] : memref<2x4xf32>
        %217 = arith.subf %215, %216 : f32
        %218 = math.exp %217 : f32
        memref.store %218, %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
        scf.reduce 
      }
      %87 = memref.load %alloca_3[%c0, %c0, %c0] : memref<2x4x4xf32>
      %88 = arith.addf %87, %cst_0 : f32
      %89 = memref.load %alloca_3[%c0, %c0, %c1] : memref<2x4x4xf32>
      %90 = arith.addf %88, %89 : f32
      %91 = memref.load %alloca_3[%c0, %c0, %c2] : memref<2x4x4xf32>
      %92 = arith.addf %90, %91 : f32
      %93 = memref.load %alloca_3[%c0, %c0, %c3] : memref<2x4x4xf32>
      %94 = arith.addf %92, %93 : f32
      memref.store %94, %alloca_2[%c0, %c0] : memref<2x4xf32>
      %95 = memref.load %alloca_3[%c0, %c1, %c0] : memref<2x4x4xf32>
      %96 = arith.addf %95, %cst_0 : f32
      %97 = memref.load %alloca_3[%c0, %c1, %c1] : memref<2x4x4xf32>
      %98 = arith.addf %96, %97 : f32
      %99 = memref.load %alloca_3[%c0, %c1, %c2] : memref<2x4x4xf32>
      %100 = arith.addf %98, %99 : f32
      %101 = memref.load %alloca_3[%c0, %c1, %c3] : memref<2x4x4xf32>
      %102 = arith.addf %100, %101 : f32
      memref.store %102, %alloca_2[%c0, %c1] : memref<2x4xf32>
      %103 = memref.load %alloca_3[%c0, %c2, %c0] : memref<2x4x4xf32>
      %104 = arith.addf %103, %cst_0 : f32
      %105 = memref.load %alloca_3[%c0, %c2, %c1] : memref<2x4x4xf32>
      %106 = arith.addf %104, %105 : f32
      %107 = memref.load %alloca_3[%c0, %c2, %c2] : memref<2x4x4xf32>
      %108 = arith.addf %106, %107 : f32
      %109 = memref.load %alloca_3[%c0, %c2, %c3] : memref<2x4x4xf32>
      %110 = arith.addf %108, %109 : f32
      memref.store %110, %alloca_2[%c0, %c2] : memref<2x4xf32>
      %111 = memref.load %alloca_3[%c0, %c3, %c0] : memref<2x4x4xf32>
      %112 = arith.addf %111, %cst_0 : f32
      %113 = memref.load %alloca_3[%c0, %c3, %c1] : memref<2x4x4xf32>
      %114 = arith.addf %112, %113 : f32
      %115 = memref.load %alloca_3[%c0, %c3, %c2] : memref<2x4x4xf32>
      %116 = arith.addf %114, %115 : f32
      %117 = memref.load %alloca_3[%c0, %c3, %c3] : memref<2x4x4xf32>
      %118 = arith.addf %116, %117 : f32
      memref.store %118, %alloca_2[%c0, %c3] : memref<2x4xf32>
      %119 = memref.load %alloca_3[%c1, %c0, %c0] : memref<2x4x4xf32>
      %120 = arith.addf %119, %cst_0 : f32
      %121 = memref.load %alloca_3[%c1, %c0, %c1] : memref<2x4x4xf32>
      %122 = arith.addf %120, %121 : f32
      %123 = memref.load %alloca_3[%c1, %c0, %c2] : memref<2x4x4xf32>
      %124 = arith.addf %122, %123 : f32
      %125 = memref.load %alloca_3[%c1, %c0, %c3] : memref<2x4x4xf32>
      %126 = arith.addf %124, %125 : f32
      memref.store %126, %alloca_2[%c1, %c0] : memref<2x4xf32>
      %127 = memref.load %alloca_3[%c1, %c1, %c0] : memref<2x4x4xf32>
      %128 = arith.addf %127, %cst_0 : f32
      %129 = memref.load %alloca_3[%c1, %c1, %c1] : memref<2x4x4xf32>
      %130 = arith.addf %128, %129 : f32
      %131 = memref.load %alloca_3[%c1, %c1, %c2] : memref<2x4x4xf32>
      %132 = arith.addf %130, %131 : f32
      %133 = memref.load %alloca_3[%c1, %c1, %c3] : memref<2x4x4xf32>
      %134 = arith.addf %132, %133 : f32
      memref.store %134, %alloca_2[%c1, %c1] : memref<2x4xf32>
      %135 = memref.load %alloca_3[%c1, %c2, %c0] : memref<2x4x4xf32>
      %136 = arith.addf %135, %cst_0 : f32
      %137 = memref.load %alloca_3[%c1, %c2, %c1] : memref<2x4x4xf32>
      %138 = arith.addf %136, %137 : f32
      %139 = memref.load %alloca_3[%c1, %c2, %c2] : memref<2x4x4xf32>
      %140 = arith.addf %138, %139 : f32
      %141 = memref.load %alloca_3[%c1, %c2, %c3] : memref<2x4x4xf32>
      %142 = arith.addf %140, %141 : f32
      memref.store %142, %alloca_2[%c1, %c2] : memref<2x4xf32>
      %143 = memref.load %alloca_3[%c1, %c3, %c0] : memref<2x4x4xf32>
      %144 = arith.addf %143, %cst_0 : f32
      %145 = memref.load %alloca_3[%c1, %c3, %c1] : memref<2x4x4xf32>
      %146 = arith.addf %144, %145 : f32
      %147 = memref.load %alloca_3[%c1, %c3, %c2] : memref<2x4x4xf32>
      %148 = arith.addf %146, %147 : f32
      %149 = memref.load %alloca_3[%c1, %c3, %c3] : memref<2x4x4xf32>
      %150 = arith.addf %148, %149 : f32
      memref.store %150, %alloca_2[%c1, %c3] : memref<2x4xf32>
      scf.parallel (%arg3, %arg4, %arg5) = (%c0, %c0, %c0) to (%c2, %c4, %c4) step (%c1, %c1, %c1) {
        %215 = memref.load %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
        %216 = memref.load %alloca_2[%arg3, %arg4] : memref<2x4xf32>
        %217 = arith.divf %215, %216 : f32
        %218 = arith.addf %217, %cst : f32
        memref.store %218, %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
        scf.reduce 
      }
      %151 = memref.load %alloca_3[%c0, %c0, %c0] : memref<2x4x4xf32>
      %152 = arith.addf %151, %cst_0 : f32
      %153 = memref.load %alloca_3[%c0, %c1, %c0] : memref<2x4x4xf32>
      %154 = arith.addf %152, %153 : f32
      %155 = memref.load %alloca_3[%c0, %c2, %c0] : memref<2x4x4xf32>
      %156 = arith.addf %154, %155 : f32
      %157 = memref.load %alloca_3[%c0, %c3, %c0] : memref<2x4x4xf32>
      %158 = arith.addf %156, %157 : f32
      memref.store %158, %alloca_1[%c0, %c0] : memref<2x4xf32>
      %159 = memref.load %alloca_3[%c0, %c0, %c1] : memref<2x4x4xf32>
      %160 = arith.addf %159, %cst_0 : f32
      %161 = memref.load %alloca_3[%c0, %c1, %c1] : memref<2x4x4xf32>
      %162 = arith.addf %160, %161 : f32
      %163 = memref.load %alloca_3[%c0, %c2, %c1] : memref<2x4x4xf32>
      %164 = arith.addf %162, %163 : f32
      %165 = memref.load %alloca_3[%c0, %c3, %c1] : memref<2x4x4xf32>
      %166 = arith.addf %164, %165 : f32
      memref.store %166, %alloca_1[%c0, %c1] : memref<2x4xf32>
      %167 = memref.load %alloca_3[%c0, %c0, %c2] : memref<2x4x4xf32>
      %168 = arith.addf %167, %cst_0 : f32
      %169 = memref.load %alloca_3[%c0, %c1, %c2] : memref<2x4x4xf32>
      %170 = arith.addf %168, %169 : f32
      %171 = memref.load %alloca_3[%c0, %c2, %c2] : memref<2x4x4xf32>
      %172 = arith.addf %170, %171 : f32
      %173 = memref.load %alloca_3[%c0, %c3, %c2] : memref<2x4x4xf32>
      %174 = arith.addf %172, %173 : f32
      memref.store %174, %alloca_1[%c0, %c2] : memref<2x4xf32>
      %175 = memref.load %alloca_3[%c0, %c0, %c3] : memref<2x4x4xf32>
      %176 = arith.addf %175, %cst_0 : f32
      %177 = memref.load %alloca_3[%c0, %c1, %c3] : memref<2x4x4xf32>
      %178 = arith.addf %176, %177 : f32
      %179 = memref.load %alloca_3[%c0, %c2, %c3] : memref<2x4x4xf32>
      %180 = arith.addf %178, %179 : f32
      %181 = memref.load %alloca_3[%c0, %c3, %c3] : memref<2x4x4xf32>
      %182 = arith.addf %180, %181 : f32
      memref.store %182, %alloca_1[%c0, %c3] : memref<2x4xf32>
      %183 = memref.load %alloca_3[%c1, %c0, %c0] : memref<2x4x4xf32>
      %184 = arith.addf %183, %cst_0 : f32
      %185 = memref.load %alloca_3[%c1, %c1, %c0] : memref<2x4x4xf32>
      %186 = arith.addf %184, %185 : f32
      %187 = memref.load %alloca_3[%c1, %c2, %c0] : memref<2x4x4xf32>
      %188 = arith.addf %186, %187 : f32
      %189 = memref.load %alloca_3[%c1, %c3, %c0] : memref<2x4x4xf32>
      %190 = arith.addf %188, %189 : f32
      memref.store %190, %alloca_1[%c1, %c0] : memref<2x4xf32>
      %191 = memref.load %alloca_3[%c1, %c0, %c1] : memref<2x4x4xf32>
      %192 = arith.addf %191, %cst_0 : f32
      %193 = memref.load %alloca_3[%c1, %c1, %c1] : memref<2x4x4xf32>
      %194 = arith.addf %192, %193 : f32
      %195 = memref.load %alloca_3[%c1, %c2, %c1] : memref<2x4x4xf32>
      %196 = arith.addf %194, %195 : f32
      %197 = memref.load %alloca_3[%c1, %c3, %c1] : memref<2x4x4xf32>
      %198 = arith.addf %196, %197 : f32
      memref.store %198, %alloca_1[%c1, %c1] : memref<2x4xf32>
      %199 = memref.load %alloca_3[%c1, %c0, %c2] : memref<2x4x4xf32>
      %200 = arith.addf %199, %cst_0 : f32
      %201 = memref.load %alloca_3[%c1, %c1, %c2] : memref<2x4x4xf32>
      %202 = arith.addf %200, %201 : f32
      %203 = memref.load %alloca_3[%c1, %c2, %c2] : memref<2x4x4xf32>
      %204 = arith.addf %202, %203 : f32
      %205 = memref.load %alloca_3[%c1, %c3, %c2] : memref<2x4x4xf32>
      %206 = arith.addf %204, %205 : f32
      memref.store %206, %alloca_1[%c1, %c2] : memref<2x4xf32>
      %207 = memref.load %alloca_3[%c1, %c0, %c3] : memref<2x4x4xf32>
      %208 = arith.addf %207, %cst_0 : f32
      %209 = memref.load %alloca_3[%c1, %c1, %c3] : memref<2x4x4xf32>
      %210 = arith.addf %208, %209 : f32
      %211 = memref.load %alloca_3[%c1, %c2, %c3] : memref<2x4x4xf32>
      %212 = arith.addf %210, %211 : f32
      %213 = memref.load %alloca_3[%c1, %c3, %c3] : memref<2x4x4xf32>
      %214 = arith.addf %212, %213 : f32
      memref.store %214, %alloca_1[%c1, %c3] : memref<2x4xf32>
      scf.parallel (%arg3, %arg4, %arg5) = (%c0, %c0, %c0) to (%c2, %c4, %c4) step (%c1, %c1, %c1) {
        %215 = memref.load %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
        %216 = memref.load %alloca_1[%arg3, %arg5] : memref<2x4xf32>
        %217 = arith.addf %216, %cst : f32
        %218 = arith.divf %215, %217 : f32
        memref.store %218, %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
        scf.reduce 
      }
      scf.for %arg3 = %c0 to %c2 step %c1 {
        %215 = memref.load %alloca_3[%c0, %c0, %c0] : memref<2x4x4xf32>
        %216 = arith.addf %215, %cst_0 : f32
        %217 = memref.load %alloca_3[%c0, %c0, %c1] : memref<2x4x4xf32>
        %218 = arith.addf %216, %217 : f32
        %219 = memref.load %alloca_3[%c0, %c0, %c2] : memref<2x4x4xf32>
        %220 = arith.addf %218, %219 : f32
        %221 = memref.load %alloca_3[%c0, %c0, %c3] : memref<2x4x4xf32>
        %222 = arith.addf %220, %221 : f32
        memref.store %222, %alloca_2[%c0, %c0] : memref<2x4xf32>
        %223 = memref.load %alloca_3[%c0, %c1, %c0] : memref<2x4x4xf32>
        %224 = arith.addf %223, %cst_0 : f32
        %225 = memref.load %alloca_3[%c0, %c1, %c1] : memref<2x4x4xf32>
        %226 = arith.addf %224, %225 : f32
        %227 = memref.load %alloca_3[%c0, %c1, %c2] : memref<2x4x4xf32>
        %228 = arith.addf %226, %227 : f32
        %229 = memref.load %alloca_3[%c0, %c1, %c3] : memref<2x4x4xf32>
        %230 = arith.addf %228, %229 : f32
        memref.store %230, %alloca_2[%c0, %c1] : memref<2x4xf32>
        %231 = memref.load %alloca_3[%c0, %c2, %c0] : memref<2x4x4xf32>
        %232 = arith.addf %231, %cst_0 : f32
        %233 = memref.load %alloca_3[%c0, %c2, %c1] : memref<2x4x4xf32>
        %234 = arith.addf %232, %233 : f32
        %235 = memref.load %alloca_3[%c0, %c2, %c2] : memref<2x4x4xf32>
        %236 = arith.addf %234, %235 : f32
        %237 = memref.load %alloca_3[%c0, %c2, %c3] : memref<2x4x4xf32>
        %238 = arith.addf %236, %237 : f32
        memref.store %238, %alloca_2[%c0, %c2] : memref<2x4xf32>
        %239 = memref.load %alloca_3[%c0, %c3, %c0] : memref<2x4x4xf32>
        %240 = arith.addf %239, %cst_0 : f32
        %241 = memref.load %alloca_3[%c0, %c3, %c1] : memref<2x4x4xf32>
        %242 = arith.addf %240, %241 : f32
        %243 = memref.load %alloca_3[%c0, %c3, %c2] : memref<2x4x4xf32>
        %244 = arith.addf %242, %243 : f32
        %245 = memref.load %alloca_3[%c0, %c3, %c3] : memref<2x4x4xf32>
        %246 = arith.addf %244, %245 : f32
        memref.store %246, %alloca_2[%c0, %c3] : memref<2x4xf32>
        %247 = memref.load %alloca_3[%c1, %c0, %c0] : memref<2x4x4xf32>
        %248 = arith.addf %247, %cst_0 : f32
        %249 = memref.load %alloca_3[%c1, %c0, %c1] : memref<2x4x4xf32>
        %250 = arith.addf %248, %249 : f32
        %251 = memref.load %alloca_3[%c1, %c0, %c2] : memref<2x4x4xf32>
        %252 = arith.addf %250, %251 : f32
        %253 = memref.load %alloca_3[%c1, %c0, %c3] : memref<2x4x4xf32>
        %254 = arith.addf %252, %253 : f32
        memref.store %254, %alloca_2[%c1, %c0] : memref<2x4xf32>
        %255 = memref.load %alloca_3[%c1, %c1, %c0] : memref<2x4x4xf32>
        %256 = arith.addf %255, %cst_0 : f32
        %257 = memref.load %alloca_3[%c1, %c1, %c1] : memref<2x4x4xf32>
        %258 = arith.addf %256, %257 : f32
        %259 = memref.load %alloca_3[%c1, %c1, %c2] : memref<2x4x4xf32>
        %260 = arith.addf %258, %259 : f32
        %261 = memref.load %alloca_3[%c1, %c1, %c3] : memref<2x4x4xf32>
        %262 = arith.addf %260, %261 : f32
        memref.store %262, %alloca_2[%c1, %c1] : memref<2x4xf32>
        %263 = memref.load %alloca_3[%c1, %c2, %c0] : memref<2x4x4xf32>
        %264 = arith.addf %263, %cst_0 : f32
        %265 = memref.load %alloca_3[%c1, %c2, %c1] : memref<2x4x4xf32>
        %266 = arith.addf %264, %265 : f32
        %267 = memref.load %alloca_3[%c1, %c2, %c2] : memref<2x4x4xf32>
        %268 = arith.addf %266, %267 : f32
        %269 = memref.load %alloca_3[%c1, %c2, %c3] : memref<2x4x4xf32>
        %270 = arith.addf %268, %269 : f32
        memref.store %270, %alloca_2[%c1, %c2] : memref<2x4xf32>
        %271 = memref.load %alloca_3[%c1, %c3, %c0] : memref<2x4x4xf32>
        %272 = arith.addf %271, %cst_0 : f32
        %273 = memref.load %alloca_3[%c1, %c3, %c1] : memref<2x4x4xf32>
        %274 = arith.addf %272, %273 : f32
        %275 = memref.load %alloca_3[%c1, %c3, %c2] : memref<2x4x4xf32>
        %276 = arith.addf %274, %275 : f32
        %277 = memref.load %alloca_3[%c1, %c3, %c3] : memref<2x4x4xf32>
        %278 = arith.addf %276, %277 : f32
        memref.store %278, %alloca_2[%c1, %c3] : memref<2x4xf32>
        scf.parallel (%arg4, %arg5, %arg6) = (%c0, %c0, %c0) to (%c2, %c4, %c4) step (%c1, %c1, %c1) {
          %343 = memref.load %alloca_3[%arg4, %arg5, %arg6] : memref<2x4x4xf32>
          %344 = memref.load %alloca_2[%arg4, %arg5] : memref<2x4xf32>
          %345 = arith.addf %344, %cst : f32
          %346 = arith.divf %343, %345 : f32
          memref.store %346, %alloca_3[%arg4, %arg5, %arg6] : memref<2x4x4xf32>
          scf.reduce 
        }
        %279 = memref.load %alloca_3[%c0, %c0, %c0] : memref<2x4x4xf32>
        %280 = arith.addf %279, %cst_0 : f32
        %281 = memref.load %alloca_3[%c0, %c1, %c0] : memref<2x4x4xf32>
        %282 = arith.addf %280, %281 : f32
        %283 = memref.load %alloca_3[%c0, %c2, %c0] : memref<2x4x4xf32>
        %284 = arith.addf %282, %283 : f32
        %285 = memref.load %alloca_3[%c0, %c3, %c0] : memref<2x4x4xf32>
        %286 = arith.addf %284, %285 : f32
        memref.store %286, %alloca_1[%c0, %c0] : memref<2x4xf32>
        %287 = memref.load %alloca_3[%c0, %c0, %c1] : memref<2x4x4xf32>
        %288 = arith.addf %287, %cst_0 : f32
        %289 = memref.load %alloca_3[%c0, %c1, %c1] : memref<2x4x4xf32>
        %290 = arith.addf %288, %289 : f32
        %291 = memref.load %alloca_3[%c0, %c2, %c1] : memref<2x4x4xf32>
        %292 = arith.addf %290, %291 : f32
        %293 = memref.load %alloca_3[%c0, %c3, %c1] : memref<2x4x4xf32>
        %294 = arith.addf %292, %293 : f32
        memref.store %294, %alloca_1[%c0, %c1] : memref<2x4xf32>
        %295 = memref.load %alloca_3[%c0, %c0, %c2] : memref<2x4x4xf32>
        %296 = arith.addf %295, %cst_0 : f32
        %297 = memref.load %alloca_3[%c0, %c1, %c2] : memref<2x4x4xf32>
        %298 = arith.addf %296, %297 : f32
        %299 = memref.load %alloca_3[%c0, %c2, %c2] : memref<2x4x4xf32>
        %300 = arith.addf %298, %299 : f32
        %301 = memref.load %alloca_3[%c0, %c3, %c2] : memref<2x4x4xf32>
        %302 = arith.addf %300, %301 : f32
        memref.store %302, %alloca_1[%c0, %c2] : memref<2x4xf32>
        %303 = memref.load %alloca_3[%c0, %c0, %c3] : memref<2x4x4xf32>
        %304 = arith.addf %303, %cst_0 : f32
        %305 = memref.load %alloca_3[%c0, %c1, %c3] : memref<2x4x4xf32>
        %306 = arith.addf %304, %305 : f32
        %307 = memref.load %alloca_3[%c0, %c2, %c3] : memref<2x4x4xf32>
        %308 = arith.addf %306, %307 : f32
        %309 = memref.load %alloca_3[%c0, %c3, %c3] : memref<2x4x4xf32>
        %310 = arith.addf %308, %309 : f32
        memref.store %310, %alloca_1[%c0, %c3] : memref<2x4xf32>
        %311 = memref.load %alloca_3[%c1, %c0, %c0] : memref<2x4x4xf32>
        %312 = arith.addf %311, %cst_0 : f32
        %313 = memref.load %alloca_3[%c1, %c1, %c0] : memref<2x4x4xf32>
        %314 = arith.addf %312, %313 : f32
        %315 = memref.load %alloca_3[%c1, %c2, %c0] : memref<2x4x4xf32>
        %316 = arith.addf %314, %315 : f32
        %317 = memref.load %alloca_3[%c1, %c3, %c0] : memref<2x4x4xf32>
        %318 = arith.addf %316, %317 : f32
        memref.store %318, %alloca_1[%c1, %c0] : memref<2x4xf32>
        %319 = memref.load %alloca_3[%c1, %c0, %c1] : memref<2x4x4xf32>
        %320 = arith.addf %319, %cst_0 : f32
        %321 = memref.load %alloca_3[%c1, %c1, %c1] : memref<2x4x4xf32>
        %322 = arith.addf %320, %321 : f32
        %323 = memref.load %alloca_3[%c1, %c2, %c1] : memref<2x4x4xf32>
        %324 = arith.addf %322, %323 : f32
        %325 = memref.load %alloca_3[%c1, %c3, %c1] : memref<2x4x4xf32>
        %326 = arith.addf %324, %325 : f32
        memref.store %326, %alloca_1[%c1, %c1] : memref<2x4xf32>
        %327 = memref.load %alloca_3[%c1, %c0, %c2] : memref<2x4x4xf32>
        %328 = arith.addf %327, %cst_0 : f32
        %329 = memref.load %alloca_3[%c1, %c1, %c2] : memref<2x4x4xf32>
        %330 = arith.addf %328, %329 : f32
        %331 = memref.load %alloca_3[%c1, %c2, %c2] : memref<2x4x4xf32>
        %332 = arith.addf %330, %331 : f32
        %333 = memref.load %alloca_3[%c1, %c3, %c2] : memref<2x4x4xf32>
        %334 = arith.addf %332, %333 : f32
        memref.store %334, %alloca_1[%c1, %c2] : memref<2x4xf32>
        %335 = memref.load %alloca_3[%c1, %c0, %c3] : memref<2x4x4xf32>
        %336 = arith.addf %335, %cst_0 : f32
        %337 = memref.load %alloca_3[%c1, %c1, %c3] : memref<2x4x4xf32>
        %338 = arith.addf %336, %337 : f32
        %339 = memref.load %alloca_3[%c1, %c2, %c3] : memref<2x4x4xf32>
        %340 = arith.addf %338, %339 : f32
        %341 = memref.load %alloca_3[%c1, %c3, %c3] : memref<2x4x4xf32>
        %342 = arith.addf %340, %341 : f32
        memref.store %342, %alloca_1[%c1, %c3] : memref<2x4xf32>
        scf.parallel (%arg4, %arg5, %arg6) = (%c0, %c0, %c0) to (%c2, %c4, %c4) step (%c1, %c1, %c1) {
          %343 = memref.load %alloca_3[%arg4, %arg5, %arg6] : memref<2x4x4xf32>
          %344 = memref.load %alloca_1[%arg4, %arg6] : memref<2x4xf32>
          %345 = arith.addf %344, %cst : f32
          %346 = arith.divf %343, %345 : f32
          memref.store %346, %alloca_3[%arg4, %arg5, %arg6] : memref<2x4x4xf32>
          scf.reduce 
        }
      }
      scf.for %arg3 = %c0 to %c2 step %c1 {
        %215 = arith.addi %arg3, %6 : index
        %216 = arith.cmpi slt, %215, %dim : index
        scf.for %arg4 = %c0 to %c4 step %c1 {
          scf.for %arg5 = %c0 to %c4 step %c1 {
            scf.if %216 {
              %217 = memref.load %alloca_3[%arg3, %arg4, %arg5] : memref<2x4x4xf32>
              memref.store %217, %arg1[%215, %arg4, %arg5] : memref<?x4x4xf32>
            }
          }
        }
      }
    }
    return
  }
}

