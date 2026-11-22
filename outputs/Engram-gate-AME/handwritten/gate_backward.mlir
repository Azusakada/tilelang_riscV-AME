module {
  // 16 independent FP32 products. Byte stride = 4 columns * 4 bytes.
  func.func private @mul_tile_gate_backward(%a: memref<4x4xf32>, %b: memref<4x4xf32>, %out: memref<4x4xf32>) {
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

    func.func @gate_backward(%dy: memref<?x4x1024xbf16>, %x: memref<?x4x1024xbf16>, %k: memref<?x4x1024xbf16>, %v: memref<?x1024xbf16>, %w: memref<4x1024xf32>, %dot: memref<?x4xf32>, %gate: memref<?x4xf32>, %rx: memref<?x4xf32>, %rk: memref<?x4xf32>, %dx: memref<?x4x1024xbf16>, %dk: memref<?x4x1024xbf16>, %dv: memref<?x1024xbf16>, %dw: memref<2x4x1024xf32>) attributes {llvm.emit_c_interface} {
      %zero = arith.constant 0 : index
      %one = arith.constant 1 : index
      %two = arith.constant 2 : index
      %four = arith.constant 4 : index
      %sixteen = arith.constant 16 : index
      %width = arith.constant 1024 : index
      %z = arith.constant 0.0 : f32
      %unit = arith.constant 1.0 : f32
      %half = arith.constant 0.5 : f32
      %eps = arith.constant 1.0e-6 : f32
      %scalar = arith.constant 0.05 : f32
      %widthf = arith.constant 1024.0 : f32
      %go = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %vv = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %gv = "memref.alloca"() <{alignment = 64 : i64, operandSegmentSizes = array<i32: 0, 0>}> : () -> memref<4x4xf32>
      %sg = memref.alloca() : memref<f32>
      %dvbuf = memref.alloca() : memref<1024xf32>
      %v1 = memref.dim %x, %zero : memref<?x4x1024xbf16>
      scf.for %b = %zero to %two step %one {
        scf.for %h = %zero to %four step %one {
          scf.for %j = %zero to %width step %one {
            memref.store %z, %dw[%b,%h,%j] : memref<2x4x1024xf32>
          }
        }
      }
      %v2 = arith.ceildivui %v1, %two : index
      scf.for %t = %zero to %v1 step %one {
        %v3 = arith.divui %t, %v2 : index
        scf.for %j = %zero to %width step %one {
          memref.store %z, %dvbuf[%j] : memref<1024xf32>
        }
        scf.for %h = %zero to %four step %one {
          memref.store %z, %sg[] : memref<f32>
          scf.for %base = %zero to %width step %sixteen {
            scf.for %r = %zero to %four step %one {
              scf.for %c = %zero to %four step %one {
                %v4 = arith.muli %r, %four : index
                %v5 = arith.addi %v4, %c : index
                %v6 = arith.addi %base, %v5 : index
                %v7 = memref.load %dy[%t,%h,%v6] : memref<?x4x1024xbf16>
                %v8 = arith.extf %v7 : bf16 to f32
                memref.store %v8, %go[%r,%c] : memref<4x4xf32>
                %v9 = memref.load %v[%t,%v6] : memref<?x1024xbf16>
                %v10 = arith.extf %v9 : bf16 to f32
                memref.store %v10, %vv[%r,%c] : memref<4x4xf32>
              }
            }
            func.call @mul_tile_gate_backward(%go, %vv, %gv) : (memref<4x4xf32>, memref<4x4xf32>, memref<4x4xf32>) -> ()
            scf.for %r = %zero to %four step %one {
              scf.for %c = %zero to %four step %one {
                %v11 = arith.muli %r, %four : index
                %v12 = arith.addi %v11, %c : index
                %v13 = arith.addi %base, %v12 : index
                %v14 = memref.load %sg[] : memref<f32>
                %v15 = memref.load %gv[%r,%c] : memref<4x4xf32>
                %v16 = arith.addf %v14, %v15 : f32
                memref.store %v16, %sg[] : memref<f32>
              }
            }
          }
          %v17 = memref.load %dot[%t,%h] : memref<?x4xf32>
          %v18 = memref.load %gate[%t,%h] : memref<?x4xf32>
          %v19 = memref.load %rx[%t,%h] : memref<?x4xf32>
          %v20 = memref.load %rk[%t,%h] : memref<?x4xf32>
          %v21 = math.absf %v17 : f32
          %v22 = arith.mulf %scalar, %v19 : f32
          %v23 = arith.mulf %v22, %v20 : f32
          %v24 = arith.mulf %v21, %scalar : f32
          %v25 = arith.mulf %v24, %v19 : f32
          %v26 = arith.mulf %v25, %v20 : f32
          %v27 = arith.cmpf olt, %v26, %eps : f32
          %v28 = scf.if %v27 -> (f32) {
            scf.yield %z : f32
          } else {
            %v29 = memref.load %sg[] : memref<f32>
            %v30 = arith.subf %unit, %v18 : f32
            %v31 = arith.divf %v23, %v21 : f32
            %v32 = math.sqrt %v31 : f32
            %v33 = arith.mulf %v29, %v18 : f32
            %v34 = arith.mulf %v33, %v30 : f32
            %v35 = arith.mulf %v34, %half : f32
            %v36 = arith.mulf %v35, %v32 : f32
            scf.yield %v36 : f32
          }
          %v37 = arith.mulf %v17, %v19 : f32
          %v38 = arith.mulf %v37, %v19 : f32
          %v39 = arith.divf %v38, %widthf : f32
          %v40 = arith.mulf %v17, %v20 : f32
          %v41 = arith.mulf %v40, %v20 : f32
          %v42 = arith.divf %v41, %widthf : f32
          scf.for %j = %zero to %width step %one {
            %v43 = memref.load %x[%t,%h,%j] : memref<?x4x1024xbf16>
            %v44 = arith.extf %v43 : bf16 to f32
            %v45 = memref.load %k[%t,%h,%j] : memref<?x4x1024xbf16>
            %v46 = arith.extf %v45 : bf16 to f32
            %v47 = memref.load %w[%h,%j] : memref<4x1024xf32>
            %v48 = memref.load %dy[%t,%h,%j] : memref<?x4x1024xbf16>
            %v49 = arith.extf %v48 : bf16 to f32
            %v50 = arith.mulf %v46, %v47 : f32
            %v51 = arith.mulf %v44, %v39 : f32
            %v52 = arith.subf %v50, %v51 : f32
            %v53 = arith.mulf %v28, %v52 : f32
            %v54 = arith.addf %v49, %v53 : f32
            %v55 = arith.truncf %v54 : f32 to bf16
            memref.store %v55, %dx[%t,%h,%j] : memref<?x4x1024xbf16>
            %v56 = arith.mulf %v44, %v47 : f32
            %v57 = arith.mulf %v46, %v42 : f32
            %v58 = arith.subf %v56, %v57 : f32
            %v59 = arith.mulf %v28, %v58 : f32
            %v60 = arith.truncf %v59 : f32 to bf16
            memref.store %v60, %dk[%t,%h,%j] : memref<?x4x1024xbf16>
            %v61 = memref.load %dw[%v3,%h,%j] : memref<2x4x1024xf32>
            %v62 = arith.mulf %v28, %v44 : f32
            %v63 = arith.mulf %v62, %v46 : f32
            %v64 = arith.addf %v61, %v63 : f32
            memref.store %v64, %dw[%v3,%h,%j] : memref<2x4x1024xf32>
            %v65 = memref.load %dvbuf[%j] : memref<1024xf32>
            %v66 = arith.mulf %v49, %v18 : f32
            %v67 = arith.addf %v65, %v66 : f32
            memref.store %v67, %dvbuf[%j] : memref<1024xf32>
          }
        }
        scf.for %j = %zero to %width step %one {
          %v68 = memref.load %dvbuf[%j] : memref<1024xf32>
          %v69 = arith.truncf %v68 : f32 to bf16
          memref.store %v69, %dv[%t,%j] : memref<?x1024xbf16>
        }
      }
      return
    }
}
