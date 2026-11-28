module {
  func.func @tilelang_entry(%arg0: memref<?x8xf32>, %arg1: memref<?x2xi64>) attributes {llvm.emit_c_interface} {
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_0 = memref.alloca() : memref<32xi32>
    %alloca_1 = memref.alloca() : memref<1xf32>
    %alloca_2 = memref.alloca() : memref<32xf32>
    %alloca_3 = memref.alloca() : memref<2xi32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x8xf32>
    %c0_4 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0_4 to %dim step %c1 {
      %c0_i32 = arith.constant 0 : i32
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_3 : memref<2xi32>)
      %c0_i32_5 = arith.constant 0 : i32
      %c0_6 = arith.constant 0 : index
      %c1_i32 = arith.constant 1 : i32
      %0 = arith.index_cast %c1_i32 : i32 to index
      %c1_7 = arith.constant 1 : index
      scf.for %arg3 = %c0_6 to %0 step %c1_7 {
        %c0_8 = arith.constant 0 : index
        %c1_i32_9 = arith.constant 1 : i32
        %1 = arith.index_cast %c1_i32_9 : i32 to index
        %c1_10 = arith.constant 1 : index
        scf.for %arg4 = %c0_8 to %1 step %c1_10 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca_2 : memref<32xf32>)
          %cst_11 = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst_11 : f32) outs(%alloca_1 : memref<1xf32>)
          %c0_i32_12 = arith.constant 0 : i32
          linalg.fill ins(%c0_i32_12 : i32) outs(%alloca_0 : memref<32xi32>)
          %c0_i32_13 = arith.constant 0 : i32
          linalg.fill ins(%c0_i32_13 : i32) outs(%alloca : memref<1xi32>)
          %c0_i32_14 = arith.constant 0 : i32
          %2 = arith.index_cast %c0_i32_14 : i32 to index
          %c32_i32 = arith.constant 32 : i32
          %3 = arith.index_cast %c32_i32 : i32 to index
          %c1_15 = arith.constant 1 : index
          %4 = arith.addi %2, %3 : index
          scf.parallel (%arg5) = (%2) to (%4) step (%c1_15) {
            %12 = arith.index_cast %arg5 : index to i32
            %c8_i32 = arith.constant 8 : i32
            %13 = arith.cmpi slt, %12, %c8_i32 : i32
            scf.if %13 {
              %14 = memref.load %arg0[%arg2, %arg5] : memref<?x8xf32>
              memref.store %14, %alloca_2[%arg5] : memref<32xf32>
            } else {
              %cst_24 = arith.constant 0x7F800000 : f32
              %cst_25 = arith.constant -1.000000e+00 : f32
              %14 = arith.mulf %cst_24, %cst_25 : f32
              memref.store %14, %alloca_2[%arg5] : memref<32xf32>
            }
            scf.reduce 
          }
          %c0_i32_16 = arith.constant 0 : i32
          %5 = arith.index_cast %c0_i32_16 : i32 to index
          %c32_i32_17 = arith.constant 32 : i32
          %6 = arith.index_cast %c32_i32_17 : i32 to index
          %c1_18 = arith.constant 1 : index
          %7 = arith.addi %5, %6 : index
          scf.parallel (%arg5) = (%5) to (%7) step (%c1_18) {
            %12 = arith.index_cast %arg5 : index to i32
            memref.store %12, %alloca_0[%arg5] : memref<32xi32>
            scf.reduce 
          }
          %c0_i32_19 = arith.constant 0 : i32
          %8 = arith.index_cast %c0_i32_19 : i32 to index
          %c2_i32 = arith.constant 2 : i32
          %9 = arith.index_cast %c2_i32 : i32 to index
          %c1_20 = arith.constant 1 : index
          %10 = arith.addi %8, %9 : index
          scf.for %arg5 = %8 to %10 step %c1_20 {
            %c0_i32_24 = arith.constant 0 : i32
            %12 = arith.index_cast %c0_i32_24 : i32 to index
            %c1_i32_25 = arith.constant 1 : i32
            %13 = arith.index_cast %c1_i32_25 : i32 to index
            %c1_26 = arith.constant 1 : index
            %14 = arith.muli %c1_26, %13 : index
            %15 = arith.addi %12, %14 : index
            %c2 = arith.constant 2 : index
            %16 = arith.muli %c2, %13 : index
            %17 = arith.addi %12, %16 : index
            %c3 = arith.constant 3 : index
            %18 = arith.muli %c3, %13 : index
            %19 = arith.addi %12, %18 : index
            %c4 = arith.constant 4 : index
            %20 = arith.muli %c4, %13 : index
            %21 = arith.addi %12, %20 : index
            %c5 = arith.constant 5 : index
            %22 = arith.muli %c5, %13 : index
            %23 = arith.addi %12, %22 : index
            %c6 = arith.constant 6 : index
            %24 = arith.muli %c6, %13 : index
            %25 = arith.addi %12, %24 : index
            %c7 = arith.constant 7 : index
            %26 = arith.muli %c7, %13 : index
            %27 = arith.addi %12, %26 : index
            %c8 = arith.constant 8 : index
            %28 = arith.muli %c8, %13 : index
            %29 = arith.addi %12, %28 : index
            %c9 = arith.constant 9 : index
            %30 = arith.muli %c9, %13 : index
            %31 = arith.addi %12, %30 : index
            %c10 = arith.constant 10 : index
            %32 = arith.muli %c10, %13 : index
            %33 = arith.addi %12, %32 : index
            %c11 = arith.constant 11 : index
            %34 = arith.muli %c11, %13 : index
            %35 = arith.addi %12, %34 : index
            %c12 = arith.constant 12 : index
            %36 = arith.muli %c12, %13 : index
            %37 = arith.addi %12, %36 : index
            %c13 = arith.constant 13 : index
            %38 = arith.muli %c13, %13 : index
            %39 = arith.addi %12, %38 : index
            %c14 = arith.constant 14 : index
            %40 = arith.muli %c14, %13 : index
            %41 = arith.addi %12, %40 : index
            %c15 = arith.constant 15 : index
            %42 = arith.muli %c15, %13 : index
            %43 = arith.addi %12, %42 : index
            %c16 = arith.constant 16 : index
            %44 = arith.muli %c16, %13 : index
            %45 = arith.addi %12, %44 : index
            %c17 = arith.constant 17 : index
            %46 = arith.muli %c17, %13 : index
            %47 = arith.addi %12, %46 : index
            %c18 = arith.constant 18 : index
            %48 = arith.muli %c18, %13 : index
            %49 = arith.addi %12, %48 : index
            %c19 = arith.constant 19 : index
            %50 = arith.muli %c19, %13 : index
            %51 = arith.addi %12, %50 : index
            %c20 = arith.constant 20 : index
            %52 = arith.muli %c20, %13 : index
            %53 = arith.addi %12, %52 : index
            %c21 = arith.constant 21 : index
            %54 = arith.muli %c21, %13 : index
            %55 = arith.addi %12, %54 : index
            %c22 = arith.constant 22 : index
            %56 = arith.muli %c22, %13 : index
            %57 = arith.addi %12, %56 : index
            %c23 = arith.constant 23 : index
            %58 = arith.muli %c23, %13 : index
            %59 = arith.addi %12, %58 : index
            %c24 = arith.constant 24 : index
            %60 = arith.muli %c24, %13 : index
            %61 = arith.addi %12, %60 : index
            %c25 = arith.constant 25 : index
            %62 = arith.muli %c25, %13 : index
            %63 = arith.addi %12, %62 : index
            %c26 = arith.constant 26 : index
            %64 = arith.muli %c26, %13 : index
            %65 = arith.addi %12, %64 : index
            %c27 = arith.constant 27 : index
            %66 = arith.muli %c27, %13 : index
            %67 = arith.addi %12, %66 : index
            %c28 = arith.constant 28 : index
            %68 = arith.muli %c28, %13 : index
            %69 = arith.addi %12, %68 : index
            %c29 = arith.constant 29 : index
            %70 = arith.muli %c29, %13 : index
            %71 = arith.addi %12, %70 : index
            %c30 = arith.constant 30 : index
            %72 = arith.muli %c30, %13 : index
            %73 = arith.addi %12, %72 : index
            %c31 = arith.constant 31 : index
            %74 = arith.muli %c31, %13 : index
            %75 = arith.addi %12, %74 : index
            %c0_i32_27 = arith.constant 0 : i32
            %76 = arith.index_cast %c0_i32_27 : i32 to index
            %77 = memref.load %alloca_2[%12] : memref<32xf32>
            %78 = memref.load %alloca_2[%15] : memref<32xf32>
            %79 = arith.cmpf ogt, %77, %78 : f32
            %80 = arith.select %79, %77, %78 : f32
            %81 = memref.load %alloca_2[%17] : memref<32xf32>
            %82 = arith.cmpf ogt, %80, %81 : f32
            %83 = arith.select %82, %80, %81 : f32
            %84 = memref.load %alloca_2[%19] : memref<32xf32>
            %85 = arith.cmpf ogt, %83, %84 : f32
            %86 = arith.select %85, %83, %84 : f32
            %87 = memref.load %alloca_2[%21] : memref<32xf32>
            %88 = arith.cmpf ogt, %86, %87 : f32
            %89 = arith.select %88, %86, %87 : f32
            %90 = memref.load %alloca_2[%23] : memref<32xf32>
            %91 = arith.cmpf ogt, %89, %90 : f32
            %92 = arith.select %91, %89, %90 : f32
            %93 = memref.load %alloca_2[%25] : memref<32xf32>
            %94 = arith.cmpf ogt, %92, %93 : f32
            %95 = arith.select %94, %92, %93 : f32
            %96 = memref.load %alloca_2[%27] : memref<32xf32>
            %97 = arith.cmpf ogt, %95, %96 : f32
            %98 = arith.select %97, %95, %96 : f32
            %99 = memref.load %alloca_2[%29] : memref<32xf32>
            %100 = arith.cmpf ogt, %98, %99 : f32
            %101 = arith.select %100, %98, %99 : f32
            %102 = memref.load %alloca_2[%31] : memref<32xf32>
            %103 = arith.cmpf ogt, %101, %102 : f32
            %104 = arith.select %103, %101, %102 : f32
            %105 = memref.load %alloca_2[%33] : memref<32xf32>
            %106 = arith.cmpf ogt, %104, %105 : f32
            %107 = arith.select %106, %104, %105 : f32
            %108 = memref.load %alloca_2[%35] : memref<32xf32>
            %109 = arith.cmpf ogt, %107, %108 : f32
            %110 = arith.select %109, %107, %108 : f32
            %111 = memref.load %alloca_2[%37] : memref<32xf32>
            %112 = arith.cmpf ogt, %110, %111 : f32
            %113 = arith.select %112, %110, %111 : f32
            %114 = memref.load %alloca_2[%39] : memref<32xf32>
            %115 = arith.cmpf ogt, %113, %114 : f32
            %116 = arith.select %115, %113, %114 : f32
            %117 = memref.load %alloca_2[%41] : memref<32xf32>
            %118 = arith.cmpf ogt, %116, %117 : f32
            %119 = arith.select %118, %116, %117 : f32
            %120 = memref.load %alloca_2[%43] : memref<32xf32>
            %121 = arith.cmpf ogt, %119, %120 : f32
            %122 = arith.select %121, %119, %120 : f32
            %123 = memref.load %alloca_2[%45] : memref<32xf32>
            %124 = arith.cmpf ogt, %122, %123 : f32
            %125 = arith.select %124, %122, %123 : f32
            %126 = memref.load %alloca_2[%47] : memref<32xf32>
            %127 = arith.cmpf ogt, %125, %126 : f32
            %128 = arith.select %127, %125, %126 : f32
            %129 = memref.load %alloca_2[%49] : memref<32xf32>
            %130 = arith.cmpf ogt, %128, %129 : f32
            %131 = arith.select %130, %128, %129 : f32
            %132 = memref.load %alloca_2[%51] : memref<32xf32>
            %133 = arith.cmpf ogt, %131, %132 : f32
            %134 = arith.select %133, %131, %132 : f32
            %135 = memref.load %alloca_2[%53] : memref<32xf32>
            %136 = arith.cmpf ogt, %134, %135 : f32
            %137 = arith.select %136, %134, %135 : f32
            %138 = memref.load %alloca_2[%55] : memref<32xf32>
            %139 = arith.cmpf ogt, %137, %138 : f32
            %140 = arith.select %139, %137, %138 : f32
            %141 = memref.load %alloca_2[%57] : memref<32xf32>
            %142 = arith.cmpf ogt, %140, %141 : f32
            %143 = arith.select %142, %140, %141 : f32
            %144 = memref.load %alloca_2[%59] : memref<32xf32>
            %145 = arith.cmpf ogt, %143, %144 : f32
            %146 = arith.select %145, %143, %144 : f32
            %147 = memref.load %alloca_2[%61] : memref<32xf32>
            %148 = arith.cmpf ogt, %146, %147 : f32
            %149 = arith.select %148, %146, %147 : f32
            %150 = memref.load %alloca_2[%63] : memref<32xf32>
            %151 = arith.cmpf ogt, %149, %150 : f32
            %152 = arith.select %151, %149, %150 : f32
            %153 = memref.load %alloca_2[%65] : memref<32xf32>
            %154 = arith.cmpf ogt, %152, %153 : f32
            %155 = arith.select %154, %152, %153 : f32
            %156 = memref.load %alloca_2[%67] : memref<32xf32>
            %157 = arith.cmpf ogt, %155, %156 : f32
            %158 = arith.select %157, %155, %156 : f32
            %159 = memref.load %alloca_2[%69] : memref<32xf32>
            %160 = arith.cmpf ogt, %158, %159 : f32
            %161 = arith.select %160, %158, %159 : f32
            %162 = memref.load %alloca_2[%71] : memref<32xf32>
            %163 = arith.cmpf ogt, %161, %162 : f32
            %164 = arith.select %163, %161, %162 : f32
            %165 = memref.load %alloca_2[%73] : memref<32xf32>
            %166 = arith.cmpf ogt, %164, %165 : f32
            %167 = arith.select %166, %164, %165 : f32
            %168 = memref.load %alloca_2[%75] : memref<32xf32>
            %169 = arith.cmpf ogt, %167, %168 : f32
            %170 = arith.select %169, %167, %168 : f32
            memref.store %170, %alloca_1[%76] : memref<1xf32>
            %c2147483647_i32 = arith.constant 2147483647 : i32
            %c0_28 = arith.constant 0 : index
            %c1_i32_29 = arith.constant 1 : i32
            %171 = arith.index_cast %c1_i32_29 : i32 to index
            %c1_30 = arith.constant 1 : index
            scf.for %arg6 = %c0_28 to %171 step %c1_30 {
              memref.store %c2147483647_i32, %alloca[%arg6] : memref<1xi32>
            }
            %c0_i32_31 = arith.constant 0 : i32
            %172 = arith.index_cast %c0_i32_31 : i32 to index
            %c32_i32_32 = arith.constant 32 : i32
            %173 = arith.index_cast %c32_i32_32 : i32 to index
            %c1_33 = arith.constant 1 : index
            %174 = arith.addi %172, %173 : index
            scf.parallel (%arg6) = (%172) to (%174) step (%c1_33) {
              %181 = memref.load %alloca_2[%arg6] : memref<32xf32>
              %c0_i32_40 = arith.constant 0 : i32
              %182 = arith.index_cast %c0_i32_40 : i32 to index
              %183 = memref.load %alloca_1[%182] : memref<1xf32>
              %184 = arith.cmpf oeq, %181, %183 : f32
              scf.if %184 {
                %c0_i32_41 = arith.constant 0 : i32
                %185 = arith.index_cast %c0_i32_41 : i32 to index
                %c0_i32_42 = arith.constant 0 : i32
                %186 = arith.index_cast %c0_i32_42 : i32 to index
                %187 = memref.load %alloca[%186] : memref<1xi32>
                %188 = memref.load %alloca_0[%arg6] : memref<32xi32>
                %189 = arith.cmpi slt, %187, %188 : i32
                %190 = arith.select %189, %187, %188 : i32
                memref.store %190, %alloca[%185] : memref<1xi32>
              }
              scf.reduce 
            }
            %c0_i32_34 = arith.constant 0 : i32
            %175 = arith.index_cast %c0_i32_34 : i32 to index
            %c1_i32_35 = arith.constant 1 : i32
            %176 = arith.index_cast %c1_i32_35 : i32 to index
            %c1_36 = arith.constant 1 : index
            %177 = arith.addi %175, %176 : index
            scf.parallel (%arg6) = (%175) to (%177) step (%c1_36) {
              %c0_i32_40 = arith.constant 0 : i32
              %181 = arith.index_cast %c0_i32_40 : i32 to index
              %182 = memref.load %alloca[%181] : memref<1xi32>
              memref.store %182, %alloca_3[%arg5] : memref<2xi32>
              scf.reduce 
            }
            %c0_i32_37 = arith.constant 0 : i32
            %178 = arith.index_cast %c0_i32_37 : i32 to index
            %c32_i32_38 = arith.constant 32 : i32
            %179 = arith.index_cast %c32_i32_38 : i32 to index
            %c1_39 = arith.constant 1 : index
            %180 = arith.addi %178, %179 : index
            scf.parallel (%arg6) = (%178) to (%180) step (%c1_39) {
              %181 = memref.load %alloca_0[%arg6] : memref<32xi32>
              %c0_i32_40 = arith.constant 0 : i32
              %182 = arith.index_cast %c0_i32_40 : i32 to index
              %183 = memref.load %alloca[%182] : memref<1xi32>
              %184 = arith.cmpi eq, %181, %183 : i32
              scf.if %184 {
                %cst_41 = arith.constant 0x7F800000 : f32
                %cst_42 = arith.constant -1.000000e+00 : f32
                %185 = arith.mulf %cst_41, %cst_42 : f32
                memref.store %185, %alloca_2[%arg6] : memref<32xf32>
              }
              scf.reduce 
            }
          }
          %c0_21 = arith.constant 0 : index
          %c2_i32_22 = arith.constant 2 : i32
          %11 = arith.index_cast %c2_i32_22 : i32 to index
          %c1_23 = arith.constant 1 : index
          scf.for %arg5 = %c0_21 to %11 step %c1_23 {
            %true = arith.constant true
            %c0_24 = arith.constant 0 : index
            %12 = arith.cmpi sge, %arg2, %c0_24 : index
            %13 = arith.andi %true, %12 : i1
            %14 = arith.cmpi slt, %arg2, %dim : index
            %15 = arith.andi %13, %14 : i1
            %c2_i32_25 = arith.constant 2 : i32
            %16 = arith.index_cast %c2_i32_25 : i32 to index
            %c0_26 = arith.constant 0 : index
            %17 = arith.cmpi sge, %arg5, %c0_26 : index
            %18 = arith.andi %15, %17 : i1
            %19 = arith.cmpi slt, %arg5, %16 : index
            %20 = arith.andi %18, %19 : i1
            scf.if %20 {
              %true_27 = arith.constant true
              %c2_i32_28 = arith.constant 2 : i32
              %21 = arith.index_cast %c2_i32_28 : i32 to index
              %c0_29 = arith.constant 0 : index
              %22 = arith.cmpi sge, %arg5, %c0_29 : index
              %23 = arith.andi %true_27, %22 : i1
              %24 = arith.cmpi slt, %arg5, %21 : index
              %25 = arith.andi %23, %24 : i1
              %26 = scf.if %25 -> (i64) {
                %27 = memref.load %alloca_3[%arg5] : memref<2xi32>
                %28 = arith.extsi %27 : i32 to i64
                scf.yield %28 : i64
              } else {
                %c0_i64 = arith.constant 0 : i64
                scf.yield %c0_i64 : i64
              }
              memref.store %26, %arg1[%arg2, %arg5] : memref<?x2xi64>
            }
          }
        }
      }
    }
    return
  }
}
