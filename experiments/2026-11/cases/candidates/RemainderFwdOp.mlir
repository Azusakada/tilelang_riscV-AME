module {
  func.func @tilelang_entry(%arg0: memref<256xf32>, %arg1: memref<256xf32>, %arg2: memref<256xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c256 = arith.constant 256 : index
    %c512 = arith.constant 512 : index
    %cst = arith.constant 1.000000e+00 : f32
    %cst_0 = arith.constant -1.000000e+00 : f32
    %cst_1 = arith.constant 0x7F800000 : f32
    %cst_2 = arith.constant 0x4A800000 : f32
    %c4_i32 = arith.constant 4 : i32
    %cst_3 = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<512xf32>
    %alloca_4 = memref.alloca() : memref<512xf32>
    %alloca_5 = memref.alloca() : memref<512xf32>
    linalg.fill ins(%cst_3 : f32) outs(%alloca_5 : memref<512xf32>)
    linalg.fill ins(%cst_3 : f32) outs(%alloca_4 : memref<512xf32>)
    linalg.fill ins(%cst_3 : f32) outs(%alloca : memref<512xf32>)
    scf.for %arg3 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg3, %c256 : index
      %1 = scf.if %0 -> (f32) {
        %2 = memref.load %arg0[%arg3] : memref<256xf32>
        scf.yield %2 : f32
      } else {
        scf.yield %cst_3 : f32
      }
      memref.store %1, %alloca_5[%arg3] : memref<512xf32>
    }
    scf.for %arg3 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg3, %c256 : index
      %1 = scf.if %0 -> (f32) {
        %2 = memref.load %arg1[%arg3] : memref<256xf32>
        scf.yield %2 : f32
      } else {
        scf.yield %cst_3 : f32
      }
      memref.store %1, %alloca_4[%arg3] : memref<512xf32>
    }
    scf.parallel (%arg3, %arg4) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.muli %0, %c4_i32 : i32
      %2 = arith.index_cast %arg4 : index to i32
      %3 = arith.addi %1, %2 : i32
      %4 = arith.index_cast %3 : i32 to index
      %5 = memref.load %alloca_5[%4] : memref<512xf32>
      %6 = memref.load %alloca_4[%4] : memref<512xf32>
      %7 = arith.divf %5, %6 : f32
      %8 = math.absf %7 : f32
      %9 = arith.cmpf olt, %8, %cst_2 : f32
      %10 = math.absf %6 : f32
      %11 = arith.cmpf olt, %10, %cst_1 : f32
      %12 = arith.andi %9, %11 : i1
      %13 = scf.if %12 -> (f32) {
        %14 = math.floor %7 : f32
        %15 = arith.mulf %14, %cst_0 : f32
        %16 = math.copysign %5, %7 : f32
        %17 = math.fma %15, %10, %16 : f32
        %18 = arith.cmpf olt, %17, %cst_3 : f32
        %19 = scf.if %18 -> (f32) {
          %24 = arith.subf %14, %cst : f32
          scf.yield %24 : f32
        } else {
          scf.yield %14 : f32
        }
        %20 = arith.mulf %19, %cst_0 : f32
        %21 = math.fma %20, %6, %5 : f32
        %22 = arith.cmpf oeq, %21, %cst_3 : f32
        %23 = scf.if %22 -> (f32) {
          %24 = math.copysign %cst_3, %5 : f32
          scf.yield %24 : f32
        } else {
          scf.yield %21 : f32
        }
        scf.yield %23 : f32
      } else {
        %14 = arith.remf %5, %6 : f32
        %15 = arith.cmpf une, %14, %cst_3 : f32
        %16 = arith.cmpf olt, %6, %cst_3 : f32
        %17 = arith.cmpf olt, %14, %cst_3 : f32
        %18 = arith.cmpi ne, %16, %17 : i1
        %19 = arith.andi %15, %18 : i1
        %20 = scf.if %19 -> (f32) {
          %21 = arith.addf %14, %6 : f32
          scf.yield %21 : f32
        } else {
          scf.yield %14 : f32
        }
        scf.yield %20 : f32
      }
      memref.store %13, %alloca[%4] : memref<512xf32>
      scf.reduce 
    }
    scf.for %arg3 = %c0 to %c512 step %c1 {
      %0 = arith.cmpi slt, %arg3, %c256 : index
      scf.if %0 {
        %1 = memref.load %alloca[%arg3] : memref<512xf32>
        memref.store %1, %arg2[%arg3] : memref<256xf32>
      }
    }
    return
  }
}

