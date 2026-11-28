module {
  func.func @tilelang_entry(%arg0: memref<?x4x17xbf16>, %arg1: memref<?x17xbf16>) attributes {llvm.emit_c_interface} {
    %c17 = arith.constant 17 : index
    %c4 = arith.constant 4 : index
    %c128 = arith.constant 128 : index
    %c32 = arith.constant 32 : index
    %c17_i32 = arith.constant 17 : i32
    %cst = arith.constant 0.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c32_i32 = arith.constant 32 : i32
    %c31_i32 = arith.constant 31 : i32
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<32x128xf32>
    %dim = memref.dim %arg0, %c0 : memref<?x4x17xbf16>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c31_i32 : i32
    %2 = arith.floordivsi %1, %c32_i32 : i32
    %3 = arith.index_cast %2 : i32 to index
    scf.for %arg2 = %c0 to %3 step %c1 {
      linalg.fill ins(%cst : f32) outs(%alloca : memref<32x128xf32>)
      scf.for %arg3 = %c0 to %c32 step %c1 {
        scf.for %arg4 = %c0 to %c128 step %c1 {
          memref.store %cst, %alloca[%arg3, %arg4] : memref<32x128xf32>
        }
      }
      %4 = arith.index_cast %arg2 : index to i32
      %5 = arith.muli %4, %c32_i32 : i32
      scf.for %arg3 = %c0 to %c4 step %c1 {
        scf.parallel (%arg4, %arg5) = (%c0, %c0) to (%c32, %c128) step (%c1, %c1) {
          %7 = arith.index_cast %arg4 : index to i32
          %8 = arith.addi %5, %7 : i32
          %9 = arith.cmpi slt, %8, %0 : i32
          %10 = arith.index_cast %arg5 : index to i32
          %11 = arith.cmpi slt, %10, %c17_i32 : i32
          %12 = arith.andi %9, %11 : i1
          scf.if %12 {
            %13 = memref.load %alloca[%arg4, %arg5] : memref<32x128xf32>
            %14 = arith.index_cast %8 : i32 to index
            %15 = memref.load %arg0[%14, %arg3, %arg5] : memref<?x4x17xbf16>
            %16 = arith.extf %15 : bf16 to f32
            %17 = arith.addf %13, %16 : f32
            memref.store %17, %alloca[%arg4, %arg5] : memref<32x128xf32>
          }
          scf.reduce 
        }
      }
      %6 = arith.index_cast %5 : i32 to index
      scf.for %arg3 = %c0 to %c32 step %c1 {
        %7 = arith.addi %arg3, %6 : index
        %8 = arith.cmpi slt, %7, %dim : index
        scf.for %arg4 = %c0 to %c128 step %c1 {
          %9 = arith.cmpi slt, %arg4, %c17 : index
          %10 = arith.andi %8, %9 : i1
          scf.if %10 {
            %11 = memref.load %alloca[%arg3, %arg4] : memref<32x128xf32>
            %12 = arith.truncf %11 : f32 to bf16
            memref.store %12, %arg1[%7, %arg4] : memref<?x17xbf16>
          }
        }
      }
    }
    return
  }
}

