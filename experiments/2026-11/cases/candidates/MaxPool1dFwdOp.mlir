module {
  func.func @tilelang_entry(%arg0: memref<2x9xf32>, %arg1: memref<2x5xf32>) attributes {llvm.emit_c_interface} {
    %c3 = arith.constant 3 : index
    %c5 = arith.constant 5 : index
    %c2 = arith.constant 2 : index
    %c128 = arith.constant 128 : index
    %cst = arith.constant 0x7FC00000 : f32
    %c10_i32 = arith.constant 10 : i32
    %cst_0 = arith.constant 0xFF800000 : f32
    %c2_i32 = arith.constant 2 : i32
    %false = arith.constant false
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 0.000000e+00 : f32
    %alloca = memref.alloca() : memref<128xi1>
    %alloca_2 = memref.alloca() : memref<128xf32>
    %alloca_3 = memref.alloca() : memref<2x16xf32>
    linalg.fill ins(%cst_1 : f32) outs(%alloca_3 : memref<2x16xf32>)
    scf.for %arg2 = %c0 to %c128 step %c1 {
      memref.store %cst_1, %alloca_2[%arg2] : memref<128xf32>
    }
    %subview = memref.subview %alloca_2[0] [1] [1] : memref<128xf32> to memref<1xf32, strided<[1]>>
    scf.for %arg2 = %c0 to %c128 step %c1 {
      memref.store %false, %alloca[%arg2] : memref<128xi1>
    }
    %subview_4 = memref.subview %alloca[0] [1] [1] : memref<128xi1> to memref<1xi1, strided<[1]>>
    scf.parallel (%arg2) = (%c0) to (%c2) step (%c1) {
      memref.store %cst_0, %alloca_3[%arg2, %c0] : memref<2x16xf32>
      scf.reduce 
    }
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c2, %c2) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.addi %0, %c10_i32 : i32
      %2 = arith.index_cast %1 : i32 to index
      memref.store %cst_0, %alloca_3[%arg2, %2] : memref<2x16xf32>
      scf.reduce 
    }
    %subview_5 = memref.subview %alloca_3[0, 1] [2, 9] [1, 1] : memref<2x16xf32> to memref<2x9xf32, strided<[16, 1], offset: 1>>
    memref.copy %arg0, %subview_5 : memref<2x9xf32> to memref<2x9xf32, strided<[16, 1], offset: 1>>
    scf.parallel (%arg2, %arg3) = (%c0, %c0) to (%c2, %c5) step (%c1, %c1) {
      memref.store %cst_0, %subview[%c0] : memref<1xf32, strided<[1]>>
      memref.store %false, %subview_4[%c0] : memref<1xi1, strided<[1]>>
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.muli %0, %c2_i32 : i32
      scf.for %arg4 = %c0 to %c3 step %c1 {
        %4 = arith.index_cast %arg4 : index to i32
        %5 = arith.addi %1, %4 : i32
        %6 = arith.index_cast %5 : i32 to index
        %7 = memref.load %alloca_3[%arg2, %6] : memref<2x16xf32>
        %8 = memref.load %subview_4[%c0] : memref<1xi1, strided<[1]>>
        %9 = arith.cmpf uno, %7, %7 : f32
        %10 = arith.ori %8, %9 : i1
        memref.store %10, %subview_4[%c0] : memref<1xi1, strided<[1]>>
        %11 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        %12 = arith.cmpf ogt, %11, %7 : f32
        %13 = arith.select %12, %11, %7 : f32
        memref.store %13, %subview[%c0] : memref<1xf32, strided<[1]>>
      }
      %2 = memref.load %subview_4[%c0] : memref<1xi1, strided<[1]>>
      %3 = scf.if %2 -> (f32) {
        scf.yield %cst : f32
      } else {
        %4 = memref.load %subview[%c0] : memref<1xf32, strided<[1]>>
        scf.yield %4 : f32
      }
      memref.store %3, %arg1[%arg2, %arg3] : memref<2x5xf32>
      scf.reduce 
    }
    return
  }
}

