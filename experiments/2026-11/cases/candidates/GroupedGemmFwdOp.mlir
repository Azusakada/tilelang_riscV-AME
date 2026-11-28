module {
  func.func @tilelang_entry(%arg0: memref<2x4xf32>, %arg1: memref<2x4x4xf32>, %arg2: memref<2x4xf32>, %arg3: memref<2xi32>, %arg4: memref<2xi32>) attributes {llvm.emit_c_interface} {
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %c2_i32 = arith.constant 2 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<1xi32>
    %alloca_0 = memref.alloca() : memref<1xi32>
    %alloca_1 = memref.alloca() : memref<1xi32>
    %alloca_2 = memref.alloca() : memref<1xi32>
    %alloca_3 = memref.alloca() : memref<1x4xf32>
    %alloca_4 = memref.alloca() : memref<3xi32>
    %alloca_5 = memref.alloca() : memref<4x4xf32>
    %alloca_6 = memref.alloca() : memref<1x4xf32>
    scf.for %arg5 = %c0 to %c4 step %c1 {
      linalg.fill ins(%cst : f32) outs(%alloca_6 : memref<1x4xf32>)
      linalg.fill ins(%cst : f32) outs(%alloca_5 : memref<4x4xf32>)
      linalg.fill ins(%c0_i32 : i32) outs(%alloca_4 : memref<3xi32>)
      linalg.fill ins(%cst : f32) outs(%alloca_3 : memref<1x4xf32>)
      memref.store %c0_i32, %alloca_4[%c0] : memref<3xi32>
      scf.for %arg6 = %c0 to %c2 step %c1 {
        %3 = arith.index_cast %arg6 : index to i32
        %4 = arith.addi %3, %c1_i32 : i32
        %5 = arith.index_cast %4 : i32 to index
        %6 = memref.load %alloca_4[%arg6] : memref<3xi32>
        %7 = memref.load %arg3[%arg6] : memref<2xi32>
        %8 = arith.addi %6, %7 : i32
        memref.store %8, %alloca_4[%5] : memref<3xi32>
      }
      %0 = arith.index_cast %arg5 : index to i32
      %1 = memref.load %alloca_4[%c2] : memref<3xi32>
      %2 = arith.cmpi slt, %0, %1 : i32
      scf.if %2 {
        memref.store %c0_i32, %alloca_2[%c0] : memref<1xi32>
        memref.store %c1_i32, %alloca_1[%c0] : memref<1xi32>
        %3 = memref.load %alloca_2[%c0] : memref<1xi32>
        %4 = memref.load %alloca_1[%c0] : memref<1xi32>
        %5 = arith.addi %3, %4 : i32
        %6 = arith.shrsi %5, %c1_i32 : i32
        %7 = arith.addi %6, %c1_i32 : i32
        %8 = arith.index_cast %7 : i32 to index
        %9 = memref.load %alloca_4[%8] : memref<3xi32>
        %10 = arith.cmpi sle, %9, %0 : i32
        scf.if %10 {
          memref.store %7, %alloca_2[%c0] : memref<1xi32>
        } else {
          memref.store %6, %alloca_1[%c0] : memref<1xi32>
        }
        %11 = memref.load %alloca_2[%c0] : memref<1xi32>
        memref.store %11, %alloca[%c0] : memref<1xi32>
        %12 = memref.load %alloca_2[%c0] : memref<1xi32>
        %13 = arith.index_cast %12 : i32 to index
        %14 = memref.load %alloca_4[%13] : memref<3xi32>
        %15 = arith.subi %0, %14 : i32
        memref.store %15, %alloca_0[%c0] : memref<1xi32>
        %16 = memref.load %alloca[%c0] : memref<1xi32>
        %17 = arith.cmpi sge, %16, %c0_i32 : i32
        %18 = arith.cmpi slt, %16, %c2_i32 : i32
        %19 = arith.andi %17, %18 : i1
        %20 = scf.if %19 -> (i32) {
          %32 = memref.load %alloca[%c0] : memref<1xi32>
          %33 = arith.index_cast %32 : i32 to index
          %34 = memref.load %arg4[%33] : memref<2xi32>
          scf.yield %34 : i32
        } else {
          scf.yield %c0_i32 : i32
        }
        %21 = memref.load %alloca_0[%c0] : memref<1xi32>
        %22 = arith.addi %20, %21 : i32
        %23 = scf.if %19 -> (i32) {
          %32 = memref.load %alloca[%c0] : memref<1xi32>
          %33 = arith.index_cast %32 : i32 to index
          %34 = memref.load %arg3[%33] : memref<2xi32>
          scf.yield %34 : i32
        } else {
          scf.yield %c0_i32 : i32
        }
        %24 = arith.subi %23, %21 : i32
        %25 = arith.cmpi sgt, %24, %c1_i32 : i32
        %26 = arith.select %25, %c1_i32, %24 : i32
        scf.for %arg6 = %c0 to %c4 step %c1 {
          memref.store %cst, %alloca_3[%c0, %arg6] : memref<1x4xf32>
        }
        %27 = arith.cmpi sgt, %26, %c0_i32 : i32
        %28 = arith.cmpi sge, %22, %c0_i32 : i32
        %29 = arith.andi %27, %28 : i1
        %30 = arith.cmpi slt, %22, %c2_i32 : i32
        %31 = arith.andi %29, %30 : i1
        scf.parallel (%arg6) = (%c0) to (%c4) step (%c1) {
          %32 = scf.if %31 -> (f32) {
            %33 = arith.index_cast %22 : i32 to index
            %34 = memref.load %arg0[%33, %arg6] : memref<2x4xf32>
            scf.yield %34 : f32
          } else {
            scf.yield %cst : f32
          }
          memref.store %32, %alloca_6[%c0, %arg6] : memref<1x4xf32>
          scf.reduce 
        }
        scf.parallel (%arg6, %arg7) = (%c0, %c0) to (%c4, %c4) step (%c1, %c1) {
          %32 = memref.load %alloca[%c0] : memref<1xi32>
          %33 = arith.cmpi sge, %32, %c0_i32 : i32
          %34 = arith.cmpi slt, %32, %c2_i32 : i32
          %35 = arith.andi %33, %34 : i1
          %36 = scf.if %35 -> (f32) {
            %37 = memref.load %alloca[%c0] : memref<1xi32>
            %38 = arith.index_cast %37 : i32 to index
            %39 = memref.load %arg1[%38, %arg6, %arg7] : memref<2x4x4xf32>
            scf.yield %39 : f32
          } else {
            scf.yield %cst : f32
          }
          memref.store %36, %alloca_5[%arg6, %arg7] : memref<4x4xf32>
          scf.reduce 
        }
        linalg.matmul_transpose_b ins(%alloca_6, %alloca_5 : memref<1x4xf32>, memref<4x4xf32>) outs(%alloca_3 : memref<1x4xf32>)
        scf.parallel (%arg6) = (%c0) to (%c4) step (%c1) {
          scf.if %27 {
            scf.if %28 {
              scf.if %30 {
                %32 = arith.index_cast %22 : i32 to index
                %33 = memref.load %alloca_3[%c0, %arg6] : memref<1x4xf32>
                memref.store %33, %arg2[%32, %arg6] : memref<2x4xf32>
              }
            }
          }
          scf.reduce 
        }
      }
    }
    return
  }
}

