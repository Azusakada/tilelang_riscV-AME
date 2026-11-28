module {
  func.func @tilelang_entry(%arg0: memref<?x3xi64>, %arg1: memref<4xf32>, %arg2: i32) attributes {llvm.emit_c_interface} {
    %c3 = arith.constant 3 : index
    %c128 = arith.constant 128 : index
    %c2 = arith.constant 2 : index
    %c4_i32 = arith.constant 4 : i32
    %c131_i32 = arith.constant 131 : i32
    %c256_i32 = arith.constant 256 : i32
    %c255_i32 = arith.constant 255 : i32
    %c1_i32 = arith.constant 1 : i32
    %c128_i32 = arith.constant 128 : i32
    %c0_i32 = arith.constant 0 : i32
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloca = memref.alloca() : memref<128xi32>
    %dim = memref.dim %arg0, %c0 : memref<?x3xi64>
    %0 = arith.index_cast %dim : index to i32
    %1 = arith.addi %0, %c255_i32 : i32
    scf.for %arg3 = %c0 to %c2 step %c1 {
      linalg.fill ins(%c0_i32 : i32) outs(%alloca : memref<128xi32>)
      scf.for %arg4 = %c0 to %c128 step %c1 {
        scf.for %arg5 = %c0 to %c128 step %c1 {
          memref.store %c0_i32, %alloca[%arg5] : memref<128xi32>
        }
      }
      %2 = arith.index_cast %arg3 : index to i32
      %3 = arith.muli %2, %c128_i32 : i32
      scf.for %arg4 = %c0 to %c128 step %c1 {
        %4 = arith.index_cast %arg4 : index to i32
        %5 = arith.subi %1, %4 : i32
        %6 = arith.subi %5, %3 : i32
        %7 = arith.floordivsi %6, %c256_i32 : i32
        %8 = arith.index_cast %7 : i32 to index
        scf.for %arg5 = %c0 to %8 step %c1 {
          %9 = arith.index_cast %arg5 : index to i32
          %10 = arith.muli %9, %c256_i32 : i32
          %11 = arith.addi %10, %3 : i32
          %12 = arith.addi %11, %4 : i32
          %13 = arith.index_cast %12 : i32 to index
          scf.for %arg6 = %c0 to %c3 step %c1 {
            %14 = memref.load %arg0[%13, %arg6] : memref<?x3xi64>
            %15 = arith.trunci %14 : i64 to i32
            %16 = arith.cmpi sge, %15, %c0_i32 : i32
            scf.if %16 {
              %17 = arith.index_cast %15 : i32 to index
              %18 = memref.load %alloca[%17] : memref<128xi32>
              %19 = arith.addi %18, %c1_i32 : i32
              memref.store %19, %alloca[%17] : memref<128xi32>
            }
          }
        }
      }
      scf.for %arg4 = %c0 to %c128 step %c1 {
        %4 = arith.index_cast %arg4 : index to i32
        %5 = arith.subi %c131_i32, %4 : i32
        %6 = arith.floordivsi %5, %c128_i32 : i32
        %7 = arith.index_cast %6 : i32 to index
        scf.for %arg5 = %c0 to %7 step %c1 {
          %8 = memref.load %alloca[%arg4] : memref<128xi32>
          %9 = arith.cmpi sgt, %8, %c0_i32 : i32
          scf.if %9 {
            %10 = memref.load %arg1[%arg4] : memref<4xf32>
            %11 = memref.load %alloca[%arg4] : memref<128xi32>
            %12 = arith.muli %11, %c4_i32 : i32
            %13 = arith.sitofp %12 : i32 to f32
            %14 = arith.muli %0, %arg2 : i32
            %15 = arith.sitofp %14 : i32 to f32
            %16 = arith.divf %13, %15 : f32
            %17 = arith.addf %10, %16 : f32
            memref.store %17, %arg1[%arg4] : memref<4xf32>
          }
        }
      }
    }
    return
  }
}

