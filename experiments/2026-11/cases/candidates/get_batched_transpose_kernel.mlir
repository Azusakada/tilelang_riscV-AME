!m = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
module {
  func.func private @tile(%s: !llvm.ptr, %d: !llvm.ptr, %f: i64, %stride: i64) {
    %u = llvm.mlir.undef : !m
    %c = "ame.msettyp"(%u, %f) : (!m, i64) -> !m
    %v = "ame.mls.st"(%c, %s, %stride) : (!m, !llvm.ptr, i64) -> !m
    "ame.mss.tst"(%v, %d, %stride) : (!m, !llvm.ptr, i64) -> ()
    return
  }
  func.func private @transpose_packed(%s: !llvm.ptr, %d: !llvm.ptr) {
    %z = arith.constant 0 : index
    %one = arith.constant 1 : index
    %four = arith.constant 4 : index
    %sixteen = arith.constant 16 : index
    %n = arith.constant 256 : index
    %fmt = arith.constant 540016928 : i64
    %stride = arith.constant 256 : i64
    %side = arith.constant 64 : index
    %batch = arith.constant 2 : index
    %matrix = arith.constant 4096 : index
    scf.for %b = %z to %batch step %one {
      %base = arith.muli %b, %matrix : index
      scf.for %i = %z to %side step %four {
        scf.for %j = %z to %side step %four {
          %r = arith.muli %i, %side : index
          %c = arith.muli %j, %side : index
          %row = arith.addi %base, %r : index
          %col = arith.addi %base, %c : index
          %x = arith.addi %row, %j : index
          %y = arith.addi %col, %i : index
    %sx = arith.index_cast %x : index to i64
    %sxp = llvm.getelementptr %s[%sx] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    %dy = arith.index_cast %y : index to i64
    %dyp = llvm.getelementptr %d[%dy] : (!llvm.ptr, i64) -> !llvm.ptr, i32
    func.call @tile(%sxp, %dyp, %fmt, %stride) : (!llvm.ptr, !llvm.ptr, i64, i64) -> ()
        }
      }
    }
    return
  }

  func.func private @original(%arg0: memref<?x?x?xf32, strided<[?, ?, 1]>>, %arg1: memref<?x?x?xf32>) {
    %alloca = memref.alloca() : memref<4xf32>
    %alloca_0 = memref.alloca() : memref<4x4xf32>
    %alloca_1 = memref.alloca() : memref<64x68xf32>
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?x?x?xf32, strided<[?, ?, 1]>>
    %c1 = arith.constant 1 : index
    %dim_2 = memref.dim %arg0, %c1 : memref<?x?x?xf32, strided<[?, ?, 1]>>
    %c2 = arith.constant 2 : index
    %dim_3 = memref.dim %arg0, %c2 : memref<?x?x?xf32, strided<[?, ?, 1]>>
    %c0_4 = arith.constant 0 : index
    %0 = arith.index_cast %dim_3 : index to i32
    %c64_i32 = arith.constant 64 : i32
    %1 = arith.floordivsi %0, %c64_i32 : i32
    %2 = arith.index_cast %1 : i32 to index
    %c1_5 = arith.constant 1 : index
    scf.for %arg2 = %c0_4 to %2 step %c1_5 {
      %c0_6 = arith.constant 0 : index
      %3 = arith.index_cast %dim_2 : index to i32
      %c64_i32_7 = arith.constant 64 : i32
      %4 = arith.floordivsi %3, %c64_i32_7 : i32
      %5 = arith.index_cast %4 : i32 to index
      %c1_8 = arith.constant 1 : index
      scf.for %arg3 = %c0_6 to %5 step %c1_8 {
        %c0_9 = arith.constant 0 : index
        %c1_10 = arith.constant 1 : index
        scf.for %arg4 = %c0_9 to %dim step %c1_10 {
          %cst = arith.constant 0.000000e+00 : f32
          linalg.fill ins(%cst : f32) outs(%alloca_1 : memref<64x68xf32>)
          %c0_i32 = arith.constant 0 : i32
          %c0_i32_11 = arith.constant 0 : i32
          %c0_12 = arith.constant 0 : index
          %c256_i32 = arith.constant 256 : i32
          %6 = arith.index_cast %c256_i32 : i32 to index
          %c1_13 = arith.constant 1 : index
          scf.for %arg5 = %c0_12 to %6 step %c1_13 {
            %c0_19 = arith.constant 0 : index
            %c1_i32 = arith.constant 1 : i32
            %8 = arith.index_cast %c1_i32 : i32 to index
            %c1_20 = arith.constant 1 : index
            scf.for %arg6 = %c0_19 to %8 step %c1_20 {
              %c0_21 = arith.constant 0 : index
              %c1_i32_22 = arith.constant 1 : i32
              %9 = arith.index_cast %c1_i32_22 : i32 to index
              %c1_23 = arith.constant 1 : index
              scf.for %arg7 = %c0_21 to %9 step %c1_23 {
                %c0_i32_24 = arith.constant 0 : i32
                %10 = arith.index_cast %c0_i32_24 : i32 to index
                %c1_i32_25 = arith.constant 1 : i32
                %11 = arith.index_cast %c1_i32_25 : i32 to index
                %c1_26 = arith.constant 1 : index
                %12 = arith.addi %10, %11 : index
                scf.for %arg8 = %10 to %12 step %c1_26 {
                  %c0_i32_27 = arith.constant 0 : i32
                  %13 = arith.index_cast %c0_i32_27 : i32 to index
                  %c4_i32 = arith.constant 4 : i32
                  %14 = arith.index_cast %c4_i32 : i32 to index
                  %c1_28 = arith.constant 1 : index
                  %15 = arith.addi %13, %14 : index
                  scf.for %arg9 = %13 to %15 step %c1_28 {
                    %c0_i32_32 = arith.constant 0 : i32
                    %19 = arith.index_cast %c0_i32_32 : i32 to index
                    %c4_i32_33 = arith.constant 4 : i32
                    %20 = arith.index_cast %c4_i32_33 : i32 to index
                    %c1_34 = arith.constant 1 : index
                    %21 = arith.addi %19, %20 : index
                    scf.for %arg10 = %19 to %21 step %c1_34 {
                      %25 = arith.index_cast %arg3 : index to i32
                      %c64_i32_38 = arith.constant 64 : i32
                      %26 = arith.muli %25, %c64_i32_38 : i32
                      %27 = arith.index_cast %arg5 : index to i32
                      %c16_i32 = arith.constant 16 : i32
                      %28 = arith.floordivsi %27, %c16_i32 : i32
                      %c4_i32_39 = arith.constant 4 : i32
                      %29 = arith.muli %28, %c4_i32_39 : i32
                      %30 = arith.addi %26, %29 : i32
                      %31 = arith.index_cast %arg9 : index to i32
                      %32 = arith.addi %30, %31 : i32
                      %33 = arith.index_cast %32 : i32 to index
                      %34 = arith.index_cast %arg2 : index to i32
                      %c64_i32_40 = arith.constant 64 : i32
                      %35 = arith.muli %34, %c64_i32_40 : i32
                      %36 = arith.index_cast %arg5 : index to i32
                      %c16_i32_41 = arith.constant 16 : i32
                      %37 = arith.floordivsi %36, %c16_i32_41 : i32
                      %38 = arith.muli %37, %c16_i32_41 : i32
                      %39 = arith.subi %36, %38 : i32
                      %c4_i32_42 = arith.constant 4 : i32
                      %40 = arith.muli %39, %c4_i32_42 : i32
                      %41 = arith.addi %35, %40 : i32
                      %42 = arith.index_cast %arg10 : index to i32
                      %43 = arith.addi %41, %42 : i32
                      %44 = arith.index_cast %43 : i32 to index
                      %45 = memref.load %arg0[%arg4, %33, %44] : memref<?x?x?xf32, strided<[?, ?, 1]>>
                      memref.store %45, %alloca[%arg10] : memref<4xf32>
                    }
                    %c0_i32_35 = arith.constant 0 : i32
                    %22 = arith.index_cast %c0_i32_35 : i32 to index
                    %c4_i32_36 = arith.constant 4 : i32
                    %23 = arith.index_cast %c4_i32_36 : i32 to index
                    %c1_37 = arith.constant 1 : index
                    %24 = arith.addi %22, %23 : index
                    scf.for %arg10 = %22 to %24 step %c1_37 {
                      %25 = memref.load %alloca[%arg10] : memref<4xf32>
                      memref.store %25, %alloca_0[%arg10, %arg9] : memref<4x4xf32>
                    }
                  }
                  %c0_i32_29 = arith.constant 0 : i32
                  %16 = arith.index_cast %c0_i32_29 : i32 to index
                  %c4_i32_30 = arith.constant 4 : i32
                  %17 = arith.index_cast %c4_i32_30 : i32 to index
                  %c1_31 = arith.constant 1 : index
                  %18 = arith.addi %16, %17 : index
                  scf.for %arg9 = %16 to %18 step %c1_31 {
                    %c0_i32_32 = arith.constant 0 : i32
                    %19 = arith.index_cast %c0_i32_32 : i32 to index
                    %c4_i32_33 = arith.constant 4 : i32
                    %20 = arith.index_cast %c4_i32_33 : i32 to index
                    %c1_34 = arith.constant 1 : index
                    %21 = arith.addi %19, %20 : index
                    scf.for %arg10 = %19 to %21 step %c1_34 {
                      %22 = arith.index_cast %arg5 : index to i32
                      %c16_i32 = arith.constant 16 : i32
                      %23 = arith.floordivsi %22, %c16_i32 : i32
                      %24 = arith.muli %23, %c16_i32 : i32
                      %25 = arith.subi %22, %24 : i32
                      %c4_i32_35 = arith.constant 4 : i32
                      %26 = arith.muli %25, %c4_i32_35 : i32
                      %27 = arith.index_cast %arg5 : index to i32
                      %c2_i32 = arith.constant 2 : i32
                      %28 = arith.floordivsi %27, %c2_i32 : i32
                      %29 = arith.index_cast %arg9 : index to i32
                      %30 = arith.addi %28, %29 : i32
                      %c4_i32_36 = arith.constant 4 : i32
                      %31 = arith.floordivsi %30, %c4_i32_36 : i32
                      %32 = arith.muli %31, %c4_i32_36 : i32
                      %33 = arith.subi %30, %32 : i32
                      %34 = arith.addi %26, %33 : i32
                      %35 = arith.index_cast %34 : i32 to index
                      %36 = arith.index_cast %arg5 : index to i32
                      %c16_i32_37 = arith.constant 16 : i32
                      %37 = arith.floordivsi %36, %c16_i32_37 : i32
                      %c4_i32_38 = arith.constant 4 : i32
                      %38 = arith.muli %37, %c4_i32_38 : i32
                      %39 = arith.index_cast %arg10 : index to i32
                      %40 = arith.addi %38, %39 : i32
                      %41 = arith.index_cast %40 : i32 to index
                      %42 = arith.index_cast %arg5 : index to i32
                      %c2_i32_39 = arith.constant 2 : i32
                      %43 = arith.floordivsi %42, %c2_i32_39 : i32
                      %44 = arith.index_cast %arg9 : index to i32
                      %45 = arith.addi %43, %44 : i32
                      %c4_i32_40 = arith.constant 4 : i32
                      %46 = arith.floordivsi %45, %c4_i32_40 : i32
                      %47 = arith.muli %46, %c4_i32_40 : i32
                      %48 = arith.subi %45, %47 : i32
                      %49 = arith.index_cast %48 : i32 to index
                      %50 = memref.load %alloca_0[%49, %arg10] : memref<4x4xf32>
                      memref.store %50, %alloca_1[%35, %41] : memref<64x68xf32>
                    }
                  }
                }
              }
            }
          }
          %c0_i32_14 = arith.constant 0 : i32
          %c0_i32_15 = arith.constant 0 : i32
          %c0_16 = arith.constant 0 : index
          %c256_i32_17 = arith.constant 256 : i32
          %7 = arith.index_cast %c256_i32_17 : i32 to index
          %c1_18 = arith.constant 1 : index
          scf.for %arg5 = %c0_16 to %7 step %c1_18 {
            %c0_19 = arith.constant 0 : index
            %c1_i32 = arith.constant 1 : i32
            %8 = arith.index_cast %c1_i32 : i32 to index
            %c1_20 = arith.constant 1 : index
            scf.for %arg6 = %c0_19 to %8 step %c1_20 {
              %c0_21 = arith.constant 0 : index
              %c1_i32_22 = arith.constant 1 : i32
              %9 = arith.index_cast %c1_i32_22 : i32 to index
              %c1_23 = arith.constant 1 : index
              scf.for %arg7 = %c0_21 to %9 step %c1_23 {
                %c0_i32_24 = arith.constant 0 : i32
                %10 = arith.index_cast %c0_i32_24 : i32 to index
                %c64_i32_25 = arith.constant 64 : i32
                %11 = arith.index_cast %c64_i32_25 : i32 to index
                %c1_26 = arith.constant 1 : index
                %12 = arith.addi %10, %11 : index
                scf.parallel (%arg8) = (%10) to (%12) step (%c1_26) {
                  %c0_i32_27 = arith.constant 0 : i32
                  %13 = arith.index_cast %c0_i32_27 : i32 to index
                  %c64_i32_28 = arith.constant 64 : i32
                  %14 = arith.index_cast %c64_i32_28 : i32 to index
                  %c1_29 = arith.constant 1 : index
                  %15 = arith.addi %13, %14 : index
                  scf.parallel (%arg9) = (%13) to (%15) step (%c1_29) {
                    %16 = arith.index_cast %arg2 : index to i32
                    %c64_i32_30 = arith.constant 64 : i32
                    %17 = arith.muli %16, %c64_i32_30 : i32
                    %18 = arith.index_cast %arg8 : index to i32
                    %19 = arith.addi %17, %18 : i32
                    %20 = arith.index_cast %19 : i32 to index
                    %21 = arith.index_cast %arg3 : index to i32
                    %c64_i32_31 = arith.constant 64 : i32
                    %22 = arith.muli %21, %c64_i32_31 : i32
                    %23 = arith.index_cast %arg9 : index to i32
                    %24 = arith.addi %22, %23 : i32
                    %25 = arith.index_cast %24 : i32 to index
                    %26 = memref.load %alloca_1[%arg8, %arg9] : memref<64x68xf32>
                    memref.store %26, %arg1[%arg4, %20, %25] : memref<?x?x?xf32>
                    scf.reduce 
                  }
                  scf.reduce 
                }
              }
            }
          }
        }
      }
    }
    return
  }

  func.func @tilelang_entry(%arg0: memref<?x?x?xf32, strided<[?, ?, 1]>>, %arg1: memref<?x?x?xf32>) attributes {llvm.emit_c_interface} {
    %i0 = arith.constant 0 : index
    %i1 = arith.constant 1 : index
    %i2 = arith.constant 2 : index
    %side = arith.constant 64 : index
    %area = arith.constant 4096 : index
    %dim0_0 = memref.dim %arg0, %i0 : memref<?x?x?xf32, strided<[?, ?, 1]>>
    %ok0_0 = arith.cmpi eq, %dim0_0, %i2 : index
    %dim0_1 = memref.dim %arg0, %i1 : memref<?x?x?xf32, strided<[?, ?, 1]>>
    %ok0_1 = arith.cmpi eq, %dim0_1, %side : index
    %dim0_2 = memref.dim %arg0, %i2 : memref<?x?x?xf32, strided<[?, ?, 1]>>
    %ok0_2 = arith.cmpi eq, %dim0_2, %side : index
    %dim1_0 = memref.dim %arg1, %i0 : memref<?x?x?xf32>
    %ok1_0 = arith.cmpi eq, %dim1_0, %i2 : index
    %dim1_1 = memref.dim %arg1, %i1 : memref<?x?x?xf32>
    %ok1_1 = arith.cmpi eq, %dim1_1, %side : index
    %dim1_2 = memref.dim %arg1, %i2 : memref<?x?x?xf32>
    %ok1_2 = arith.cmpi eq, %dim1_2, %side : index
    %base, %offset, %sizes:3, %strides:3 = memref.extract_strided_metadata %arg0 : memref<?x?x?xf32, strided<[?, ?, 1]>> -> memref<f32>, index, index, index, index, index, index, index
    %contig0 = arith.cmpi eq, %strides#0, %area : index
    %contig1 = arith.cmpi eq, %strides#1, %side : index
    %contig2 = arith.cmpi eq, %strides#2, %i1 : index
    %offset_ok = arith.cmpi eq, %offset, %i0 : index
    %cond0 = arith.andi %ok0_0, %ok0_1 : i1
    %cond1 = arith.andi %cond0, %ok0_2 : i1
    %cond2 = arith.andi %cond1, %ok1_0 : i1
    %cond3 = arith.andi %cond2, %ok1_1 : i1
    %cond4 = arith.andi %cond3, %ok1_2 : i1
    %cond5 = arith.andi %cond4, %contig0 : i1
    %cond6 = arith.andi %cond5, %contig1 : i1
    %cond7 = arith.andi %cond6, %contig2 : i1
    %cond8 = arith.andi %cond7, %offset_ok : i1
    scf.if %cond8 {
      %addr0 = memref.extract_aligned_pointer_as_index %arg0 : memref<?x?x?xf32, strided<[?, ?, 1]>> -> index
      %raw0 = arith.index_cast %addr0 : index to i64
      %ptr0 = llvm.inttoptr %raw0 : i64 to !llvm.ptr
      %addr1 = memref.extract_aligned_pointer_as_index %arg1 : memref<?x?x?xf32> -> index
      %raw1 = arith.index_cast %addr1 : index to i64
      %ptr1 = llvm.inttoptr %raw1 : i64 to !llvm.ptr
      func.call @transpose_packed(%ptr0, %ptr1) : (!llvm.ptr, !llvm.ptr) -> ()
    } else {
      func.call @original(%arg0, %arg1) : (memref<?x?x?xf32, strided<[?, ?, 1]>>, memref<?x?x?xf32>) -> ()
    }
    return
  }
}
