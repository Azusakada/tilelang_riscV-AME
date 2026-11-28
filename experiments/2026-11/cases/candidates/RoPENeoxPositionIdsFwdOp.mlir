module {
  func.func @tilelang_entry(%arg0: memref<64xf32>, %arg1: memref<8x2xf32>, %arg2: memref<8x2xf32>, %arg3: memref<4xi32>, %arg4: memref<1xi32>, %arg5: memref<64xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.000000e+00 : f32
    %c8_i32 = arith.constant 8 : i32
    %c2_i32 = arith.constant 2 : i32
    %c16_i32 = arith.constant 16 : i32
    %c7_i32 = arith.constant 7 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1 = arith.constant 1 : index
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg6 : index to i32
      %1 = arith.cmpi slt, %0, %c1_i32 : i32
      scf.if %1 {
        %2 = arith.muli %0, %c4_i32 : i32
        %3 = arith.index_cast %arg7 : index to i32
        %4 = arith.addi %2, %3 : i32
        %5 = arith.index_cast %4 : i32 to index
        %6 = memref.load %arg3[%5] : memref<4xi32>
        %7 = arith.cmpi slt, %6, %c7_i32 : i32
        %8 = arith.select %7, %6, %c7_i32 : i32
        %9 = arith.cmpi slt, %8, %c0_i32 : i32
        %10 = arith.select %9, %c0_i32, %8 : i32
        %11 = arith.cmpi ne, %6, %10 : i32
        scf.if %11 {
          %12 = memref.load %arg4[%c0] : memref<1xi32>
          %13 = arith.addi %12, %c1_i32 : i32
          memref.store %13, %arg4[%c0] : memref<1xi32>
        }
      }
      scf.reduce 
    }
    scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg6 : index to i32
      %1 = arith.cmpi slt, %0, %c4_i32 : i32
      scf.if %1 {
        %2 = memref.load %arg3[%arg6] : memref<4xi32>
        %3 = arith.cmpi slt, %2, %c7_i32 : i32
        %4 = arith.select %3, %2, %c7_i32 : i32
        %5 = arith.cmpi slt, %4, %c0_i32 : i32
        %6 = arith.select %5, %c0_i32, %4 : i32
        %7 = arith.muli %0, %c16_i32 : i32
        %8 = arith.index_cast %arg7 : index to i32
        %9 = arith.floordivsi %8, %c2_i32 : i32
        %10 = arith.muli %9, %c8_i32 : i32
        %11 = arith.addi %7, %10 : i32
        %12 = arith.muli %9, %c2_i32 : i32
        %13 = arith.subi %8, %12 : i32
        %14 = arith.addi %11, %13 : i32
        %15 = arith.index_cast %14 : i32 to index
        %16 = memref.load %arg0[%15] : memref<64xf32>
        %17 = arith.addi %14, %c2_i32 : i32
        %18 = arith.index_cast %17 : i32 to index
        %19 = memref.load %arg0[%18] : memref<64xf32>
        %20 = arith.cmpi sge, %6, %c0_i32 : i32
        %21 = arith.cmpi slt, %6, %c8_i32 : i32
        %22 = arith.andi %20, %21 : i1
        %23:2 = scf.if %22 -> (f32, f32) {
          %30 = arith.index_cast %6 : i32 to index
          %31 = arith.index_cast %13 : i32 to index
          %32 = memref.load %arg1[%30, %31] : memref<8x2xf32>
          %33 = memref.load %arg2[%30, %31] : memref<8x2xf32>
          scf.yield %32, %33 : f32, f32
        } else {
          scf.yield %cst, %cst : f32, f32
        }
        %24 = arith.mulf %16, %23#0 : f32
        %25 = arith.mulf %19, %23#1 : f32
        %26 = arith.subf %24, %25 : f32
        memref.store %26, %arg5[%15] : memref<64xf32>
        %27 = arith.mulf %19, %23#0 : f32
        %28 = arith.mulf %16, %23#1 : f32
        %29 = arith.addf %27, %28 : f32
        memref.store %29, %arg5[%18] : memref<64xf32>
      }
      scf.reduce 
    }
    scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c128, %c4) step (%c1, %c1) {
      %0 = arith.index_cast %arg6 : index to i32
      %1 = arith.cmpi slt, %0, %c8_i32 : i32
      scf.if %1 {
        %2 = arith.muli %0, %c8_i32 : i32
        %3 = arith.index_cast %arg7 : index to i32
        %4 = arith.addi %2, %3 : i32
        %5 = arith.addi %4, %c4_i32 : i32
        %6 = arith.index_cast %5 : i32 to index
        %7 = memref.load %arg0[%6] : memref<64xf32>
        memref.store %7, %arg5[%6] : memref<64xf32>
      }
      scf.reduce 
    }
    return
  }
}

