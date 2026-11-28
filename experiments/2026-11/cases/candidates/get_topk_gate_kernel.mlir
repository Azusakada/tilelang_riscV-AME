module {
  func.func @tilelang_entry(%arg0: memref<?x8xf32>, %arg1: memref<?x2xi64>) attributes {llvm.emit_c_interface} {
    %c31 = arith.constant 31 : index
    %c30 = arith.constant 30 : index
    %c29 = arith.constant 29 : index
    %c28 = arith.constant 28 : index
    %c27 = arith.constant 27 : index
    %c26 = arith.constant 26 : index
    %c25 = arith.constant 25 : index
    %c24 = arith.constant 24 : index
    %c23 = arith.constant 23 : index
    %c22 = arith.constant 22 : index
    %c21 = arith.constant 21 : index
    %c20 = arith.constant 20 : index
    %c19 = arith.constant 19 : index
    %c18 = arith.constant 18 : index
    %c17 = arith.constant 17 : index
    %c16 = arith.constant 16 : index
    %c15 = arith.constant 15 : index
    %c14 = arith.constant 14 : index
    %c13 = arith.constant 13 : index
    %c12 = arith.constant 12 : index
    %c11 = arith.constant 11 : index
    %c10 = arith.constant 10 : index
    %c9 = arith.constant 9 : index
    %c8 = arith.constant 8 : index
    %c7 = arith.constant 7 : index
    %c6 = arith.constant 6 : index
    %c5 = arith.constant 5 : index
    %c4 = arith.constant 4 : index
    %c3 = arith.constant 3 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 0xFF800000 : f32
    %c32 = arith.constant 32 : index
    %c2147483647_i32 = arith.constant 2147483647 : i32
    %c8_i32 = arith.constant 8 : i32
    %cst_0 = arith.constant 0.000000e+00 : f32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_1 = memref.alloca() : memref<32xi32>
    %alloca_2 = memref.alloca() : memref<1xf32>
    %alloca_3 = memref.alloca() : memref<32xf32>
    %alloca_4 = memref.alloca() : memref<2xi32>
    %dim = memref.dim %arg0, %c0 : memref<?x8xf32>
    scf.for %arg2 = %c0 to %dim step %c1 {
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_4 : memref<2xi32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_3 : memref<32xf32>)
      linalg.fill ins(%cst_0 : f32) outs(%alloca_2 : memref<1xf32>)
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_1 : memref<32xi32>)
      linalg.fill ins(%c0_i32 : i32) outs(%alloca : memref<1xi32>)
      scf.parallel (%arg3) = (%c0) to (%c32) step (%c1) {
        %1 = arith.index_cast %arg3 : index to i32
        %2 = arith.cmpi slt, %1, %c8_i32 : i32
        scf.if %2 {
          %3 = memref.load %arg0[%arg2, %arg3] : memref<?x8xf32>
          memref.store %3, %alloca_3[%arg3] : memref<32xf32>
        } else {
          memref.store %cst, %alloca_3[%arg3] : memref<32xf32>
        }
        scf.reduce 
      }
      scf.parallel (%arg3) = (%c0) to (%c32) step (%c1) {
        %1 = arith.index_cast %arg3 : index to i32
        memref.store %1, %alloca_1[%arg3] : memref<32xi32>
        scf.reduce 
      }
      scf.for %arg3 = %c0 to %c2 step %c1 {
        %1 = memref.load %alloca_3[%c0] : memref<32xf32>
        %2 = memref.load %alloca_3[%c1] : memref<32xf32>
        %3 = arith.cmpf ogt, %1, %2 : f32
        %4 = arith.select %3, %1, %2 : f32
        %5 = memref.load %alloca_3[%c2] : memref<32xf32>
        %6 = arith.cmpf ogt, %4, %5 : f32
        %7 = arith.select %6, %4, %5 : f32
        %8 = memref.load %alloca_3[%c3] : memref<32xf32>
        %9 = arith.cmpf ogt, %7, %8 : f32
        %10 = arith.select %9, %7, %8 : f32
        %11 = memref.load %alloca_3[%c4] : memref<32xf32>
        %12 = arith.cmpf ogt, %10, %11 : f32
        %13 = arith.select %12, %10, %11 : f32
        %14 = memref.load %alloca_3[%c5] : memref<32xf32>
        %15 = arith.cmpf ogt, %13, %14 : f32
        %16 = arith.select %15, %13, %14 : f32
        %17 = memref.load %alloca_3[%c6] : memref<32xf32>
        %18 = arith.cmpf ogt, %16, %17 : f32
        %19 = arith.select %18, %16, %17 : f32
        %20 = memref.load %alloca_3[%c7] : memref<32xf32>
        %21 = arith.cmpf ogt, %19, %20 : f32
        %22 = arith.select %21, %19, %20 : f32
        %23 = memref.load %alloca_3[%c8] : memref<32xf32>
        %24 = arith.cmpf ogt, %22, %23 : f32
        %25 = arith.select %24, %22, %23 : f32
        %26 = memref.load %alloca_3[%c9] : memref<32xf32>
        %27 = arith.cmpf ogt, %25, %26 : f32
        %28 = arith.select %27, %25, %26 : f32
        %29 = memref.load %alloca_3[%c10] : memref<32xf32>
        %30 = arith.cmpf ogt, %28, %29 : f32
        %31 = arith.select %30, %28, %29 : f32
        %32 = memref.load %alloca_3[%c11] : memref<32xf32>
        %33 = arith.cmpf ogt, %31, %32 : f32
        %34 = arith.select %33, %31, %32 : f32
        %35 = memref.load %alloca_3[%c12] : memref<32xf32>
        %36 = arith.cmpf ogt, %34, %35 : f32
        %37 = arith.select %36, %34, %35 : f32
        %38 = memref.load %alloca_3[%c13] : memref<32xf32>
        %39 = arith.cmpf ogt, %37, %38 : f32
        %40 = arith.select %39, %37, %38 : f32
        %41 = memref.load %alloca_3[%c14] : memref<32xf32>
        %42 = arith.cmpf ogt, %40, %41 : f32
        %43 = arith.select %42, %40, %41 : f32
        %44 = memref.load %alloca_3[%c15] : memref<32xf32>
        %45 = arith.cmpf ogt, %43, %44 : f32
        %46 = arith.select %45, %43, %44 : f32
        %47 = memref.load %alloca_3[%c16] : memref<32xf32>
        %48 = arith.cmpf ogt, %46, %47 : f32
        %49 = arith.select %48, %46, %47 : f32
        %50 = memref.load %alloca_3[%c17] : memref<32xf32>
        %51 = arith.cmpf ogt, %49, %50 : f32
        %52 = arith.select %51, %49, %50 : f32
        %53 = memref.load %alloca_3[%c18] : memref<32xf32>
        %54 = arith.cmpf ogt, %52, %53 : f32
        %55 = arith.select %54, %52, %53 : f32
        %56 = memref.load %alloca_3[%c19] : memref<32xf32>
        %57 = arith.cmpf ogt, %55, %56 : f32
        %58 = arith.select %57, %55, %56 : f32
        %59 = memref.load %alloca_3[%c20] : memref<32xf32>
        %60 = arith.cmpf ogt, %58, %59 : f32
        %61 = arith.select %60, %58, %59 : f32
        %62 = memref.load %alloca_3[%c21] : memref<32xf32>
        %63 = arith.cmpf ogt, %61, %62 : f32
        %64 = arith.select %63, %61, %62 : f32
        %65 = memref.load %alloca_3[%c22] : memref<32xf32>
        %66 = arith.cmpf ogt, %64, %65 : f32
        %67 = arith.select %66, %64, %65 : f32
        %68 = memref.load %alloca_3[%c23] : memref<32xf32>
        %69 = arith.cmpf ogt, %67, %68 : f32
        %70 = arith.select %69, %67, %68 : f32
        %71 = memref.load %alloca_3[%c24] : memref<32xf32>
        %72 = arith.cmpf ogt, %70, %71 : f32
        %73 = arith.select %72, %70, %71 : f32
        %74 = memref.load %alloca_3[%c25] : memref<32xf32>
        %75 = arith.cmpf ogt, %73, %74 : f32
        %76 = arith.select %75, %73, %74 : f32
        %77 = memref.load %alloca_3[%c26] : memref<32xf32>
        %78 = arith.cmpf ogt, %76, %77 : f32
        %79 = arith.select %78, %76, %77 : f32
        %80 = memref.load %alloca_3[%c27] : memref<32xf32>
        %81 = arith.cmpf ogt, %79, %80 : f32
        %82 = arith.select %81, %79, %80 : f32
        %83 = memref.load %alloca_3[%c28] : memref<32xf32>
        %84 = arith.cmpf ogt, %82, %83 : f32
        %85 = arith.select %84, %82, %83 : f32
        %86 = memref.load %alloca_3[%c29] : memref<32xf32>
        %87 = arith.cmpf ogt, %85, %86 : f32
        %88 = arith.select %87, %85, %86 : f32
        %89 = memref.load %alloca_3[%c30] : memref<32xf32>
        %90 = arith.cmpf ogt, %88, %89 : f32
        %91 = arith.select %90, %88, %89 : f32
        %92 = memref.load %alloca_3[%c31] : memref<32xf32>
        %93 = arith.cmpf ogt, %91, %92 : f32
        %94 = arith.select %93, %91, %92 : f32
        memref.store %94, %alloca_2[%c0] : memref<1xf32>
        memref.store %c2147483647_i32, %alloca[%c0] : memref<1xi32>
        scf.parallel (%arg4) = (%c0) to (%c32) step (%c1) {
          %96 = memref.load %alloca_3[%arg4] : memref<32xf32>
          %97 = memref.load %alloca_2[%c0] : memref<1xf32>
          %98 = arith.cmpf oeq, %96, %97 : f32
          scf.if %98 {
            %99 = memref.load %alloca[%c0] : memref<1xi32>
            %100 = memref.load %alloca_1[%arg4] : memref<32xi32>
            %101 = arith.cmpi slt, %99, %100 : i32
            %102 = arith.select %101, %99, %100 : i32
            memref.store %102, %alloca[%c0] : memref<1xi32>
          }
          scf.reduce 
        }
        %95 = memref.load %alloca[%c0] : memref<1xi32>
        memref.store %95, %alloca_4[%arg3] : memref<2xi32>
        scf.parallel (%arg4) = (%c0) to (%c32) step (%c1) {
          %96 = memref.load %alloca_1[%arg4] : memref<32xi32>
          %97 = memref.load %alloca[%c0] : memref<1xi32>
          %98 = arith.cmpi eq, %96, %97 : i32
          scf.if %98 {
            memref.store %cst, %alloca_3[%arg4] : memref<32xf32>
          }
          scf.reduce 
        }
      }
      %0 = arith.cmpi slt, %arg2, %dim : index
      scf.for %arg3 = %c0 to %c2 step %c1 {
        scf.if %0 {
          %1 = memref.load %alloca_4[%arg3] : memref<2xi32>
          %2 = arith.extsi %1 : i32 to i64
          memref.store %2, %arg1[%arg2, %arg3] : memref<?x2xi64>
        }
      }
    }
    return
  }
}

