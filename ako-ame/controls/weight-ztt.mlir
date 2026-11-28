!m = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
module {
  func.func private @ztt_mul(%out: !llvm.ptr, %x: !llvm.ptr, %y: !llvm.ptr, %fmt: i64) {
    %a = llvm.mlir.undef : !m
    %b = llvm.mlir.undef : !m
    %ac = "ame.msettyp"(%a, %fmt) : (!m, i64) -> !m
    %bc = "ame.msettyp"(%b, %fmt) : (!m, i64) -> !m
    %av = "ame.mls.rm"(%ac, %x) : (!m, !llvm.ptr) -> !m
    %bv = "ame.mls.rm"(%bc, %y) : (!m, !llvm.ptr) -> !m
    %p = "ame.mmul.ew"(%av, %av, %bv) : (!m, !m, !m) -> !m
    "ame.mss.rm"(%p, %out) : (!m, !llvm.ptr) -> ()
    return
  }
  func.func private @single(%a: memref<4x4xf32>, %b: memref<4x4xf32>, %out: memref<4x4xf32, strided<[4, 1], offset: ?>>) {
    %a_base = memref.extract_aligned_pointer_as_index %a : memref<4x4xf32> -> index
    %b_base = memref.extract_aligned_pointer_as_index %b : memref<4x4xf32> -> index
    %out_base = memref.extract_aligned_pointer_as_index %out : memref<4x4xf32, strided<[4, 1], offset: ?>> -> index
    %basebuf, %off, %sizes:2, %strides:2 = memref.extract_strided_metadata %out : memref<4x4xf32, strided<[4, 1], offset: ?>> -> memref<f32>, index, index, index, index, index
    %four_bytes = arith.constant 4 : index
    %delta = arith.muli %off, %four_bytes : index
    %out_addr = arith.addi %out_base, %delta : index
    %i0 = arith.index_cast %out_addr : index to i64
    %ptr0 = llvm.inttoptr %i0 : i64 to !llvm.ptr
    %i1 = arith.index_cast %a_base : index to i64
    %ptr1 = llvm.inttoptr %i1 : i64 to !llvm.ptr
    %i2 = arith.index_cast %b_base : index to i64
    %ptr2 = llvm.inttoptr %i2 : i64 to !llvm.ptr
    %fmt = arith.constant 540016928 : i64
    func.call @ztt_mul(%ptr0, %ptr1, %ptr2, %fmt) : (!llvm.ptr, !llvm.ptr, !llvm.ptr, i64) -> ()
    return
  }
    func.func @fused_weight(%a: memref<4x256xbf16>, %b: memref<4x256xbf16>, %out: memref<4x256xf32>) attributes {llvm.emit_c_interface} {
      %zero = arith.constant 0 : index
      %one = arith.constant 1 : index
      %two = arith.constant 2 : index
      %four = arith.constant 4 : index
      %sixteen = arith.constant 16 : index
      %width = arith.constant 256 : index
      %z = arith.constant 0.0 : f32
      %unit = arith.constant 1.0 : f32
      %half = arith.constant 0.5 : f32
      %eps = arith.constant 1.0e-6 : f32
      %scalar = arith.constant 0.75 : f32
      %widthf = arith.constant 256.0 : f32
      %aa = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %bb = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %pp = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      scf.for %h = %zero to %four step %one {
        scf.for %base = %zero to %width step %sixteen {
          scf.for %r = %zero to %four step %one {
            scf.for %c = %zero to %four step %one {
              %v1 = arith.muli %r, %four : index
              %v2 = arith.addi %v1, %c : index
              %v3 = arith.addi %base, %v2 : index
              %v4 = memref.load %a[%h,%v3] : memref<4x256xbf16>
              %v5 = arith.extf %v4 : bf16 to f32
              memref.store %v5, %aa[%r,%c] : memref<4x4xf32>
              %v6 = memref.load %b[%h,%v3] : memref<4x256xbf16>
              %v7 = arith.extf %v6 : bf16 to f32
              memref.store %v7, %bb[%r,%c] : memref<4x4xf32>
            }
          }
          %row = arith.muli %h, %width : index
          %offset = arith.addi %row, %base : index
          %target = memref.reinterpret_cast %out to offset: [%offset], sizes: [4, 4], strides: [4, 1] : memref<4x256xf32> to memref<4x4xf32, strided<[4, 1], offset: ?>>
          func.call @single(%aa, %bb, %target) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32, strided<[4, 1], offset: ?>>) -> ()
        }
      }
      return
    }
}
