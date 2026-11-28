module {
  func.func private @single(%a: memref<4x4xf32>, %b: memref<4x4xf32>, %out: memref<4x4xf32, strided<[4, 1], offset: ?>>) {
    %s = arith.constant 16 : i64
    %va = "bosc_ame.mlce32.m"(%a, %s) : (memref<4x4xf32>, i64) -> vector<4x4xf32>
    %vb = "bosc_ame.mlce32.m"(%b, %s) : (memref<4x4xf32>, i64) -> vector<4x4xf32>
    %p = "bosc_ame.mfmul.f.mm"(%va, %vb) : (vector<4x4xf32>, vector<4x4xf32>) -> vector<4x4xf32>
    "bosc_ame.msce32.m"(%p, %out, %s) : (vector<4x4xf32>, memref<4x4xf32, strided<[4, 1], offset: ?>>, i64) -> ()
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
          %n0 = arith.constant 0 : index
          %idx0 = arith.addi %base, %n0 : index
          %c0 = arith.constant 0 : index
          %a0 = memref.load %a[%h,%idx0] : memref<4x256xbf16>
          %fa0 = arith.extf %a0 : bf16 to f32
          memref.store %fa0, %aa[%c0,%c0] : memref<4x4xf32>
          %b0 = memref.load %b[%h,%idx0] : memref<4x256xbf16>
          %fb0 = arith.extf %b0 : bf16 to f32
          memref.store %fb0, %bb[%c0,%c0] : memref<4x4xf32>
          %n1 = arith.constant 1 : index
          %idx1 = arith.addi %base, %n1 : index
          %c1 = arith.constant 1 : index
          %a1 = memref.load %a[%h,%idx1] : memref<4x256xbf16>
          %fa1 = arith.extf %a1 : bf16 to f32
          memref.store %fa1, %aa[%c0,%c1] : memref<4x4xf32>
          %b1 = memref.load %b[%h,%idx1] : memref<4x256xbf16>
          %fb1 = arith.extf %b1 : bf16 to f32
          memref.store %fb1, %bb[%c0,%c1] : memref<4x4xf32>
          %n2 = arith.constant 2 : index
          %idx2 = arith.addi %base, %n2 : index
          %c2 = arith.constant 2 : index
          %a2 = memref.load %a[%h,%idx2] : memref<4x256xbf16>
          %fa2 = arith.extf %a2 : bf16 to f32
          memref.store %fa2, %aa[%c0,%c2] : memref<4x4xf32>
          %b2 = memref.load %b[%h,%idx2] : memref<4x256xbf16>
          %fb2 = arith.extf %b2 : bf16 to f32
          memref.store %fb2, %bb[%c0,%c2] : memref<4x4xf32>
          %n3 = arith.constant 3 : index
          %idx3 = arith.addi %base, %n3 : index
          %c3 = arith.constant 3 : index
          %a3 = memref.load %a[%h,%idx3] : memref<4x256xbf16>
          %fa3 = arith.extf %a3 : bf16 to f32
          memref.store %fa3, %aa[%c0,%c3] : memref<4x4xf32>
          %b3 = memref.load %b[%h,%idx3] : memref<4x256xbf16>
          %fb3 = arith.extf %b3 : bf16 to f32
          memref.store %fb3, %bb[%c0,%c3] : memref<4x4xf32>
          %n4 = arith.constant 4 : index
          %idx4 = arith.addi %base, %n4 : index
          %a4 = memref.load %a[%h,%idx4] : memref<4x256xbf16>
          %fa4 = arith.extf %a4 : bf16 to f32
          memref.store %fa4, %aa[%c1,%c0] : memref<4x4xf32>
          %b4 = memref.load %b[%h,%idx4] : memref<4x256xbf16>
          %fb4 = arith.extf %b4 : bf16 to f32
          memref.store %fb4, %bb[%c1,%c0] : memref<4x4xf32>
          %n5 = arith.constant 5 : index
          %idx5 = arith.addi %base, %n5 : index
          %a5 = memref.load %a[%h,%idx5] : memref<4x256xbf16>
          %fa5 = arith.extf %a5 : bf16 to f32
          memref.store %fa5, %aa[%c1,%c1] : memref<4x4xf32>
          %b5 = memref.load %b[%h,%idx5] : memref<4x256xbf16>
          %fb5 = arith.extf %b5 : bf16 to f32
          memref.store %fb5, %bb[%c1,%c1] : memref<4x4xf32>
          %n6 = arith.constant 6 : index
          %idx6 = arith.addi %base, %n6 : index
          %a6 = memref.load %a[%h,%idx6] : memref<4x256xbf16>
          %fa6 = arith.extf %a6 : bf16 to f32
          memref.store %fa6, %aa[%c1,%c2] : memref<4x4xf32>
          %b6 = memref.load %b[%h,%idx6] : memref<4x256xbf16>
          %fb6 = arith.extf %b6 : bf16 to f32
          memref.store %fb6, %bb[%c1,%c2] : memref<4x4xf32>
          %n7 = arith.constant 7 : index
          %idx7 = arith.addi %base, %n7 : index
          %a7 = memref.load %a[%h,%idx7] : memref<4x256xbf16>
          %fa7 = arith.extf %a7 : bf16 to f32
          memref.store %fa7, %aa[%c1,%c3] : memref<4x4xf32>
          %b7 = memref.load %b[%h,%idx7] : memref<4x256xbf16>
          %fb7 = arith.extf %b7 : bf16 to f32
          memref.store %fb7, %bb[%c1,%c3] : memref<4x4xf32>
          %n8 = arith.constant 8 : index
          %idx8 = arith.addi %base, %n8 : index
          %a8 = memref.load %a[%h,%idx8] : memref<4x256xbf16>
          %fa8 = arith.extf %a8 : bf16 to f32
          memref.store %fa8, %aa[%c2,%c0] : memref<4x4xf32>
          %b8 = memref.load %b[%h,%idx8] : memref<4x256xbf16>
          %fb8 = arith.extf %b8 : bf16 to f32
          memref.store %fb8, %bb[%c2,%c0] : memref<4x4xf32>
          %n9 = arith.constant 9 : index
          %idx9 = arith.addi %base, %n9 : index
          %a9 = memref.load %a[%h,%idx9] : memref<4x256xbf16>
          %fa9 = arith.extf %a9 : bf16 to f32
          memref.store %fa9, %aa[%c2,%c1] : memref<4x4xf32>
          %b9 = memref.load %b[%h,%idx9] : memref<4x256xbf16>
          %fb9 = arith.extf %b9 : bf16 to f32
          memref.store %fb9, %bb[%c2,%c1] : memref<4x4xf32>
          %n10 = arith.constant 10 : index
          %idx10 = arith.addi %base, %n10 : index
          %a10 = memref.load %a[%h,%idx10] : memref<4x256xbf16>
          %fa10 = arith.extf %a10 : bf16 to f32
          memref.store %fa10, %aa[%c2,%c2] : memref<4x4xf32>
          %b10 = memref.load %b[%h,%idx10] : memref<4x256xbf16>
          %fb10 = arith.extf %b10 : bf16 to f32
          memref.store %fb10, %bb[%c2,%c2] : memref<4x4xf32>
          %n11 = arith.constant 11 : index
          %idx11 = arith.addi %base, %n11 : index
          %a11 = memref.load %a[%h,%idx11] : memref<4x256xbf16>
          %fa11 = arith.extf %a11 : bf16 to f32
          memref.store %fa11, %aa[%c2,%c3] : memref<4x4xf32>
          %b11 = memref.load %b[%h,%idx11] : memref<4x256xbf16>
          %fb11 = arith.extf %b11 : bf16 to f32
          memref.store %fb11, %bb[%c2,%c3] : memref<4x4xf32>
          %n12 = arith.constant 12 : index
          %idx12 = arith.addi %base, %n12 : index
          %a12 = memref.load %a[%h,%idx12] : memref<4x256xbf16>
          %fa12 = arith.extf %a12 : bf16 to f32
          memref.store %fa12, %aa[%c3,%c0] : memref<4x4xf32>
          %b12 = memref.load %b[%h,%idx12] : memref<4x256xbf16>
          %fb12 = arith.extf %b12 : bf16 to f32
          memref.store %fb12, %bb[%c3,%c0] : memref<4x4xf32>
          %n13 = arith.constant 13 : index
          %idx13 = arith.addi %base, %n13 : index
          %a13 = memref.load %a[%h,%idx13] : memref<4x256xbf16>
          %fa13 = arith.extf %a13 : bf16 to f32
          memref.store %fa13, %aa[%c3,%c1] : memref<4x4xf32>
          %b13 = memref.load %b[%h,%idx13] : memref<4x256xbf16>
          %fb13 = arith.extf %b13 : bf16 to f32
          memref.store %fb13, %bb[%c3,%c1] : memref<4x4xf32>
          %n14 = arith.constant 14 : index
          %idx14 = arith.addi %base, %n14 : index
          %a14 = memref.load %a[%h,%idx14] : memref<4x256xbf16>
          %fa14 = arith.extf %a14 : bf16 to f32
          memref.store %fa14, %aa[%c3,%c2] : memref<4x4xf32>
          %b14 = memref.load %b[%h,%idx14] : memref<4x256xbf16>
          %fb14 = arith.extf %b14 : bf16 to f32
          memref.store %fb14, %bb[%c3,%c2] : memref<4x4xf32>
          %n15 = arith.constant 15 : index
          %idx15 = arith.addi %base, %n15 : index
          %a15 = memref.load %a[%h,%idx15] : memref<4x256xbf16>
          %fa15 = arith.extf %a15 : bf16 to f32
          memref.store %fa15, %aa[%c3,%c3] : memref<4x4xf32>
          %b15 = memref.load %b[%h,%idx15] : memref<4x256xbf16>
          %fb15 = arith.extf %b15 : bf16 to f32
          memref.store %fb15, %bb[%c3,%c3] : memref<4x4xf32>
          %row = arith.muli %h, %width : index
          %offset = arith.addi %row, %base : index
          %target = memref.reinterpret_cast %out to offset: [%offset], sizes: [4, 4], strides: [4, 1] : memref<4x256xf32> to memref<4x4xf32, strided<[4, 1], offset: ?>>
          func.call @single(%aa, %bb, %target) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32, strided<[4, 1], offset: ?>>) -> ()
        }
      }
      return
    }
}
