module {
  func.func @tilelang_entry(%arg0: memref<384xf32>, %arg1: memref<384xi8>, %arg2: memref<3xf32>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c8 = arith.constant 8 : index
    %cst = arith.constant 0x4B400000 : f32
    %cst_0 = arith.constant 1.270000e+02 : f32
    %cst_1 = arith.constant -1.270000e+02 : f32
    %cst_2 = arith.constant -1.000000e+00 : f32
    %cst_3 = arith.constant 1.84467441E+19 : f32
    %cst_4 = arith.constant 8.67361737E-19 : f32
    %cst_5 = arith.constant 1.000000e+00 : f32
    %cst_6 = arith.constant 0.00787401571 : f32
    %cst_7 = arith.constant 0.000000e+00 : f32
    %c32 = arith.constant 32 : index
    %c2_i32 = arith.constant 2 : i32
    %c2147483647_i32 = arith.constant 2147483647 : i32
    %c96_i128 = arith.constant 96 : i128
    %c3 = arith.constant 3 : index
    %c64_i128 = arith.constant 64 : i128
    %c2 = arith.constant 2 : index
    %c32_i128 = arith.constant 32 : i128
    %c16_i32 = arith.constant 16 : i32
    %c128_i32 = arith.constant 128 : i32
    %c4_i32 = arith.constant 4 : i32
    %c12_i32 = arith.constant 12 : i32
    %c1_i32 = arith.constant 1 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %c0_i32 = arith.constant 0 : i32
    %alloca = memref.alloca() : memref<3xf32>
    %alloca_8 = memref.alloca() : memref<4xi8>
    %alloca_9 = memref.alloca() : memref<1xi32>
    %alloca_10 = memref.alloca() : memref<32x1xi32>
    %alloca_11 = memref.alloca() : memref<32x1xi32>
    %alloca_12 = memref.alloca() : memref<32x8x4xi32>
    scf.for %arg3 = %c0 to %c32 step %c1 {
      memref.store %c0_i32, %alloca_12[%arg3, %c0, %c0] : memref<32x8x4xi32>
    }
    scf.for %arg3 = %c0 to %c32 step %c1 {
      memref.store %c0_i32, %alloca_11[%arg3, %c0] : memref<32x1xi32>
    }
    scf.for %arg3 = %c0 to %c32 step %c1 {
      %subview = memref.subview %alloca_12[%arg3, 0, 0] [1, 8, 4] [1, 1, 1] : memref<32x8x4xi32> to memref<8x4xi32, strided<[4, 1], offset: ?>>
      %subview_13 = memref.subview %alloca_11[%arg3, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.cmpi slt, %0, %c12_i32 : i32
      scf.for %arg4 = %c0 to %c8 step %c1 {
        scf.if %1 {
          %2 = arith.floordivsi %0, %c4_i32 : i32
          %3 = arith.muli %2, %c128_i32 : i32
          %4 = arith.index_cast %arg4 : index to i32
          %5 = arith.muli %4, %c16_i32 : i32
          %6 = arith.addi %3, %5 : i32
          %7 = arith.muli %2, %c4_i32 : i32
          %8 = arith.subi %0, %7 : i32
          %9 = arith.muli %8, %c4_i32 : i32
          %10 = arith.addi %6, %9 : i32
          %11 = arith.index_cast %10 : i32 to index
          %12 = arith.muli %arg4, %c4 : index
          %13 = memref.load %arg0[%11] : memref<384xf32>
          %14 = arith.bitcast %13 : f32 to i32
          %15 = arith.extui %14 : i32 to i128
          %16 = arith.addi %11, %c1 : index
          %17 = memref.load %arg0[%16] : memref<384xf32>
          %18 = arith.bitcast %17 : f32 to i32
          %19 = arith.extui %18 : i32 to i128
          %20 = arith.shli %19, %c32_i128 : i128
          %21 = arith.ori %15, %20 : i128
          %22 = arith.addi %11, %c2 : index
          %23 = memref.load %arg0[%22] : memref<384xf32>
          %24 = arith.bitcast %23 : f32 to i32
          %25 = arith.extui %24 : i32 to i128
          %26 = arith.shli %25, %c64_i128 : i128
          %27 = arith.ori %21, %26 : i128
          %28 = arith.addi %11, %c3 : index
          %29 = memref.load %arg0[%28] : memref<384xf32>
          %30 = arith.bitcast %29 : f32 to i32
          %31 = arith.extui %30 : i32 to i128
          %32 = arith.shli %31, %c96_i128 : i128
          %33 = arith.ori %27, %32 : i128
          %34 = arith.trunci %33 : i128 to i32
          %35 = arith.divui %12, %c4 : index
          %36 = arith.remui %12, %c4 : index
          memref.store %34, %subview[%35, %36] : memref<8x4xi32, strided<[4, 1], offset: ?>>
          %37 = arith.shrui %33, %c32_i128 : i128
          %38 = arith.trunci %37 : i128 to i32
          %39 = arith.addi %12, %c1 : index
          %40 = arith.divui %39, %c4 : index
          %41 = arith.remui %39, %c4 : index
          memref.store %38, %subview[%40, %41] : memref<8x4xi32, strided<[4, 1], offset: ?>>
          %42 = arith.shrui %33, %c64_i128 : i128
          %43 = arith.trunci %42 : i128 to i32
          %44 = arith.addi %12, %c2 : index
          %45 = arith.divui %44, %c4 : index
          %46 = arith.remui %44, %c4 : index
          memref.store %43, %subview[%45, %46] : memref<8x4xi32, strided<[4, 1], offset: ?>>
          %47 = arith.shrui %33, %c96_i128 : i128
          %48 = arith.trunci %47 : i128 to i32
          %49 = arith.addi %12, %c3 : index
          %50 = arith.divui %49, %c4 : index
          %51 = arith.remui %49, %c4 : index
          memref.store %48, %subview[%50, %51] : memref<8x4xi32, strided<[4, 1], offset: ?>>
        }
      }
      memref.store %c0_i32, %subview_13[%c0] : memref<1xi32, strided<[1], offset: ?>>
      scf.for %arg4 = %c0 to %c8 step %c1 {
        scf.if %1 {
          scf.for %arg5 = %c0 to %c4 step %c1 {
            %2 = memref.load %subview[%arg4, %arg5] : memref<8x4xi32, strided<[4, 1], offset: ?>>
            %3 = arith.andi %2, %c2147483647_i32 : i32
            %4 = memref.load %subview_13[%c0] : memref<1xi32, strided<[1], offset: ?>>
            %5 = arith.cmpi ugt, %4, %3 : i32
            %6 = arith.select %5, %4, %3 : i32
            memref.store %6, %subview_13[%c0] : memref<1xi32, strided<[1], offset: ?>>
          }
        }
      }
    }
    scf.for %arg3 = %c0 to %c2 step %c1 {
      memref.copy %alloca_11, %alloca_10 : memref<32x1xi32> to memref<32x1xi32>
      %0 = arith.index_cast %arg3 : index to i32
      %1 = arith.shrsi %c2_i32, %0 : i32
      scf.for %arg4 = %c0 to %c32 step %c1 {
        %subview = memref.subview %alloca_11[%arg4, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
        %2 = memref.load %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
        %3 = arith.index_cast %arg4 : index to i32
        %4 = arith.xori %3, %1 : i32
        %5 = arith.index_cast %4 : i32 to index
        %6 = arith.cmpi ult, %5, %c32 : index
        %7 = arith.shli %c1_i32, %4 : i32
        %8 = arith.cmpi ne, %7, %c0_i32 : i32
        %9 = arith.andi %6, %8 : i1
        memref.store %2, %alloca_9[%c0] : memref<1xi32>
        scf.if %9 {
          %subview_13 = memref.subview %alloca_10[%5, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
          %13 = memref.load %subview_13[%c0] : memref<1xi32, strided<[1], offset: ?>>
          memref.store %13, %alloca_9[%c0] : memref<1xi32>
        }
        %10 = memref.load %alloca_9[%c0] : memref<1xi32>
        %11 = arith.cmpi ugt, %2, %10 : i32
        %12 = arith.select %11, %2, %10 : i32
        memref.store %12, %subview[%c0] : memref<1xi32, strided<[1], offset: ?>>
      }
    }
    scf.for %arg3 = %c0 to %c32 step %c1 {
      %subview = memref.subview %alloca_12[%arg3, 0, 0] [1, 8, 4] [1, 1, 1] : memref<32x8x4xi32> to memref<8x4xi32, strided<[4, 1], offset: ?>>
      %subview_13 = memref.subview %alloca_11[%arg3, 0] [1, 1] [1, 1] : memref<32x1xi32> to memref<1xi32, strided<[1], offset: ?>>
      %0 = memref.load %subview_13[%c0] : memref<1xi32, strided<[1], offset: ?>>
      %1 = arith.bitcast %0 : i32 to f32
      %2 = arith.cmpf olt, %cst_7, %1 : f32
      %3 = scf.if %2 -> (f32) {
        %13 = arith.mulf %1, %cst_6 : f32
        scf.yield %13 : f32
      } else {
        scf.yield %cst_5 : f32
      }
      memref.store %3, %alloca[%c0] : memref<3xf32>
      %4 = arith.index_cast %arg3 : index to i32
      %5 = arith.floordivsi %4, %c4_i32 : i32
      %6 = arith.muli %5, %c4_i32 : i32
      %7 = arith.subi %4, %6 : i32
      %8 = arith.cmpi eq, %7, %c0_i32 : i32
      %9 = arith.cmpi slt, %4, %c12_i32 : i32
      %10 = arith.andi %8, %9 : i1
      scf.if %10 {
        %13 = arith.index_cast %5 : i32 to index
        %14 = memref.load %alloca[%c0] : memref<3xf32>
        memref.store %14, %arg2[%13] : memref<3xf32>
      }
      %11 = memref.load %alloca[%c0] : memref<3xf32>
      %12 = arith.cmpf olt, %11, %cst_4 : f32
      scf.if %12 {
        %13 = memref.load %alloca[%c0] : memref<3xf32>
        %14 = arith.mulf %13, %cst_3 : f32
        memref.store %14, %alloca[%c1] : memref<3xf32>
        %15 = memref.load %alloca[%c1] : memref<3xf32>
        %16 = arith.divf %cst_5, %15 : f32
        memref.store %16, %alloca[%c2] : memref<3xf32>
        scf.for %arg4 = %c0 to %c8 step %c1 {
          scf.if %9 {
            scf.for %arg5 = %c0 to %c4 step %c1 {
              %23 = memref.load %subview[%arg4, %arg5] : memref<8x4xi32, strided<[4, 1], offset: ?>>
              %24 = arith.bitcast %23 : i32 to f32
              %25 = arith.mulf %24, %cst_3 : f32
              %26 = memref.load %alloca[%c2] : memref<3xf32>
              %27 = arith.mulf %25, %26 : f32
              %28 = arith.mulf %27, %cst_2 : f32
              %29 = memref.load %alloca[%c1] : memref<3xf32>
              %30 = math.fma %28, %29, %25 : f32
              %31 = math.fma %30, %26, %27 : f32
              %32 = arith.cmpf ogt, %31, %cst_1 : f32
              %33 = arith.select %32, %31, %cst_1 : f32
              %34 = arith.cmpf olt, %33, %cst_0 : f32
              %35 = arith.select %34, %33, %cst_0 : f32
              %36 = arith.addf %35, %cst : f32
              %37 = arith.bitcast %36 : f32 to i32
              %38 = arith.trunci %37 : i32 to i8
              memref.store %38, %alloca_8[%arg5] : memref<4xi8>
            }
            %17 = arith.muli %5, %c128_i32 : i32
            %18 = arith.index_cast %arg4 : index to i32
            %19 = arith.muli %18, %c16_i32 : i32
            %20 = arith.addi %17, %19 : i32
            %21 = arith.muli %7, %c4_i32 : i32
            %22 = arith.addi %20, %21 : i32
            scf.for %arg5 = %c0 to %c4 step %c1 {
              %23 = arith.index_cast %arg5 : index to i32
              %24 = arith.addi %22, %23 : i32
              %25 = arith.index_cast %24 : i32 to index
              %26 = memref.load %alloca_8[%arg5] : memref<4xi8>
              memref.store %26, %arg1[%25] : memref<384xi8>
            }
          }
        }
      } else {
        %13 = memref.load %alloca[%c0] : memref<3xf32>
        memref.store %13, %alloca[%c1] : memref<3xf32>
        %14 = memref.load %alloca[%c1] : memref<3xf32>
        %15 = arith.divf %cst_5, %14 : f32
        memref.store %15, %alloca[%c2] : memref<3xf32>
        scf.for %arg4 = %c0 to %c8 step %c1 {
          scf.if %9 {
            scf.for %arg5 = %c0 to %c4 step %c1 {
              %22 = memref.load %subview[%arg4, %arg5] : memref<8x4xi32, strided<[4, 1], offset: ?>>
              %23 = arith.bitcast %22 : i32 to f32
              %24 = memref.load %alloca[%c2] : memref<3xf32>
              %25 = arith.mulf %23, %24 : f32
              %26 = arith.mulf %25, %cst_2 : f32
              %27 = memref.load %alloca[%c1] : memref<3xf32>
              %28 = math.fma %26, %27, %23 : f32
              %29 = math.fma %28, %24, %25 : f32
              %30 = arith.addf %29, %cst : f32
              %31 = arith.bitcast %30 : f32 to i32
              %32 = arith.trunci %31 : i32 to i8
              memref.store %32, %alloca_8[%arg5] : memref<4xi8>
            }
            %16 = arith.muli %5, %c128_i32 : i32
            %17 = arith.index_cast %arg4 : index to i32
            %18 = arith.muli %17, %c16_i32 : i32
            %19 = arith.addi %16, %18 : i32
            %20 = arith.muli %7, %c4_i32 : i32
            %21 = arith.addi %19, %20 : i32
            scf.for %arg5 = %c0 to %c4 step %c1 {
              %22 = arith.index_cast %arg5 : index to i32
              %23 = arith.addi %21, %22 : i32
              %24 = arith.index_cast %23 : i32 to index
              %25 = memref.load %alloca_8[%arg5] : memref<4xi8>
              memref.store %25, %arg1[%24] : memref<384xi8>
            }
          }
        }
      }
    }
    return
  }
}

