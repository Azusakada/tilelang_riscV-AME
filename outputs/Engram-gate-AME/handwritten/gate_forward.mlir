module {
  // 16 independent FP32 products. Byte stride = 4 columns * 4 bytes.
  func.func private @mul_tile_gate_forward(%a: memref<4x4xf32>, %b: memref<4x4xf32>, %out: memref<4x4xf32>) {
    %stride = arith.constant 16 : i64
    %type = bosc_ame.msettypei 32 : i64
    %m = bosc_ame.msettilemi 4 : i64
    %n = bosc_ame.msettileni 4 : i64
    %k = bosc_ame.msettileki 4 : i64
    %a_tile = bosc_ame.mlce32.m %a, %stride : memref<4x4xf32> -> vector<4x4xf32>
    %b_tile = bosc_ame.mlce32.m %b, %stride : memref<4x4xf32> -> vector<4x4xf32>
    %product = bosc_ame.mfmul.f.mm %a_tile, %b_tile : vector<4x4xf32>, vector<4x4xf32> -> vector<4x4xf32>
    bosc_ame.msce32.m %product, %out, %stride : vector<4x4xf32>, memref<4x4xf32>
    return
  }

    func.func @gate_forward(%x: memref<?x4x512xbf16>, %k: memref<?x4x512xbf16>, %v: memref<?x512xbf16>, %w: memref<4x512xf32>, %out: memref<?x4x512xbf16>, %dot: memref<?x4xf32>, %gate: memref<?x4xf32>, %rx: memref<?x4xf32>, %rk: memref<?x4xf32>) attributes {llvm.emit_c_interface} {
      %zero = arith.constant 0 : index
      %one = arith.constant 1 : index
      %two = arith.constant 2 : index
      %four = arith.constant 4 : index
      %sixteen = arith.constant 16 : index
      %width = arith.constant 512 : index
      %z = arith.constant 0.0 : f32
      %unit = arith.constant 1.0 : f32
      %half = arith.constant 0.5 : f32
      %eps = arith.constant 1.0e-6 : f32
      %scalar = arith.constant 0.75 : f32
      %widthf = arith.constant 512.0 : f32
      %xx = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %kk = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %ww = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %xw = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %dotTile = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %xsq = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %ksq = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %sd = memref.alloca() : memref<f32>
      %sx = memref.alloca() : memref<f32>
      %sk = memref.alloca() : memref<f32>
      %v1 = memref.dim %x, %zero : memref<?x4x512xbf16>
      scf.for %t = %zero to %v1 step %one {
        scf.for %h = %zero to %four step %one {
          memref.store %z, %sd[] : memref<f32>
          memref.store %z, %sx[] : memref<f32>
          memref.store %z, %sk[] : memref<f32>
          scf.for %base = %zero to %width step %sixteen {
            scf.for %r = %zero to %four step %one {
              scf.for %c = %zero to %four step %one {
                %v2 = arith.muli %r, %four : index
                %v3 = arith.addi %v2, %c : index
                %v4 = arith.addi %base, %v3 : index
                %v5 = memref.load %x[%t,%h,%v4] : memref<?x4x512xbf16>
                %v6 = arith.extf %v5 : bf16 to f32
                memref.store %v6, %xx[%r,%c] : memref<4x4xf32>
                %v7 = memref.load %k[%t,%h,%v4] : memref<?x4x512xbf16>
                %v8 = arith.extf %v7 : bf16 to f32
                memref.store %v8, %kk[%r,%c] : memref<4x4xf32>
                %v9 = memref.load %w[%h,%v4] : memref<4x512xf32>
                memref.store %v9, %ww[%r,%c] : memref<4x4xf32>
              }
            }
            func.call @mul_tile_gate_forward(%xx, %ww, %xw) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32>) -> ()
            func.call @mul_tile_gate_forward(%xw, %kk, %dotTile) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32>) -> ()
            func.call @mul_tile_gate_forward(%xx, %xx, %xsq) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32>) -> ()
            func.call @mul_tile_gate_forward(%kk, %kk, %ksq) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32>) -> ()
            scf.for %r = %zero to %four step %one {
              scf.for %c = %zero to %four step %one {
                %v10 = arith.muli %r, %four : index
                %v11 = arith.addi %v10, %c : index
                %v12 = arith.addi %base, %v11 : index
                %v13 = memref.load %sd[] : memref<f32>
                %v14 = memref.load %dotTile[%r,%c] : memref<4x4xf32>
                %v15 = arith.addf %v13, %v14 : f32
                memref.store %v15, %sd[] : memref<f32>
                %v16 = memref.load %sx[] : memref<f32>
                %v17 = memref.load %xsq[%r,%c] : memref<4x4xf32>
                %v18 = arith.addf %v16, %v17 : f32
                memref.store %v18, %sx[] : memref<f32>
                %v19 = memref.load %sk[] : memref<f32>
                %v20 = memref.load %ksq[%r,%c] : memref<4x4xf32>
                %v21 = arith.addf %v19, %v20 : f32
                memref.store %v21, %sk[] : memref<f32>
              }
            }
          }
          %v22 = memref.load %sd[] : memref<f32>
          %v23 = memref.load %sx[] : memref<f32>
          %v24 = arith.divf %v23, %widthf : f32
          %v25 = arith.addf %v24, %eps : f32
          %v26 = math.rsqrt %v25 : f32
          %v27 = memref.load %sk[] : memref<f32>
          %v28 = arith.divf %v27, %widthf : f32
          %v29 = arith.addf %v28, %eps : f32
          %v30 = math.rsqrt %v29 : f32
          %v31 = arith.mulf %v22, %v26 : f32
          %v32 = arith.mulf %v31, %v30 : f32
          %v33 = arith.mulf %v32, %scalar : f32
          %v34 = math.absf %v33 : f32
          %v35 = arith.maximumf %v34, %eps : f32
          %v36 = math.sqrt %v35 : f32
          %v37 = math.copysign %v36, %v33 : f32
          %v38 = arith.negf %v37 : f32
          %v39 = math.exp %v38 : f32
          %v40 = arith.addf %unit, %v39 : f32
          %v41 = arith.divf %unit, %v40 : f32
          memref.store %v22, %dot[%t,%h] : memref<?x4xf32>
          memref.store %v26, %rx[%t,%h] : memref<?x4xf32>
          memref.store %v30, %rk[%t,%h] : memref<?x4xf32>
          memref.store %v41, %gate[%t,%h] : memref<?x4xf32>
          scf.for %j = %zero to %width step %one {
            %v42 = memref.load %x[%t,%h,%j] : memref<?x4x512xbf16>
            %v43 = arith.extf %v42 : bf16 to f32
            %v44 = memref.load %v[%t,%j] : memref<?x512xbf16>
            %v45 = arith.extf %v44 : bf16 to f32
            %v46 = arith.mulf %v41, %v45 : f32
            %v47 = arith.addf %v43, %v46 : f32
            %v48 = arith.truncf %v47 : f32 to bf16
            memref.store %v48, %out[%t,%h,%j] : memref<?x4x512xbf16>
          }
        }
      }
      return
    }
}
