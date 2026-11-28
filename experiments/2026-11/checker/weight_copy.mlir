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
          %target = memref.cast %pp : memref<4x4xf32> to memref<4x4xf32, strided<[4, 1], offset: ?>>
          func.call @single(%aa, %bb, %target) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32, strided<[4, 1], offset: ?>>) -> ()
          scf.for %r = %zero to %four step %one {
            scf.for %c = %zero to %four step %one {
              %v8 = arith.muli %r, %four : index
              %v9 = arith.addi %v8, %c : index
              %v10 = arith.addi %base, %v9 : index
              %v11 = memref.load %pp[%r,%c] : memref<4x4xf32>
              memref.store %v11, %out[%h,%v10] : memref<4x256xf32>
            }
          }
        }
      }
      return
    }
}
