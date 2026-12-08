!acc = !llvm.target<"riscv.ztt.acc", i32, 4, 4>
!tile = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
module {
  // U=32 holds 32 BF16 or 16 FP32 values per physical M register.
  // A UInt128 load covers four physical registers. Its three upper registers
  // keep their arithmetic descriptors. Changing a descriptor clears its data.
  // For each 512-element row, handle block 0 separately and blocks 1..15
  // in five three-block windows. Store windows in descending order: an earlier
  // store repairs the unused first 64 bytes of the next one. Store block 0 last.
  // The even token prefix shares each weight window across two input rows.
  // An odd final token uses the one-row path below.
  func.func private @edge_x(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane22_6 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r22_7 = "ame.mls.rm"(%lane22_6, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @load_first_shared(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %lane17_5 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r17_6 = "ame.mls.rm"(%lane17_5, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @first_weight(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane23_6 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r23_7 = "ame.mls.rm"(%lane23_6, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @next_weights(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r24_7 = "ame.mls.rm"(%group24, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @products0() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane22_9 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane22_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane17_11 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmul.ew"(%group20, %r23_10, %lane17_11) : (!tile, !tile, !tile) -> !tile
    %lane22_13 = "ame.subreg"(%r20_12) {offset = 2 : i64} : (!tile) -> !tile
    %r28_14 = "ame.mmul.ew"(%group28, %lane22_13, %lane22_13) : (!tile, !tile, !tile) -> !tile
    %lane30_15 = "ame.subreg"(%r28_14) {offset = 2 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmul.ew"(%lane30_15, %lane17_11, %lane17_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @window_x0(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %r0_1 = "ame.mls.rm"(%group0, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @load_three_shared(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %r16_5 = "ame.mls.rm"(%group16, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @products1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane1_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane17_11 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane17_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane17_11, %lane17_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  // Carry the first 16 FP32 weights of the next pair across the wide load.
  func.func private @carry_weight() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane23_7 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane27_8 = "ame.subreg"(%group24) {offset = 3 : i64} : (!tile) -> !tile
    %r23_9 = "ame.mmov.m.m"(%lane23_7, %lane27_8) : (!tile, !tile) -> !tile
    return
  }
  func.func private @products2() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane2_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane18_11 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane18_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane18_11, %lane18_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products3() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane3_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane19_11 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane19_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane19_11, %lane19_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @window_x4(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %r4_2 = "ame.mls.rm"(%group4, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @products4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane5_9 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane5_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane17_11 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane17_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane5_9, %lane5_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane17_11, %lane17_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products5() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane6_9 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane6_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane18_11 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane18_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane6_9, %lane6_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane18_11, %lane18_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products6() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_9 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane7_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane19_11 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane19_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane7_9, %lane7_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane19_11, %lane19_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @window_x8(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %r8_3 = "ame.mls.rm"(%group8, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @products7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane9_9 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane9_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane17_11 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane17_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane9_9, %lane9_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane17_11, %lane17_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products8() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane10_9 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane10_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane18_11 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane18_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane10_9, %lane10_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane18_11, %lane18_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products9() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane11_9 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane11_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane19_11 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane19_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane11_9, %lane11_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane19_11, %lane19_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @window_x12(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %r12_4 = "ame.mls.rm"(%group12, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @products10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane13_9 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane13_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane17_11 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane17_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane13_9, %lane13_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane17_11, %lane17_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products11() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane14_9 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane14_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane18_11 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane18_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane14_9, %lane14_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane18_11, %lane18_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products12() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane15_9 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane15_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane19_11 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane19_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane15_9, %lane15_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_14, %lane19_11, %lane19_11) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @window_x16(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %r16_5 = "ame.mls.rm"(%group16, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @edge_kv(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane22_6 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r22_7 = "ame.mls.rm"(%lane22_6, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @products13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane17_9 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane17_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane22_11 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane22_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane17_9, %lane17_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %lane22_15 = "ame.subreg"(%r20_12) {offset = 2 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmulacc.ew"(%lane30_14, %lane22_15, %lane22_15) : (!tile, !tile, !tile) -> !tile
    return
  }
  // The final three physical registers are read individually at the row boundary.
  func.func private @last_weights(%a: i64, %b: i64, %c: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r24_7 = "ame.mls.1r"(%group24, %a) : (!tile, i64) -> !tile
    %lane25_8 = "ame.subreg"(%r24_7) {offset = 1 : i64} : (!tile) -> !tile
    %r25_9 = "ame.mls.rm"(%lane25_8, %b) : (!tile, i64) -> !tile
    %lane26_10 = "ame.subreg"(%r24_7) {offset = 2 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mls.rm"(%lane26_10, %c) : (!tile, i64) -> !tile
    return
  }
  func.func private @products14() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane23_8 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane18_9 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmul.ew"(%lane23_8, %lane18_9, %lane23_8) : (!tile, !tile, !tile) -> !tile
    %lane22_11 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r23_10, %lane22_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane18_9, %lane18_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %lane22_15 = "ame.subreg"(%r20_12) {offset = 2 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmulacc.ew"(%lane30_14, %lane22_15, %lane22_15) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @products15() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane25_8 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %lane19_9 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r25_10 = "ame.mmul.ew"(%lane25_8, %lane19_9, %lane25_8) : (!tile, !tile, !tile) -> !tile
    %lane22_11 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r20_12 = "ame.mmulacc.ew"(%group20, %r25_10, %lane22_11) : (!tile, !tile, !tile) -> !tile
    %r28_13 = "ame.mmulacc.ew"(%group28, %lane19_9, %lane19_9) : (!tile, !tile, !tile) -> !tile
    %lane30_14 = "ame.subreg"(%r28_13) {offset = 2 : i64} : (!tile) -> !tile
    %lane22_15 = "ame.subreg"(%r20_12) {offset = 2 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmulacc.ew"(%lane30_14, %lane22_15, %lane22_15) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @finish_dot(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane21_6 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r20_7 = "ame.madd.ew"(%group20, %group20, %lane21_6) : (!tile, !tile, !tile) -> !tile
    %r20_8 = "ame.mreduceadd.row"(%r20_7, %r20_7) : (!tile, !tile) -> !tile
    %r20_9 = "ame.mreduceadd.col"(%r20_8, %r20_8) : (!tile, !tile) -> !tile
    %r20_10 = "ame.mmove32.x.m"(%r20_9, %zero) : (!tile, i64) -> i64
    return %r20_10 : i64
  }
  func.func private @finish_xsq(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane29_8 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r28_9 = "ame.madd.ew"(%group28, %group28, %lane29_8) : (!tile, !tile, !tile) -> !tile
    %r28_10 = "ame.mreduceadd.row"(%r28_9, %r28_9) : (!tile, !tile) -> !tile
    %r28_11 = "ame.mreduceadd.col"(%r28_10, %r28_10) : (!tile, !tile) -> !tile
    %r28_12 = "ame.mmove32.x.m"(%r28_11, %zero) : (!tile, i64) -> i64
    return %r28_12 : i64
  }
  func.func private @finish_ksq(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane30_8 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane31_9 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r30_10 = "ame.madd.ew"(%lane30_8, %lane30_8, %lane31_9) : (!tile, !tile, !tile) -> !tile
    %r30_11 = "ame.mreduceadd.row"(%r30_10, %r30_10) : (!tile, !tile) -> !tile
    %r30_12 = "ame.mreduceadd.col"(%r30_11, %r30_11) : (!tile, !tile) -> !tile
    %r30_13 = "ame.mmove32.x.m"(%r30_12, %zero) : (!tile, i64) -> i64
    return %r30_13 : i64
  }
  // The scalar input is -signed_root * log2(e), so exp2 supplies exp(-signed_root).
  func.func private @exp_gate(%expBits: i64, %fp: i64, %zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane25_7 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r25_8 = "ame.mbcast.m.x"(%lane25_7, %expBits, %fp) : (!tile, i64, i64) -> !tile
    %r25_9 = "ame.mexp2.ew"(%r25_8, %r25_8) : (!tile, !tile) -> !tile
    %r25_10 = "ame.mmove32.x.m"(%r25_9, %zero) : (!tile, i64) -> i64
    return %r25_10 : i64
  }
  func.func private @broadcast_gate(%gbits: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %r20_6 = "ame.mbcast.m.x"(%group20, %gbits, %fp) : (!tile, i64, i64) -> !tile
    %lane21_7 = "ame.subreg"(%r20_6) {offset = 1 : i64} : (!tile) -> !tile
    %r21_8 = "ame.mbcast.m.x"(%lane21_7, %gbits, %fp) : (!tile, i64, i64) -> !tile
    return
  }
  func.func private @residual15() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane19_6 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane22_7 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r19_8 = "ame.mmulacc.ew"(%lane19_6, %lane22_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual14() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane18_6 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %lane22_7 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r18_8 = "ame.mmulacc.ew"(%lane18_6, %lane22_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane17_6 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %lane22_7 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r17_8 = "ame.mmulacc.ew"(%lane17_6, %lane22_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @write_window16(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group16, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @residual12() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane15_6 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %lane19_7 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r15_8 = "ame.mmulacc.ew"(%lane15_6, %lane19_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual11() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane14_6 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %lane18_7 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r14_8 = "ame.mmulacc.ew"(%lane14_6, %lane18_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane13_6 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %lane17_7 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r13_8 = "ame.mmulacc.ew"(%lane13_6, %lane17_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @write_window12(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group12, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @residual9() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane11_6 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %lane19_7 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r11_8 = "ame.mmulacc.ew"(%lane11_6, %lane19_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual8() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane10_6 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %lane18_7 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r10_8 = "ame.mmulacc.ew"(%lane10_6, %lane18_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane9_6 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %lane17_7 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r9_8 = "ame.mmulacc.ew"(%lane9_6, %lane17_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @write_window8(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group8, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @residual6() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane7_6 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %lane19_7 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r7_8 = "ame.mmulacc.ew"(%lane7_6, %lane19_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual5() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane6_6 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %lane18_7 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r6_8 = "ame.mmulacc.ew"(%lane6_6, %lane18_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane5_6 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %lane17_7 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r5_8 = "ame.mmulacc.ew"(%lane5_6, %lane17_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @write_window4(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group4, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @residual3() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane3_6 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane19_7 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r3_8 = "ame.mmulacc.ew"(%lane3_6, %lane19_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual2() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane2_6 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane18_7 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r2_8 = "ame.mmulacc.ew"(%lane2_6, %lane18_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @residual1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane1_6 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane17_7 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r1_8 = "ame.mmulacc.ew"(%lane1_6, %lane17_7, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @write_window0(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group0, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @write_edge(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane22_6 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %lane17_7 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r22_8 = "ame.mmulacc.ew"(%lane22_6, %lane17_7, %group20) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r22_8, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @configure(%wide: i64, %bf: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.msettyp"(%group0, %wide) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%r0_8) {offset = 1 : i64} : (!tile) -> !tile
    %r1_10 = "ame.msettyp"(%lane1_9, %bf) : (!tile, i64) -> !tile
    %lane2_11 = "ame.subreg"(%r0_8) {offset = 2 : i64} : (!tile) -> !tile
    %r2_12 = "ame.msettyp"(%lane2_11, %bf) : (!tile, i64) -> !tile
    %lane3_13 = "ame.subreg"(%r0_8) {offset = 3 : i64} : (!tile) -> !tile
    %r3_14 = "ame.msettyp"(%lane3_13, %bf) : (!tile, i64) -> !tile
    %r4_15 = "ame.msettyp"(%group4, %wide) : (!tile, i64) -> !tile
    %lane5_16 = "ame.subreg"(%r4_15) {offset = 1 : i64} : (!tile) -> !tile
    %r5_17 = "ame.msettyp"(%lane5_16, %bf) : (!tile, i64) -> !tile
    %lane6_18 = "ame.subreg"(%r4_15) {offset = 2 : i64} : (!tile) -> !tile
    %r6_19 = "ame.msettyp"(%lane6_18, %bf) : (!tile, i64) -> !tile
    %lane7_20 = "ame.subreg"(%r4_15) {offset = 3 : i64} : (!tile) -> !tile
    %r7_21 = "ame.msettyp"(%lane7_20, %bf) : (!tile, i64) -> !tile
    %r8_22 = "ame.msettyp"(%group8, %wide) : (!tile, i64) -> !tile
    %lane9_23 = "ame.subreg"(%r8_22) {offset = 1 : i64} : (!tile) -> !tile
    %r9_24 = "ame.msettyp"(%lane9_23, %bf) : (!tile, i64) -> !tile
    %lane10_25 = "ame.subreg"(%r8_22) {offset = 2 : i64} : (!tile) -> !tile
    %r10_26 = "ame.msettyp"(%lane10_25, %bf) : (!tile, i64) -> !tile
    %lane11_27 = "ame.subreg"(%r8_22) {offset = 3 : i64} : (!tile) -> !tile
    %r11_28 = "ame.msettyp"(%lane11_27, %bf) : (!tile, i64) -> !tile
    %r12_29 = "ame.msettyp"(%group12, %wide) : (!tile, i64) -> !tile
    %lane13_30 = "ame.subreg"(%r12_29) {offset = 1 : i64} : (!tile) -> !tile
    %r13_31 = "ame.msettyp"(%lane13_30, %bf) : (!tile, i64) -> !tile
    %lane14_32 = "ame.subreg"(%r12_29) {offset = 2 : i64} : (!tile) -> !tile
    %r14_33 = "ame.msettyp"(%lane14_32, %bf) : (!tile, i64) -> !tile
    %lane15_34 = "ame.subreg"(%r12_29) {offset = 3 : i64} : (!tile) -> !tile
    %r15_35 = "ame.msettyp"(%lane15_34, %bf) : (!tile, i64) -> !tile
    %r16_36 = "ame.msettyp"(%group16, %wide) : (!tile, i64) -> !tile
    %lane17_37 = "ame.subreg"(%r16_36) {offset = 1 : i64} : (!tile) -> !tile
    %r17_38 = "ame.msettyp"(%lane17_37, %bf) : (!tile, i64) -> !tile
    %lane18_39 = "ame.subreg"(%r16_36) {offset = 2 : i64} : (!tile) -> !tile
    %r18_40 = "ame.msettyp"(%lane18_39, %bf) : (!tile, i64) -> !tile
    %lane19_41 = "ame.subreg"(%r16_36) {offset = 3 : i64} : (!tile) -> !tile
    %r19_42 = "ame.msettyp"(%lane19_41, %bf) : (!tile, i64) -> !tile
    %r20_43 = "ame.msettyp"(%group20, %fp) : (!tile, i64) -> !tile
    %lane21_44 = "ame.subreg"(%r20_43) {offset = 1 : i64} : (!tile) -> !tile
    %r21_45 = "ame.msettyp"(%lane21_44, %fp) : (!tile, i64) -> !tile
    %lane22_46 = "ame.subreg"(%r20_43) {offset = 2 : i64} : (!tile) -> !tile
    %r22_47 = "ame.msettyp"(%lane22_46, %bf) : (!tile, i64) -> !tile
    %lane23_48 = "ame.subreg"(%r20_43) {offset = 3 : i64} : (!tile) -> !tile
    %r23_49 = "ame.msettyp"(%lane23_48, %fp) : (!tile, i64) -> !tile
    %r24_50 = "ame.msettyp"(%group24, %wide) : (!tile, i64) -> !tile
    %lane25_51 = "ame.subreg"(%r24_50) {offset = 1 : i64} : (!tile) -> !tile
    %r25_52 = "ame.msettyp"(%lane25_51, %fp) : (!tile, i64) -> !tile
    %lane26_53 = "ame.subreg"(%r24_50) {offset = 2 : i64} : (!tile) -> !tile
    %r26_54 = "ame.msettyp"(%lane26_53, %fp) : (!tile, i64) -> !tile
    %lane27_55 = "ame.subreg"(%r24_50) {offset = 3 : i64} : (!tile) -> !tile
    %r27_56 = "ame.msettyp"(%lane27_55, %fp) : (!tile, i64) -> !tile
    %r28_57 = "ame.msettyp"(%group28, %fp) : (!tile, i64) -> !tile
    %lane29_58 = "ame.subreg"(%r28_57) {offset = 1 : i64} : (!tile) -> !tile
    %r29_59 = "ame.msettyp"(%lane29_58, %fp) : (!tile, i64) -> !tile
    %lane30_60 = "ame.subreg"(%r28_57) {offset = 2 : i64} : (!tile) -> !tile
    %r30_61 = "ame.msettyp"(%lane30_60, %fp) : (!tile, i64) -> !tile
    %lane31_62 = "ame.subreg"(%r28_57) {offset = 3 : i64} : (!tile) -> !tile
    %r31_63 = "ame.msettyp"(%lane31_62, %fp) : (!tile, i64) -> !tile
    return
  }
  func.func private @wload7_raw(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %lane7_2 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r7_3 = "ame.mls.1r"(%lane7_2, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @wload8_wide(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %r8_3 = "ame.mls.rm"(%group8, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @pair_edge_in(%a: i64, %b: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane1_8 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_9 = "ame.mls.rm"(%lane1_8, %a) : (!tile, i64) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r29_11 = "ame.mls.rm"(%lane29_10, %b) : (!tile, i64) -> !tile
    return
  }
  func.func private @pair_products0_0_0() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane7_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_0_0() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane7_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @wload12_wide(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %r12_4 = "ame.mls.rm"(%group12, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @pair_windows_in(%a: i64, %b: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.mls.rm"(%group0, %a) : (!tile, i64) -> !tile
    %r28_9 = "ame.mls.rm"(%group28, %b) : (!tile, i64) -> !tile
    return
  }
  func.func private @pair_products0_0_1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmul.ew"(%group4, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmul.ew"(%group16, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmul.ew"(%lane18_15, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_1_1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_2_1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_0_1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmul.ew"(%group20, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmul.ew"(%lane22_14, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmul.ew"(%group24, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_1_1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_2_1() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_0_4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_1_4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_2_4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_0_4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_1_4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_2_4() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @wmove7_15() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %lane7_4 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %lane15_5 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r7_6 = "ame.mmov.m.m"(%lane7_4, %lane15_5) : (!tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_0_7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane7_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_1_7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_2_7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_0_7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane7_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_1_7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_2_7() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_0_10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_1_10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane7_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_2_10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_0_10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_1_10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane7_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_2_10() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane9_10 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane9_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @wload6_raw(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %lane6_2 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %r6_3 = "ame.mls.1r"(%lane6_2, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @pair_products0_0_13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_1_13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products0_2_13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane6_10 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane6_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r4_13 = "ame.mmulacc.ew"(%group4, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %r16_14 = "ame.mmulacc.ew"(%group16, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_14) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmulacc.ew"(%lane18_15, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_0_13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane11_10 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane1_9, %lane11_10) : (!tile, !tile, !tile) -> !tile
    %lane29_12 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane29_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane1_9, %lane1_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane29_12, %lane29_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_1_13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_9 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane13_10 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane2_9, %lane13_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane30_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane2_9, %lane2_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane30_12, %lane30_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_products1_2_13() attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_9 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane6_10 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_8, %lane3_9, %lane6_10) : (!tile, !tile, !tile) -> !tile
    %lane31_12 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r20_13 = "ame.mmulacc.ew"(%group20, %r26_11, %lane31_12) : (!tile, !tile, !tile) -> !tile
    %lane22_14 = "ame.subreg"(%r20_13) {offset = 2 : i64} : (!tile) -> !tile
    %r22_15 = "ame.mmulacc.ew"(%lane22_14, %lane3_9, %lane3_9) : (!tile, !tile, !tile) -> !tile
    %r24_16 = "ame.mmulacc.ew"(%group24, %lane31_12, %lane31_12) : (!tile, !tile, !tile) -> !tile
    return
  }
  func.func private @pair_finish_dot1(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane21_6 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r20_7 = "ame.madd.ew"(%group20, %group20, %lane21_6) : (!tile, !tile, !tile) -> !tile
    %r20_8 = "ame.mreduceadd.row"(%r20_7, %r20_7) : (!tile, !tile) -> !tile
    %r20_9 = "ame.mreduceadd.col"(%r20_8, %r20_8) : (!tile, !tile) -> !tile
    %r20_10 = "ame.mmove32.x.m"(%r20_9, %zero) : (!tile, i64) -> i64
    return %r20_10 : i64
  }
  func.func private @pair_finish_xsq1(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %lane22_6 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %lane23_7 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r22_8 = "ame.madd.ew"(%lane22_6, %lane22_6, %lane23_7) : (!tile, !tile, !tile) -> !tile
    %r22_9 = "ame.mreduceadd.row"(%r22_8, %r22_8) : (!tile, !tile) -> !tile
    %r22_10 = "ame.mreduceadd.col"(%r22_9, %r22_9) : (!tile, !tile) -> !tile
    %r22_11 = "ame.mmove32.x.m"(%r22_10, %zero) : (!tile, i64) -> i64
    return %r22_11 : i64
  }
  func.func private @pair_finish_ksq1(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane25_7 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r24_8 = "ame.madd.ew"(%group24, %group24, %lane25_7) : (!tile, !tile, !tile) -> !tile
    %r24_9 = "ame.mreduceadd.row"(%r24_8, %r24_8) : (!tile, !tile) -> !tile
    %r24_10 = "ame.mreduceadd.col"(%r24_9, %r24_9) : (!tile, !tile) -> !tile
    %r24_11 = "ame.mmove32.x.m"(%r24_10, %zero) : (!tile, i64) -> i64
    return %r24_11 : i64
  }
  func.func private @pair_finish_dot0(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %lane5_2 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r4_3 = "ame.madd.ew"(%group4, %group4, %lane5_2) : (!tile, !tile, !tile) -> !tile
    %r4_4 = "ame.mreduceadd.row"(%r4_3, %r4_3) : (!tile, !tile) -> !tile
    %r4_5 = "ame.mreduceadd.col"(%r4_4, %r4_4) : (!tile, !tile) -> !tile
    %r4_6 = "ame.mmove32.x.m"(%r4_5, %zero) : (!tile, i64) -> i64
    return %r4_6 : i64
  }
  func.func private @pair_finish_xsq0(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %lane17_5 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r16_6 = "ame.madd.ew"(%group16, %group16, %lane17_5) : (!tile, !tile, !tile) -> !tile
    %r16_7 = "ame.mreduceadd.row"(%r16_6, %r16_6) : (!tile, !tile) -> !tile
    %r16_8 = "ame.mreduceadd.col"(%r16_7, %r16_7) : (!tile, !tile) -> !tile
    %r16_9 = "ame.mmove32.x.m"(%r16_8, %zero) : (!tile, i64) -> i64
    return %r16_9 : i64
  }
  func.func private @pair_finish_ksq0(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %lane18_5 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %lane19_6 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r18_7 = "ame.madd.ew"(%lane18_5, %lane18_5, %lane19_6) : (!tile, !tile, !tile) -> !tile
    %r18_8 = "ame.mreduceadd.row"(%r18_7, %r18_7) : (!tile, !tile) -> !tile
    %r18_9 = "ame.mreduceadd.col"(%r18_8, %r18_8) : (!tile, !tile) -> !tile
    %r18_10 = "ame.mmove32.x.m"(%r18_9, %zero) : (!tile, i64) -> i64
    return %r18_10 : i64
  }
  func.func private @complete_sigmoid(%gate: i64, %zero: i64, %oneBits: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r24_7 = "ame.mls.st"(%group24, %gate, %zero) : (!tile, i64, i64) -> !tile
    %lane25_8 = "ame.subreg"(%r24_7) {offset = 1 : i64} : (!tile) -> !tile
    %r25_9 = "ame.mbcast.m.x"(%lane25_8, %oneBits, %fp) : (!tile, i64, i64) -> !tile
    %r24_10 = "ame.mexp2.ew"(%r24_7, %r24_7) : (!tile, !tile) -> !tile
    %lane25_11 = "ame.subreg"(%r24_10) {offset = 1 : i64} : (!tile) -> !tile
    %r24_12 = "ame.madd.ew"(%r24_10, %r24_10, %lane25_11) : (!tile, !tile, !tile) -> !tile
    %r24_13 = "ame.mrec.ew"(%r24_12, %r24_12) : (!tile, !tile) -> !tile
    "ame.mss.st"(%r24_13, %gate, %zero) : (!tile, i64, i64) -> ()
    return
  }
  func.func private @copy_gate0(%column: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r16_7 = "ame.mcolbcast.ew.x"(%group16, %column, %group24) : (!tile, i64, !tile) -> !tile
    %lane17_8 = "ame.subreg"(%r16_7) {offset = 1 : i64} : (!tile) -> !tile
    %r17_9 = "ame.mmov.m.m"(%lane17_8, %r16_7) : (!tile, !tile) -> !tile
    return
  }
  func.func private @copy_gate1(%column: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane18_7 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r18_8 = "ame.mcolbcast.ew.x"(%lane18_7, %column, %group24) : (!tile, i64, !tile) -> !tile
    %lane19_9 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %r19_10 = "ame.mmov.m.m"(%lane19_9, %r18_8) : (!tile, !tile) -> !tile
    return
  }
  func.func private @copy_gate2(%column: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r20_7 = "ame.mcolbcast.ew.x"(%group20, %column, %group24) : (!tile, i64, !tile) -> !tile
    %lane21_8 = "ame.subreg"(%r20_7) {offset = 1 : i64} : (!tile) -> !tile
    %r21_9 = "ame.mmov.m.m"(%lane21_8, %r20_7) : (!tile, !tile) -> !tile
    return
  }
  func.func private @copy_gate3(%column: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane22_7 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r22_8 = "ame.mcolbcast.ew.x"(%lane22_7, %column, %group24) : (!tile, i64, !tile) -> !tile
    %lane23_9 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r23_10 = "ame.mmov.m.m"(%lane23_9, %r22_8) : (!tile, !tile) -> !tile
    return
  }
  func.func private @four_v1(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @four_y0_1(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.mls.rm"(%group0, %src) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%r0_8) {offset = 1 : i64} : (!tile) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r1_11 = "ame.mmulacc.ew"(%lane1_9, %lane29_10, %group16) : (!tile, !tile, !tile) -> !tile
    %lane2_12 = "ame.subreg"(%r0_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane30_13 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r2_14 = "ame.mmulacc.ew"(%lane2_12, %lane30_13, %group16) : (!tile, !tile, !tile) -> !tile
    %lane3_15 = "ame.subreg"(%r0_8) {offset = 3 : i64} : (!tile) -> !tile
    %lane31_16 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r3_17 = "ame.mmulacc.ew"(%lane3_15, %lane31_16, %group16) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r0_8, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_y1_1(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.mls.rm"(%group0, %src) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%r0_8) {offset = 1 : i64} : (!tile) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %lane18_11 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r1_12 = "ame.mmulacc.ew"(%lane1_9, %lane29_10, %lane18_11) : (!tile, !tile, !tile) -> !tile
    %lane2_13 = "ame.subreg"(%r0_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane30_14 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r2_15 = "ame.mmulacc.ew"(%lane2_13, %lane30_14, %lane18_11) : (!tile, !tile, !tile) -> !tile
    %lane3_16 = "ame.subreg"(%r0_8) {offset = 3 : i64} : (!tile) -> !tile
    %lane31_17 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r3_18 = "ame.mmulacc.ew"(%lane3_16, %lane31_17, %lane18_11) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r0_8, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_y2_1(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.mls.rm"(%group0, %src) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%r0_8) {offset = 1 : i64} : (!tile) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r1_11 = "ame.mmulacc.ew"(%lane1_9, %lane29_10, %group20) : (!tile, !tile, !tile) -> !tile
    %lane2_12 = "ame.subreg"(%r0_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane30_13 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r2_14 = "ame.mmulacc.ew"(%lane2_12, %lane30_13, %group20) : (!tile, !tile, !tile) -> !tile
    %lane3_15 = "ame.subreg"(%r0_8) {offset = 3 : i64} : (!tile) -> !tile
    %lane31_16 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r3_17 = "ame.mmulacc.ew"(%lane3_15, %lane31_16, %group20) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r0_8, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_y3_1(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.mls.rm"(%group0, %src) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%r0_8) {offset = 1 : i64} : (!tile) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %lane22_11 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r1_12 = "ame.mmulacc.ew"(%lane1_9, %lane29_10, %lane22_11) : (!tile, !tile, !tile) -> !tile
    %lane2_13 = "ame.subreg"(%r0_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane30_14 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r2_15 = "ame.mmulacc.ew"(%lane2_13, %lane30_14, %lane22_11) : (!tile, !tile, !tile) -> !tile
    %lane3_16 = "ame.subreg"(%r0_8) {offset = 3 : i64} : (!tile) -> !tile
    %lane31_17 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r3_18 = "ame.mmulacc.ew"(%lane3_16, %lane31_17, %lane22_11) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r0_8, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_v0(%src: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane29_8 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r29_9 = "ame.mls.rm"(%lane29_8, %src) : (!tile, i64) -> !tile
    return
  }
  func.func private @four_y0_0(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane1_8 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_9 = "ame.mls.rm"(%lane1_8, %src) : (!tile, i64) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r1_11 = "ame.mmulacc.ew"(%r1_9, %lane29_10, %group16) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r1_11, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_y1_0(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane1_8 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_9 = "ame.mls.rm"(%lane1_8, %src) : (!tile, i64) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %lane18_11 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r1_12 = "ame.mmulacc.ew"(%r1_9, %lane29_10, %lane18_11) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r1_12, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_y2_0(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane1_8 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_9 = "ame.mls.rm"(%lane1_8, %src) : (!tile, i64) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %r1_11 = "ame.mmulacc.ew"(%r1_9, %lane29_10, %group20) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r1_11, %dst) : (!tile, i64) -> ()
    return
  }
  func.func private @four_y3_0(%src: i64, %dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane1_8 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_9 = "ame.mls.rm"(%lane1_8, %src) : (!tile, i64) -> !tile
    %lane29_10 = "ame.subreg"(%group28) {offset = 1 : i64} : (!tile) -> !tile
    %lane22_11 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r1_12 = "ame.mmulacc.ew"(%r1_9, %lane29_10, %lane22_11) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r1_12, %dst) : (!tile, i64) -> ()
    return
  }
  // Finish the three upper blocks, then broadcast row zero to recover the first block.
  func.func private @expose_first_inputs(%zero: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_0 = "ame.mrowbcast.ew.x"(%group0, %zero, %group0) : (!tile, i64, !tile) -> !tile
    %r28_1 = "ame.mrowbcast.ew.x"(%group28, %zero, %group28) : (!tile, i64, !tile) -> !tile
    return
  }
  func.func private @pair_config(%wide: i64, %bf: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r0_8 = "ame.msettyp"(%group0, %wide) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%r0_8) {offset = 1 : i64} : (!tile) -> !tile
    %r1_10 = "ame.msettyp"(%lane1_9, %bf) : (!tile, i64) -> !tile
    %lane2_11 = "ame.subreg"(%r0_8) {offset = 2 : i64} : (!tile) -> !tile
    %r2_12 = "ame.msettyp"(%lane2_11, %bf) : (!tile, i64) -> !tile
    %lane3_13 = "ame.subreg"(%r0_8) {offset = 3 : i64} : (!tile) -> !tile
    %r3_14 = "ame.msettyp"(%lane3_13, %bf) : (!tile, i64) -> !tile
    %r4_15 = "ame.msettyp"(%group4, %fp) : (!tile, i64) -> !tile
    %lane5_16 = "ame.subreg"(%r4_15) {offset = 1 : i64} : (!tile) -> !tile
    %r5_17 = "ame.msettyp"(%lane5_16, %fp) : (!tile, i64) -> !tile
    %lane6_18 = "ame.subreg"(%r4_15) {offset = 2 : i64} : (!tile) -> !tile
    %r6_19 = "ame.msettyp"(%lane6_18, %fp) : (!tile, i64) -> !tile
    %lane7_20 = "ame.subreg"(%r4_15) {offset = 3 : i64} : (!tile) -> !tile
    %r7_21 = "ame.msettyp"(%lane7_20, %fp) : (!tile, i64) -> !tile
    %r8_22 = "ame.msettyp"(%group8, %wide) : (!tile, i64) -> !tile
    %lane9_23 = "ame.subreg"(%r8_22) {offset = 1 : i64} : (!tile) -> !tile
    %r9_24 = "ame.msettyp"(%lane9_23, %fp) : (!tile, i64) -> !tile
    %lane10_25 = "ame.subreg"(%r8_22) {offset = 2 : i64} : (!tile) -> !tile
    %r10_26 = "ame.msettyp"(%lane10_25, %fp) : (!tile, i64) -> !tile
    %lane11_27 = "ame.subreg"(%r8_22) {offset = 3 : i64} : (!tile) -> !tile
    %r11_28 = "ame.msettyp"(%lane11_27, %fp) : (!tile, i64) -> !tile
    %r12_29 = "ame.msettyp"(%group12, %wide) : (!tile, i64) -> !tile
    %lane13_30 = "ame.subreg"(%r12_29) {offset = 1 : i64} : (!tile) -> !tile
    %r13_31 = "ame.msettyp"(%lane13_30, %fp) : (!tile, i64) -> !tile
    %lane14_32 = "ame.subreg"(%r12_29) {offset = 2 : i64} : (!tile) -> !tile
    %r14_33 = "ame.msettyp"(%lane14_32, %fp) : (!tile, i64) -> !tile
    %lane15_34 = "ame.subreg"(%r12_29) {offset = 3 : i64} : (!tile) -> !tile
    %r15_35 = "ame.msettyp"(%lane15_34, %fp) : (!tile, i64) -> !tile
    %r16_36 = "ame.msettyp"(%group16, %fp) : (!tile, i64) -> !tile
    %lane17_37 = "ame.subreg"(%r16_36) {offset = 1 : i64} : (!tile) -> !tile
    %r17_38 = "ame.msettyp"(%lane17_37, %fp) : (!tile, i64) -> !tile
    %lane18_39 = "ame.subreg"(%r16_36) {offset = 2 : i64} : (!tile) -> !tile
    %r18_40 = "ame.msettyp"(%lane18_39, %fp) : (!tile, i64) -> !tile
    %lane19_41 = "ame.subreg"(%r16_36) {offset = 3 : i64} : (!tile) -> !tile
    %r19_42 = "ame.msettyp"(%lane19_41, %fp) : (!tile, i64) -> !tile
    %r20_43 = "ame.msettyp"(%group20, %fp) : (!tile, i64) -> !tile
    %lane21_44 = "ame.subreg"(%r20_43) {offset = 1 : i64} : (!tile) -> !tile
    %r21_45 = "ame.msettyp"(%lane21_44, %fp) : (!tile, i64) -> !tile
    %lane22_46 = "ame.subreg"(%r20_43) {offset = 2 : i64} : (!tile) -> !tile
    %r22_47 = "ame.msettyp"(%lane22_46, %fp) : (!tile, i64) -> !tile
    %lane23_48 = "ame.subreg"(%r20_43) {offset = 3 : i64} : (!tile) -> !tile
    %r23_49 = "ame.msettyp"(%lane23_48, %fp) : (!tile, i64) -> !tile
    %r24_50 = "ame.msettyp"(%group24, %fp) : (!tile, i64) -> !tile
    %lane25_51 = "ame.subreg"(%r24_50) {offset = 1 : i64} : (!tile) -> !tile
    %r25_52 = "ame.msettyp"(%lane25_51, %fp) : (!tile, i64) -> !tile
    %lane26_53 = "ame.subreg"(%r24_50) {offset = 2 : i64} : (!tile) -> !tile
    %r26_54 = "ame.msettyp"(%lane26_53, %fp) : (!tile, i64) -> !tile
    %lane27_55 = "ame.subreg"(%r24_50) {offset = 3 : i64} : (!tile) -> !tile
    %r27_56 = "ame.msettyp"(%lane27_55, %fp) : (!tile, i64) -> !tile
    %r28_57 = "ame.msettyp"(%group28, %wide) : (!tile, i64) -> !tile
    %lane29_58 = "ame.subreg"(%r28_57) {offset = 1 : i64} : (!tile) -> !tile
    %r29_59 = "ame.msettyp"(%lane29_58, %bf) : (!tile, i64) -> !tile
    %lane30_60 = "ame.subreg"(%r28_57) {offset = 2 : i64} : (!tile) -> !tile
    %r30_61 = "ame.msettyp"(%lane30_60, %bf) : (!tile, i64) -> !tile
    %lane31_62 = "ame.subreg"(%r28_57) {offset = 3 : i64} : (!tile) -> !tile
    %r31_63 = "ame.msettyp"(%lane31_62, %bf) : (!tile, i64) -> !tile
    return
  }
  // Stream x and k from both tokens through the same pair of weight groups.
  llvm.func internal @two_tokens(%x: i64, %k: i64, %w: i64, %dot: i64, %gate: i64, %rx: i64, %rk: i64, %xB: i64, %kB: i64, %dotB: i64, %gateB: i64, %rxB: i64, %rkB: i64) attributes {always_inline} {
    %bf = arith.constant 0x20300110 : i64
    %fp = arith.constant 0x20300120 : i64
    %wide = arith.constant 128 : i64
    %zero = arith.constant 0 : i64
    %unit = arith.constant 1.0 : f32
    %eps = arith.constant 1.0e-6 : f32
    %scalar = arith.constant 0.75 : f32
    %widthf = arith.constant 512.0 : f32
    func.call @wload7_raw(%w) : (i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %w64 = arith.addi %w, %bytes64 : i64
    func.call @wload8_wide(%w64) : (i64) -> ()
    %bytes320 = arith.constant 320 : i64
    %w320 = arith.addi %w, %bytes320 : i64
    func.call @wload12_wide(%w320) : (i64) -> ()
    func.call @pair_windows_in(%x, %k) : (i64, i64) -> ()
    func.call @pair_products0_0_1() : () -> ()
    func.call @pair_products0_1_1() : () -> ()
    func.call @pair_products0_2_1() : () -> ()
    func.call @expose_first_inputs(%zero) : (i64) -> ()
    func.call @pair_products0_0_0() : () -> ()
    func.call @pair_windows_in(%xB, %kB) : (i64, i64) -> ()
    func.call @pair_products1_0_1() : () -> ()
    func.call @pair_products1_1_1() : () -> ()
    func.call @pair_products1_2_1() : () -> ()
    func.call @expose_first_inputs(%zero) : (i64) -> ()
    func.call @pair_products1_0_0() : () -> ()
    %bytes448 = arith.constant 448 : i64
    %w448 = arith.addi %w, %bytes448 : i64
    func.call @wload8_wide(%w448) : (i64) -> ()
    %bytes704 = arith.constant 704 : i64
    %w704 = arith.addi %w, %bytes704 : i64
    func.call @wload12_wide(%w704) : (i64) -> ()
    %bytes192 = arith.constant 192 : i64
    %x192 = arith.addi %x, %bytes192 : i64
    %k192 = arith.addi %k, %bytes192 : i64
    func.call @pair_windows_in(%x192, %k192) : (i64, i64) -> ()
    func.call @pair_products0_0_4() : () -> ()
    func.call @pair_products0_1_4() : () -> ()
    func.call @pair_products0_2_4() : () -> ()
    %xB192 = arith.addi %xB, %bytes192 : i64
    %kB192 = arith.addi %kB, %bytes192 : i64
    func.call @pair_windows_in(%xB192, %kB192) : (i64, i64) -> ()
    func.call @pair_products1_0_4() : () -> ()
    func.call @pair_products1_1_4() : () -> ()
    func.call @pair_products1_2_4() : () -> ()
    func.call @wmove7_15() : () -> ()
    %bytes960 = arith.constant 960 : i64
    %w960 = arith.addi %w, %bytes960 : i64
    func.call @wload8_wide(%w960) : (i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %w1216 = arith.addi %w, %bytes1216 : i64
    func.call @wload12_wide(%w1216) : (i64) -> ()
    %bytes384 = arith.constant 384 : i64
    %x384 = arith.addi %x, %bytes384 : i64
    %k384 = arith.addi %k, %bytes384 : i64
    func.call @pair_windows_in(%x384, %k384) : (i64, i64) -> ()
    func.call @pair_products0_0_7() : () -> ()
    func.call @pair_products0_1_7() : () -> ()
    func.call @pair_products0_2_7() : () -> ()
    %xB384 = arith.addi %xB, %bytes384 : i64
    %kB384 = arith.addi %kB, %bytes384 : i64
    func.call @pair_windows_in(%xB384, %kB384) : (i64, i64) -> ()
    func.call @pair_products1_0_7() : () -> ()
    func.call @pair_products1_1_7() : () -> ()
    func.call @pair_products1_2_7() : () -> ()
    func.call @wmove7_15() : () -> ()
    %bytes1472 = arith.constant 1472 : i64
    %w1472 = arith.addi %w, %bytes1472 : i64
    func.call @wload8_wide(%w1472) : (i64) -> ()
    %bytes576 = arith.constant 576 : i64
    %x576 = arith.addi %x, %bytes576 : i64
    %k576 = arith.addi %k, %bytes576 : i64
    func.call @pair_windows_in(%x576, %k576) : (i64, i64) -> ()
    func.call @pair_products0_0_10() : () -> ()
    func.call @pair_products0_1_10() : () -> ()
    func.call @pair_products0_2_10() : () -> ()
    %xB576 = arith.addi %xB, %bytes576 : i64
    %kB576 = arith.addi %kB, %bytes576 : i64
    func.call @pair_windows_in(%xB576, %kB576) : (i64, i64) -> ()
    func.call @pair_products1_0_10() : () -> ()
    func.call @pair_products1_1_10() : () -> ()
    func.call @pair_products1_2_10() : () -> ()
    %bytes1920 = arith.constant 1920 : i64
    %w1920 = arith.addi %w, %bytes1920 : i64
    func.call @wload6_raw(%w1920) : (i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %w1984 = arith.addi %w, %bytes1984 : i64
    func.call @wload7_raw(%w1984) : (i64) -> ()
    %bytes1728 = arith.constant 1728 : i64
    %w1728 = arith.addi %w, %bytes1728 : i64
    func.call @wload12_wide(%w1728) : (i64) -> ()
    %bytes768 = arith.constant 768 : i64
    %x768 = arith.addi %x, %bytes768 : i64
    %k768 = arith.addi %k, %bytes768 : i64
    func.call @pair_windows_in(%x768, %k768) : (i64, i64) -> ()
    func.call @pair_products0_0_13() : () -> ()
    func.call @pair_products0_1_13() : () -> ()
    func.call @pair_products0_2_13() : () -> ()
    %xB768 = arith.addi %xB, %bytes768 : i64
    %kB768 = arith.addi %kB, %bytes768 : i64
    func.call @pair_windows_in(%xB768, %kB768) : (i64, i64) -> ()
    func.call @pair_products1_0_13() : () -> ()
    func.call @pair_products1_1_13() : () -> ()
    func.call @pair_products1_2_13() : () -> ()
    %dotbitsB = func.call @pair_finish_dot1(%zero) : (i64) -> i64
    %dotwordB = arith.trunci %dotbitsB : i64 to i32
    %dotsumB = arith.bitcast %dotwordB : i32 to f32
    %xsqbitsB = func.call @pair_finish_xsq1(%zero) : (i64) -> i64
    %xsqwordB = arith.trunci %xsqbitsB : i64 to i32
    %xsqsumB = arith.bitcast %xsqwordB : i32 to f32
    %ksqbitsB = func.call @pair_finish_ksq1(%zero) : (i64) -> i64
    %ksqwordB = arith.trunci %ksqbitsB : i64 to i32
    %ksqsumB = arith.bitcast %ksqwordB : i32 to f32
    %v24B = arith.divf %xsqsumB, %widthf : f32
    %v25B = arith.addf %v24B, %eps : f32
    %root26B = "llvm.intr.sqrt"(%v25B) : (f32) -> f32
    %v26B = arith.divf %unit, %root26B : f32
    %v28B = arith.divf %ksqsumB, %widthf : f32
    %v29B = arith.addf %v28B, %eps : f32
    %root30B = "llvm.intr.sqrt"(%v29B) : (f32) -> f32
    %v30B = arith.divf %unit, %root30B : f32
    %v31B = arith.mulf %dotsumB, %v26B : f32
    %v32B = arith.mulf %v31B, %v30B : f32
    %v33B = arith.mulf %v32B, %scalar : f32
    %v34B = "llvm.intr.fabs"(%v33B) : (f32) -> f32
    %v35B = arith.maximumf %v34B, %eps : f32
    %v36B = math.sqrt %v35B : f32
    %v37B = "llvm.intr.copysign"(%v36B, %v33B) : (f32, f32) -> f32
    %v38B = arith.negf %v37B : f32
    %log2eB = arith.constant 1.4426950408889634 : f32
    %v41B = arith.mulf %v38B, %log2eB : f32
    %dotptrB = llvm.inttoptr %dotB : i64 to !llvm.ptr
    llvm.store %dotsumB, %dotptrB : f32, !llvm.ptr
    %gateptrB = llvm.inttoptr %gateB : i64 to !llvm.ptr
    llvm.store %v41B, %gateptrB : f32, !llvm.ptr
    %rxptrB = llvm.inttoptr %rxB : i64 to !llvm.ptr
    llvm.store %v26B, %rxptrB : f32, !llvm.ptr
    %rkptrB = llvm.inttoptr %rkB : i64 to !llvm.ptr
    llvm.store %v30B, %rkptrB : f32, !llvm.ptr
    %gwordB = arith.bitcast %v41B : f32 to i32
    %gbitsB = arith.extui %gwordB : i32 to i64
    %dotbits = func.call @pair_finish_dot0(%zero) : (i64) -> i64
    %dotword = arith.trunci %dotbits : i64 to i32
    %dotsum = arith.bitcast %dotword : i32 to f32
    %xsqbits = func.call @pair_finish_xsq0(%zero) : (i64) -> i64
    %xsqword = arith.trunci %xsqbits : i64 to i32
    %xsqsum = arith.bitcast %xsqword : i32 to f32
    %ksqbits = func.call @pair_finish_ksq0(%zero) : (i64) -> i64
    %ksqword = arith.trunci %ksqbits : i64 to i32
    %ksqsum = arith.bitcast %ksqword : i32 to f32
    %v24 = arith.divf %xsqsum, %widthf : f32
    %v25 = arith.addf %v24, %eps : f32
    %root26 = "llvm.intr.sqrt"(%v25) : (f32) -> f32
    %v26 = arith.divf %unit, %root26 : f32
    %v28 = arith.divf %ksqsum, %widthf : f32
    %v29 = arith.addf %v28, %eps : f32
    %root30 = "llvm.intr.sqrt"(%v29) : (f32) -> f32
    %v30 = arith.divf %unit, %root30 : f32
    %v31 = arith.mulf %dotsum, %v26 : f32
    %v32 = arith.mulf %v31, %v30 : f32
    %v33 = arith.mulf %v32, %scalar : f32
    %v34 = "llvm.intr.fabs"(%v33) : (f32) -> f32
    %v35 = arith.maximumf %v34, %eps : f32
    %v36 = math.sqrt %v35 : f32
    %v37 = "llvm.intr.copysign"(%v36, %v33) : (f32, f32) -> f32
    %v38 = arith.negf %v37 : f32
    %log2e = arith.constant 1.4426950408889634 : f32
    %v41 = arith.mulf %v38, %log2e : f32
    %dotptr = llvm.inttoptr %dot : i64 to !llvm.ptr
    llvm.store %dotsum, %dotptr : f32, !llvm.ptr
    %gateptr = llvm.inttoptr %gate : i64 to !llvm.ptr
    llvm.store %v41, %gateptr : f32, !llvm.ptr
    %rxptr = llvm.inttoptr %rx : i64 to !llvm.ptr
    llvm.store %v26, %rxptr : f32, !llvm.ptr
    %rkptr = llvm.inttoptr %rk : i64 to !llvm.ptr
    llvm.store %v30, %rkptr : f32, !llvm.ptr
    %gword = arith.bitcast %v41 : f32 to i32
    %gbits = arith.extui %gword : i32 to i64
    llvm.return
  }
  // Each v window supplies all four output heads before the next load.
  llvm.func internal @four_outputs(%x: i64, %v: i64, %out: i64, %gate: i64) attributes {always_inline} {
    %bf = arith.constant 0x20300110 : i64
    %fp = arith.constant 0x20300120 : i64
    %wide = arith.constant 128 : i64
    %zero = arith.constant 0 : i64
    %oneBits = arith.constant 1065353216 : i64
    func.call @complete_sigmoid(%gate, %zero, %oneBits, %fp) : (i64, i64, i64, i64) -> ()
    %column0 = arith.constant 0 : i64
    func.call @copy_gate0(%column0) : (i64) -> ()
    %column1 = arith.constant 1 : i64
    func.call @copy_gate1(%column1) : (i64) -> ()
    %column2 = arith.constant 2 : i64
    func.call @copy_gate2(%column2) : (i64) -> ()
    %column3 = arith.constant 3 : i64
    func.call @copy_gate3(%column3) : (i64) -> ()
    %bytes768 = arith.constant 768 : i64
    %v768 = arith.addi %v, %bytes768 : i64
    func.call @four_v1(%v768) : (i64) -> ()
    %x768 = arith.addi %x, %bytes768 : i64
    %out768 = arith.addi %out, %bytes768 : i64
    func.call @four_y0_1(%x768, %out768) : (i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %x1792 = arith.addi %x, %bytes1792 : i64
    %out1792 = arith.addi %out, %bytes1792 : i64
    func.call @four_y1_1(%x1792, %out1792) : (i64, i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %x2816 = arith.addi %x, %bytes2816 : i64
    %out2816 = arith.addi %out, %bytes2816 : i64
    func.call @four_y2_1(%x2816, %out2816) : (i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %x3840 = arith.addi %x, %bytes3840 : i64
    %out3840 = arith.addi %out, %bytes3840 : i64
    func.call @four_y3_1(%x3840, %out3840) : (i64, i64) -> ()
    %bytes576 = arith.constant 576 : i64
    %v576 = arith.addi %v, %bytes576 : i64
    func.call @four_v1(%v576) : (i64) -> ()
    %x576 = arith.addi %x, %bytes576 : i64
    %out576 = arith.addi %out, %bytes576 : i64
    func.call @four_y0_1(%x576, %out576) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %x1600 = arith.addi %x, %bytes1600 : i64
    %out1600 = arith.addi %out, %bytes1600 : i64
    func.call @four_y1_1(%x1600, %out1600) : (i64, i64) -> ()
    %bytes2624 = arith.constant 2624 : i64
    %x2624 = arith.addi %x, %bytes2624 : i64
    %out2624 = arith.addi %out, %bytes2624 : i64
    func.call @four_y2_1(%x2624, %out2624) : (i64, i64) -> ()
    %bytes3648 = arith.constant 3648 : i64
    %x3648 = arith.addi %x, %bytes3648 : i64
    %out3648 = arith.addi %out, %bytes3648 : i64
    func.call @four_y3_1(%x3648, %out3648) : (i64, i64) -> ()
    %bytes384 = arith.constant 384 : i64
    %v384 = arith.addi %v, %bytes384 : i64
    func.call @four_v1(%v384) : (i64) -> ()
    %x384 = arith.addi %x, %bytes384 : i64
    %out384 = arith.addi %out, %bytes384 : i64
    func.call @four_y0_1(%x384, %out384) : (i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %x1408 = arith.addi %x, %bytes1408 : i64
    %out1408 = arith.addi %out, %bytes1408 : i64
    func.call @four_y1_1(%x1408, %out1408) : (i64, i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %x2432 = arith.addi %x, %bytes2432 : i64
    %out2432 = arith.addi %out, %bytes2432 : i64
    func.call @four_y2_1(%x2432, %out2432) : (i64, i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %x3456 = arith.addi %x, %bytes3456 : i64
    %out3456 = arith.addi %out, %bytes3456 : i64
    func.call @four_y3_1(%x3456, %out3456) : (i64, i64) -> ()
    %bytes192 = arith.constant 192 : i64
    %v192 = arith.addi %v, %bytes192 : i64
    func.call @four_v1(%v192) : (i64) -> ()
    %x192 = arith.addi %x, %bytes192 : i64
    %out192 = arith.addi %out, %bytes192 : i64
    func.call @four_y0_1(%x192, %out192) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %x1216 = arith.addi %x, %bytes1216 : i64
    %out1216 = arith.addi %out, %bytes1216 : i64
    func.call @four_y1_1(%x1216, %out1216) : (i64, i64) -> ()
    %bytes2240 = arith.constant 2240 : i64
    %x2240 = arith.addi %x, %bytes2240 : i64
    %out2240 = arith.addi %out, %bytes2240 : i64
    func.call @four_y2_1(%x2240, %out2240) : (i64, i64) -> ()
    %bytes3264 = arith.constant 3264 : i64
    %x3264 = arith.addi %x, %bytes3264 : i64
    %out3264 = arith.addi %out, %bytes3264 : i64
    func.call @four_y3_1(%x3264, %out3264) : (i64, i64) -> ()
    func.call @four_v1(%v) : (i64) -> ()
    func.call @four_y0_1(%x, %out) : (i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %x1024 = arith.addi %x, %bytes1024 : i64
    %out1024 = arith.addi %out, %bytes1024 : i64
    func.call @four_y1_1(%x1024, %out1024) : (i64, i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %x2048 = arith.addi %x, %bytes2048 : i64
    %out2048 = arith.addi %out, %bytes2048 : i64
    func.call @four_y2_1(%x2048, %out2048) : (i64, i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %x3072 = arith.addi %x, %bytes3072 : i64
    %out3072 = arith.addi %out, %bytes3072 : i64
    func.call @four_y3_1(%x3072, %out3072) : (i64, i64) -> ()
    func.call @four_v0(%v) : (i64) -> ()
    func.call @four_y0_0(%x, %out) : (i64, i64) -> ()
    func.call @four_y1_0(%x1024, %out1024) : (i64, i64) -> ()
    func.call @four_y2_0(%x2048, %out2048) : (i64, i64) -> ()
    func.call @four_y3_0(%x3072, %out3072) : (i64, i64) -> ()
    llvm.return
  }
  // Keep the three useful x blocks of each window until the gate is ready.
  llvm.func internal @packed_head(%x: i64, %k: i64, %v: i64, %w: i64, %out: i64, %dot: i64, %gate: i64, %rx: i64, %rk: i64) attributes {always_inline} {
    %bf = arith.constant 0x20300110 : i64
    %fp = arith.constant 0x20300120 : i64
    %wide = arith.constant 128 : i64
    %zero = arith.constant 0 : i64
    %unit = arith.constant 1.0 : f32
    %eps = arith.constant 1.0e-6 : f32
    %scalar = arith.constant 0.75 : f32
    %widthf = arith.constant 512.0 : f32
    func.call @edge_x(%x) : (i64) -> ()
    func.call @load_first_shared(%k) : (i64) -> ()
    func.call @first_weight(%w) : (i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %w64 = arith.addi %w, %bytes64 : i64
    func.call @next_weights(%w64) : (i64) -> ()
    func.call @products0() : () -> ()
    func.call @window_x0(%x) : (i64) -> ()
    func.call @load_three_shared(%k) : (i64) -> ()
    func.call @products1() : () -> ()
    func.call @carry_weight() : () -> ()
    %bytes320 = arith.constant 320 : i64
    %w320 = arith.addi %w, %bytes320 : i64
    func.call @next_weights(%w320) : (i64) -> ()
    func.call @products2() : () -> ()
    func.call @products3() : () -> ()
    %bytes192 = arith.constant 192 : i64
    %x192 = arith.addi %x, %bytes192 : i64
    func.call @window_x4(%x192) : (i64) -> ()
    %k192 = arith.addi %k, %bytes192 : i64
    func.call @load_three_shared(%k192) : (i64) -> ()
    func.call @carry_weight() : () -> ()
    %bytes576 = arith.constant 576 : i64
    %w576 = arith.addi %w, %bytes576 : i64
    func.call @next_weights(%w576) : (i64) -> ()
    func.call @products4() : () -> ()
    func.call @products5() : () -> ()
    func.call @carry_weight() : () -> ()
    %bytes832 = arith.constant 832 : i64
    %w832 = arith.addi %w, %bytes832 : i64
    func.call @next_weights(%w832) : (i64) -> ()
    func.call @products6() : () -> ()
    %bytes384 = arith.constant 384 : i64
    %x384 = arith.addi %x, %bytes384 : i64
    func.call @window_x8(%x384) : (i64) -> ()
    %k384 = arith.addi %k, %bytes384 : i64
    func.call @load_three_shared(%k384) : (i64) -> ()
    func.call @products7() : () -> ()
    func.call @carry_weight() : () -> ()
    %bytes1088 = arith.constant 1088 : i64
    %w1088 = arith.addi %w, %bytes1088 : i64
    func.call @next_weights(%w1088) : (i64) -> ()
    func.call @products8() : () -> ()
    func.call @products9() : () -> ()
    %x576 = arith.addi %x, %bytes576 : i64
    func.call @window_x12(%x576) : (i64) -> ()
    %k576 = arith.addi %k, %bytes576 : i64
    func.call @load_three_shared(%k576) : (i64) -> ()
    func.call @carry_weight() : () -> ()
    %bytes1344 = arith.constant 1344 : i64
    %w1344 = arith.addi %w, %bytes1344 : i64
    func.call @next_weights(%w1344) : (i64) -> ()
    func.call @products10() : () -> ()
    func.call @products11() : () -> ()
    func.call @carry_weight() : () -> ()
    %bytes1600 = arith.constant 1600 : i64
    %w1600 = arith.addi %w, %bytes1600 : i64
    func.call @next_weights(%w1600) : (i64) -> ()
    func.call @products12() : () -> ()
    %bytes768 = arith.constant 768 : i64
    %x768 = arith.addi %x, %bytes768 : i64
    func.call @window_x16(%x768) : (i64) -> ()
    %k832 = arith.addi %k, %bytes832 : i64
    func.call @edge_kv(%k832) : (i64) -> ()
    func.call @products13() : () -> ()
    %bytes896 = arith.constant 896 : i64
    %k896 = arith.addi %k, %bytes896 : i64
    func.call @edge_kv(%k896) : (i64) -> ()
    func.call @carry_weight() : () -> ()
    %bytes1856 = arith.constant 1856 : i64
    %w1856 = arith.addi %w, %bytes1856 : i64
    %bytes1920 = arith.constant 1920 : i64
    %w1920 = arith.addi %w, %bytes1920 : i64
    %bytes1984 = arith.constant 1984 : i64
    %w1984 = arith.addi %w, %bytes1984 : i64
    func.call @last_weights(%w1856, %w1920, %w1984) : (i64, i64, i64) -> ()
    func.call @products14() : () -> ()
    %bytes960 = arith.constant 960 : i64
    %k960 = arith.addi %k, %bytes960 : i64
    func.call @edge_kv(%k960) : (i64) -> ()
    func.call @products15() : () -> ()
    %dotbits = func.call @finish_dot(%zero) : (i64) -> i64
    %dotword = arith.trunci %dotbits : i64 to i32
    %dotsum = arith.bitcast %dotword : i32 to f32
    %xsqbits = func.call @finish_xsq(%zero) : (i64) -> i64
    %xsqword = arith.trunci %xsqbits : i64 to i32
    %xsqsum = arith.bitcast %xsqword : i32 to f32
    %ksqbits = func.call @finish_ksq(%zero) : (i64) -> i64
    %ksqword = arith.trunci %ksqbits : i64 to i32
    %ksqsum = arith.bitcast %ksqword : i32 to f32
    %v24 = arith.divf %xsqsum, %widthf : f32
    %v25 = arith.addf %v24, %eps : f32
    %root26 = "llvm.intr.sqrt"(%v25) : (f32) -> f32
    %v26 = arith.divf %unit, %root26 : f32
    %v28 = arith.divf %ksqsum, %widthf : f32
    %v29 = arith.addf %v28, %eps : f32
    %root30 = "llvm.intr.sqrt"(%v29) : (f32) -> f32
    %v30 = arith.divf %unit, %root30 : f32
    %v31 = arith.mulf %dotsum, %v26 : f32
    %v32 = arith.mulf %v31, %v30 : f32
    %v33 = arith.mulf %v32, %scalar : f32
    %v34 = "llvm.intr.fabs"(%v33) : (f32) -> f32
    %v35 = arith.maximumf %v34, %eps : f32
    %v36 = math.sqrt %v35 : f32
    %v37 = "llvm.intr.copysign"(%v36, %v33) : (f32, f32) -> f32
    %v38 = arith.negf %v37 : f32
    %log2e = arith.constant 1.4426950408889634 : f32
    %expArg = arith.mulf %v38, %log2e : f32
    %expWord = arith.bitcast %expArg : f32 to i32
    %expBits = arith.extui %expWord : i32 to i64
    %expResult = func.call @exp_gate(%expBits, %fp, %zero) : (i64, i64, i64) -> i64
    %expLo = arith.trunci %expResult : i64 to i32
    %v39 = arith.bitcast %expLo : i32 to f32
    %v40 = arith.addf %unit, %v39 : f32
    %v41 = arith.divf %unit, %v40 : f32
    %dotptr = llvm.inttoptr %dot : i64 to !llvm.ptr
    llvm.store %dotsum, %dotptr : f32, !llvm.ptr
    %gateptr = llvm.inttoptr %gate : i64 to !llvm.ptr
    llvm.store %v41, %gateptr : f32, !llvm.ptr
    %rxptr = llvm.inttoptr %rx : i64 to !llvm.ptr
    llvm.store %v26, %rxptr : f32, !llvm.ptr
    %rkptr = llvm.inttoptr %rk : i64 to !llvm.ptr
    llvm.store %v30, %rkptr : f32, !llvm.ptr
    %gword = arith.bitcast %v41 : f32 to i32
    %gbits = arith.extui %gword : i32 to i64
    func.call @broadcast_gate(%gbits, %fp) : (i64, i64) -> ()
    %v960 = arith.addi %v, %bytes960 : i64
    func.call @edge_kv(%v960) : (i64) -> ()
    func.call @residual15() : () -> ()
    %v896 = arith.addi %v, %bytes896 : i64
    func.call @edge_kv(%v896) : (i64) -> ()
    func.call @residual14() : () -> ()
    %v832 = arith.addi %v, %bytes832 : i64
    func.call @edge_kv(%v832) : (i64) -> ()
    func.call @residual13() : () -> ()
    %out768 = arith.addi %out, %bytes768 : i64
    func.call @write_window16(%out768) : (i64) -> ()
    %v576 = arith.addi %v, %bytes576 : i64
    func.call @load_three_shared(%v576) : (i64) -> ()
    func.call @residual12() : () -> ()
    func.call @residual11() : () -> ()
    func.call @residual10() : () -> ()
    %out576 = arith.addi %out, %bytes576 : i64
    func.call @write_window12(%out576) : (i64) -> ()
    %v384 = arith.addi %v, %bytes384 : i64
    func.call @load_three_shared(%v384) : (i64) -> ()
    func.call @residual9() : () -> ()
    func.call @residual8() : () -> ()
    func.call @residual7() : () -> ()
    %out384 = arith.addi %out, %bytes384 : i64
    func.call @write_window8(%out384) : (i64) -> ()
    %v192 = arith.addi %v, %bytes192 : i64
    func.call @load_three_shared(%v192) : (i64) -> ()
    func.call @residual6() : () -> ()
    func.call @residual5() : () -> ()
    func.call @residual4() : () -> ()
    %out192 = arith.addi %out, %bytes192 : i64
    func.call @write_window4(%out192) : (i64) -> ()
    func.call @load_three_shared(%v) : (i64) -> ()
    func.call @residual3() : () -> ()
    func.call @residual2() : () -> ()
    func.call @residual1() : () -> ()
    func.call @write_window0(%out) : (i64) -> ()
    func.call @edge_x(%x) : (i64) -> ()
    func.call @load_first_shared(%v) : (i64) -> ()
    func.call @write_edge(%out) : (i64) -> ()
    llvm.return
  }
  func.func @gate_forward(%x: memref<?x4x512xbf16>, %k: memref<?x4x512xbf16>, %v: memref<?x512xbf16>, %w: memref<4x512xf32>, %out: memref<?x4x512xbf16>, %dot: memref<?x4xf32>, %gate: memref<?x4xf32>, %rx: memref<?x4xf32>, %rk: memref<?x4xf32>) attributes {llvm.emit_c_interface} {
    %zero = arith.constant 0 : index
    %nt = memref.dim %x, %zero : memref<?x4x512xbf16>
    %unitSize = llvm.inline_asm "csrr $0, 0xcc1", "=r" : () -> i64
    %u32 = arith.constant 32 : i64
    %packed = arith.cmpi eq, %unitSize, %u32 : i64
    scf.if %packed {
    %bf = arith.constant 0x20300110 : i64
    %fp = arith.constant 0x20300120 : i64
    %wide = arith.constant 128 : i64
    %xidx = memref.extract_aligned_pointer_as_index %x : memref<?x4x512xbf16> -> index
    %kidx = memref.extract_aligned_pointer_as_index %k : memref<?x4x512xbf16> -> index
    %vidx = memref.extract_aligned_pointer_as_index %v : memref<?x512xbf16> -> index
    %widx = memref.extract_aligned_pointer_as_index %w : memref<4x512xf32> -> index
    %outidx = memref.extract_aligned_pointer_as_index %out : memref<?x4x512xbf16> -> index
    %dotidx = memref.extract_aligned_pointer_as_index %dot : memref<?x4xf32> -> index
    %gateidx = memref.extract_aligned_pointer_as_index %gate : memref<?x4xf32> -> index
    %rxidx = memref.extract_aligned_pointer_as_index %rx : memref<?x4xf32> -> index
    %rkidx = memref.extract_aligned_pointer_as_index %rk : memref<?x4xf32> -> index
    %one = arith.constant 1 : index
    %four = arith.constant 4 : index
    %rowbytes = arith.constant 1024 : index
    %wbytes = arith.constant 2048 : index
    %twoTokens = arith.constant 2 : index
    %odd = arith.remui %nt, %twoTokens : index
    %even = arith.subi %nt, %odd : index
    %hasPairs = arith.cmpi ne, %even, %zero : index
    scf.if %hasPairs {
        func.call @pair_config(%wide, %bf, %fp) : (i64, i64, i64) -> ()
        scf.for %t = %zero to %even step %twoTokens {
      %vbyte = arith.muli %t, %rowbytes : index
      %first = arith.muli %t, %four : index
      %head0 = arith.constant 0 : index
        %row_h0 = arith.addi %first, %head0 : index
        %xbyte_h0 = arith.muli %row_h0, %rowbytes : index
        %wbyte_h0 = arith.muli %head0, %wbytes : index
        %flbyte_h0 = arith.muli %row_h0, %four : index
        %xoff_h0 = arith.addi %xidx, %xbyte_h0 : index
        %xaddr_h0 = arith.index_cast %xoff_h0 : index to i64
        %koff_h0 = arith.addi %kidx, %xbyte_h0 : index
        %kaddr_h0 = arith.index_cast %koff_h0 : index to i64
        %voff_h0 = arith.addi %vidx, %vbyte : index
        %vaddr_h0 = arith.index_cast %voff_h0 : index to i64
        %woff_h0 = arith.addi %widx, %wbyte_h0 : index
        %waddr_h0 = arith.index_cast %woff_h0 : index to i64
        %outoff_h0 = arith.addi %outidx, %xbyte_h0 : index
        %outaddr_h0 = arith.index_cast %outoff_h0 : index to i64
        %dotoff_h0 = arith.addi %dotidx, %flbyte_h0 : index
        %dotaddr_h0 = arith.index_cast %dotoff_h0 : index to i64
        %gateoff_h0 = arith.addi %gateidx, %flbyte_h0 : index
        %gateaddr_h0 = arith.index_cast %gateoff_h0 : index to i64
        %rxoff_h0 = arith.addi %rxidx, %flbyte_h0 : index
        %rxaddr_h0 = arith.index_cast %rxoff_h0 : index to i64
        %rkoff_h0 = arith.addi %rkidx, %flbyte_h0 : index
        %rkaddr_h0 = arith.index_cast %rkoff_h0 : index to i64
        %xstride_h0 = arith.constant 4096 : i64
        %xBaddr_h0 = arith.addi %xaddr_h0, %xstride_h0 : i64
        %kstride_h0 = arith.constant 4096 : i64
        %kBaddr_h0 = arith.addi %kaddr_h0, %kstride_h0 : i64
        %vstride_h0 = arith.constant 1024 : i64
        %vBaddr_h0 = arith.addi %vaddr_h0, %vstride_h0 : i64
        %outstride_h0 = arith.constant 4096 : i64
        %outBaddr_h0 = arith.addi %outaddr_h0, %outstride_h0 : i64
        %dotstride_h0 = arith.constant 16 : i64
        %dotBaddr_h0 = arith.addi %dotaddr_h0, %dotstride_h0 : i64
        %gatestride_h0 = arith.constant 16 : i64
        %gateBaddr_h0 = arith.addi %gateaddr_h0, %gatestride_h0 : i64
        %rxstride_h0 = arith.constant 16 : i64
        %rxBaddr_h0 = arith.addi %rxaddr_h0, %rxstride_h0 : i64
        %rkstride_h0 = arith.constant 16 : i64
        %rkBaddr_h0 = arith.addi %rkaddr_h0, %rkstride_h0 : i64
        llvm.call @two_tokens(%xaddr_h0, %kaddr_h0, %waddr_h0, %dotaddr_h0, %gateaddr_h0, %rxaddr_h0, %rkaddr_h0, %xBaddr_h0, %kBaddr_h0, %dotBaddr_h0, %gateBaddr_h0, %rxBaddr_h0, %rkBaddr_h0) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
      %head1 = arith.constant 1 : index
        %row_h1 = arith.addi %first, %head1 : index
        %xbyte_h1 = arith.muli %row_h1, %rowbytes : index
        %wbyte_h1 = arith.muli %head1, %wbytes : index
        %flbyte_h1 = arith.muli %row_h1, %four : index
        %xoff_h1 = arith.addi %xidx, %xbyte_h1 : index
        %xaddr_h1 = arith.index_cast %xoff_h1 : index to i64
        %koff_h1 = arith.addi %kidx, %xbyte_h1 : index
        %kaddr_h1 = arith.index_cast %koff_h1 : index to i64
        %voff_h1 = arith.addi %vidx, %vbyte : index
        %vaddr_h1 = arith.index_cast %voff_h1 : index to i64
        %woff_h1 = arith.addi %widx, %wbyte_h1 : index
        %waddr_h1 = arith.index_cast %woff_h1 : index to i64
        %outoff_h1 = arith.addi %outidx, %xbyte_h1 : index
        %outaddr_h1 = arith.index_cast %outoff_h1 : index to i64
        %dotoff_h1 = arith.addi %dotidx, %flbyte_h1 : index
        %dotaddr_h1 = arith.index_cast %dotoff_h1 : index to i64
        %gateoff_h1 = arith.addi %gateidx, %flbyte_h1 : index
        %gateaddr_h1 = arith.index_cast %gateoff_h1 : index to i64
        %rxoff_h1 = arith.addi %rxidx, %flbyte_h1 : index
        %rxaddr_h1 = arith.index_cast %rxoff_h1 : index to i64
        %rkoff_h1 = arith.addi %rkidx, %flbyte_h1 : index
        %rkaddr_h1 = arith.index_cast %rkoff_h1 : index to i64
        %xstride_h1 = arith.constant 4096 : i64
        %xBaddr_h1 = arith.addi %xaddr_h1, %xstride_h1 : i64
        %kstride_h1 = arith.constant 4096 : i64
        %kBaddr_h1 = arith.addi %kaddr_h1, %kstride_h1 : i64
        %vstride_h1 = arith.constant 1024 : i64
        %vBaddr_h1 = arith.addi %vaddr_h1, %vstride_h1 : i64
        %outstride_h1 = arith.constant 4096 : i64
        %outBaddr_h1 = arith.addi %outaddr_h1, %outstride_h1 : i64
        %dotstride_h1 = arith.constant 16 : i64
        %dotBaddr_h1 = arith.addi %dotaddr_h1, %dotstride_h1 : i64
        %gatestride_h1 = arith.constant 16 : i64
        %gateBaddr_h1 = arith.addi %gateaddr_h1, %gatestride_h1 : i64
        %rxstride_h1 = arith.constant 16 : i64
        %rxBaddr_h1 = arith.addi %rxaddr_h1, %rxstride_h1 : i64
        %rkstride_h1 = arith.constant 16 : i64
        %rkBaddr_h1 = arith.addi %rkaddr_h1, %rkstride_h1 : i64
        llvm.call @two_tokens(%xaddr_h1, %kaddr_h1, %waddr_h1, %dotaddr_h1, %gateaddr_h1, %rxaddr_h1, %rkaddr_h1, %xBaddr_h1, %kBaddr_h1, %dotBaddr_h1, %gateBaddr_h1, %rxBaddr_h1, %rkBaddr_h1) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
      %head2 = arith.constant 2 : index
        %row_h2 = arith.addi %first, %head2 : index
        %xbyte_h2 = arith.muli %row_h2, %rowbytes : index
        %wbyte_h2 = arith.muli %head2, %wbytes : index
        %flbyte_h2 = arith.muli %row_h2, %four : index
        %xoff_h2 = arith.addi %xidx, %xbyte_h2 : index
        %xaddr_h2 = arith.index_cast %xoff_h2 : index to i64
        %koff_h2 = arith.addi %kidx, %xbyte_h2 : index
        %kaddr_h2 = arith.index_cast %koff_h2 : index to i64
        %voff_h2 = arith.addi %vidx, %vbyte : index
        %vaddr_h2 = arith.index_cast %voff_h2 : index to i64
        %woff_h2 = arith.addi %widx, %wbyte_h2 : index
        %waddr_h2 = arith.index_cast %woff_h2 : index to i64
        %outoff_h2 = arith.addi %outidx, %xbyte_h2 : index
        %outaddr_h2 = arith.index_cast %outoff_h2 : index to i64
        %dotoff_h2 = arith.addi %dotidx, %flbyte_h2 : index
        %dotaddr_h2 = arith.index_cast %dotoff_h2 : index to i64
        %gateoff_h2 = arith.addi %gateidx, %flbyte_h2 : index
        %gateaddr_h2 = arith.index_cast %gateoff_h2 : index to i64
        %rxoff_h2 = arith.addi %rxidx, %flbyte_h2 : index
        %rxaddr_h2 = arith.index_cast %rxoff_h2 : index to i64
        %rkoff_h2 = arith.addi %rkidx, %flbyte_h2 : index
        %rkaddr_h2 = arith.index_cast %rkoff_h2 : index to i64
        %xstride_h2 = arith.constant 4096 : i64
        %xBaddr_h2 = arith.addi %xaddr_h2, %xstride_h2 : i64
        %kstride_h2 = arith.constant 4096 : i64
        %kBaddr_h2 = arith.addi %kaddr_h2, %kstride_h2 : i64
        %vstride_h2 = arith.constant 1024 : i64
        %vBaddr_h2 = arith.addi %vaddr_h2, %vstride_h2 : i64
        %outstride_h2 = arith.constant 4096 : i64
        %outBaddr_h2 = arith.addi %outaddr_h2, %outstride_h2 : i64
        %dotstride_h2 = arith.constant 16 : i64
        %dotBaddr_h2 = arith.addi %dotaddr_h2, %dotstride_h2 : i64
        %gatestride_h2 = arith.constant 16 : i64
        %gateBaddr_h2 = arith.addi %gateaddr_h2, %gatestride_h2 : i64
        %rxstride_h2 = arith.constant 16 : i64
        %rxBaddr_h2 = arith.addi %rxaddr_h2, %rxstride_h2 : i64
        %rkstride_h2 = arith.constant 16 : i64
        %rkBaddr_h2 = arith.addi %rkaddr_h2, %rkstride_h2 : i64
        llvm.call @two_tokens(%xaddr_h2, %kaddr_h2, %waddr_h2, %dotaddr_h2, %gateaddr_h2, %rxaddr_h2, %rkaddr_h2, %xBaddr_h2, %kBaddr_h2, %dotBaddr_h2, %gateBaddr_h2, %rxBaddr_h2, %rkBaddr_h2) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
      %head3 = arith.constant 3 : index
        %row_h3 = arith.addi %first, %head3 : index
        %xbyte_h3 = arith.muli %row_h3, %rowbytes : index
        %wbyte_h3 = arith.muli %head3, %wbytes : index
        %flbyte_h3 = arith.muli %row_h3, %four : index
        %xoff_h3 = arith.addi %xidx, %xbyte_h3 : index
        %xaddr_h3 = arith.index_cast %xoff_h3 : index to i64
        %koff_h3 = arith.addi %kidx, %xbyte_h3 : index
        %kaddr_h3 = arith.index_cast %koff_h3 : index to i64
        %voff_h3 = arith.addi %vidx, %vbyte : index
        %vaddr_h3 = arith.index_cast %voff_h3 : index to i64
        %woff_h3 = arith.addi %widx, %wbyte_h3 : index
        %waddr_h3 = arith.index_cast %woff_h3 : index to i64
        %outoff_h3 = arith.addi %outidx, %xbyte_h3 : index
        %outaddr_h3 = arith.index_cast %outoff_h3 : index to i64
        %dotoff_h3 = arith.addi %dotidx, %flbyte_h3 : index
        %dotaddr_h3 = arith.index_cast %dotoff_h3 : index to i64
        %gateoff_h3 = arith.addi %gateidx, %flbyte_h3 : index
        %gateaddr_h3 = arith.index_cast %gateoff_h3 : index to i64
        %rxoff_h3 = arith.addi %rxidx, %flbyte_h3 : index
        %rxaddr_h3 = arith.index_cast %rxoff_h3 : index to i64
        %rkoff_h3 = arith.addi %rkidx, %flbyte_h3 : index
        %rkaddr_h3 = arith.index_cast %rkoff_h3 : index to i64
        %xstride_h3 = arith.constant 4096 : i64
        %xBaddr_h3 = arith.addi %xaddr_h3, %xstride_h3 : i64
        %kstride_h3 = arith.constant 4096 : i64
        %kBaddr_h3 = arith.addi %kaddr_h3, %kstride_h3 : i64
        %vstride_h3 = arith.constant 1024 : i64
        %vBaddr_h3 = arith.addi %vaddr_h3, %vstride_h3 : i64
        %outstride_h3 = arith.constant 4096 : i64
        %outBaddr_h3 = arith.addi %outaddr_h3, %outstride_h3 : i64
        %dotstride_h3 = arith.constant 16 : i64
        %dotBaddr_h3 = arith.addi %dotaddr_h3, %dotstride_h3 : i64
        %gatestride_h3 = arith.constant 16 : i64
        %gateBaddr_h3 = arith.addi %gateaddr_h3, %gatestride_h3 : i64
        %rxstride_h3 = arith.constant 16 : i64
        %rxBaddr_h3 = arith.addi %rxaddr_h3, %rxstride_h3 : i64
        %rkstride_h3 = arith.constant 16 : i64
        %rkBaddr_h3 = arith.addi %rkaddr_h3, %rkstride_h3 : i64
        llvm.call @two_tokens(%xaddr_h3, %kaddr_h3, %waddr_h3, %dotaddr_h3, %gateaddr_h3, %rxaddr_h3, %rkaddr_h3, %xBaddr_h3, %kBaddr_h3, %dotBaddr_h3, %gateBaddr_h3, %rxBaddr_h3, %rkBaddr_h3) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
      %xstep = arith.constant 4096 : index
      %xtoff = arith.muli %t, %xstep : index
      %xtoken = arith.addi %xidx, %xtoff : index
      %xtokenB = arith.addi %xtoken, %xstep : index
      %xrow = arith.index_cast %xtoken : index to i64
      %xrowB = arith.index_cast %xtokenB : index to i64
      %vstep = arith.constant 1024 : index
      %vtoff = arith.muli %t, %vstep : index
      %vtoken = arith.addi %vidx, %vtoff : index
      %vtokenB = arith.addi %vtoken, %vstep : index
      %vrow = arith.index_cast %vtoken : index to i64
      %vrowB = arith.index_cast %vtokenB : index to i64
      %outstep = arith.constant 4096 : index
      %outtoff = arith.muli %t, %outstep : index
      %outtoken = arith.addi %outidx, %outtoff : index
      %outtokenB = arith.addi %outtoken, %outstep : index
      %outrow = arith.index_cast %outtoken : index to i64
      %outrowB = arith.index_cast %outtokenB : index to i64
      %gatestep = arith.constant 16 : index
      %gatetoff = arith.muli %t, %gatestep : index
      %gatetoken = arith.addi %gateidx, %gatetoff : index
      %gatetokenB = arith.addi %gatetoken, %gatestep : index
      %gaterow = arith.index_cast %gatetoken : index to i64
      %gaterowB = arith.index_cast %gatetokenB : index to i64
      llvm.call @four_outputs(%xrow, %vrow, %outrow, %gaterow) : (i64, i64, i64, i64) -> ()
      llvm.call @four_outputs(%xrowB, %vrowB, %outrowB, %gaterowB) : (i64, i64, i64, i64) -> ()
    }

    }
    %hasTail = arith.cmpi ne, %odd, %zero : index
    scf.if %hasTail {
        func.call @configure(%wide, %bf, %fp) : (i64, i64, i64) -> ()

        scf.for %t = %even to %nt step %one {
      %vbyte = arith.muli %t, %rowbytes : index
      %first = arith.muli %t, %four : index
      scf.for %h = %zero to %four step %one {
        %row = arith.addi %first, %h : index
        %xbyte = arith.muli %row, %rowbytes : index
        %wbyte = arith.muli %h, %wbytes : index
        %flbyte = arith.muli %row, %four : index
        %xoff = arith.addi %xidx, %xbyte : index
        %xaddr = arith.index_cast %xoff : index to i64
        %koff = arith.addi %kidx, %xbyte : index
        %kaddr = arith.index_cast %koff : index to i64
        %voff = arith.addi %vidx, %vbyte : index
        %vaddr = arith.index_cast %voff : index to i64
        %woff = arith.addi %widx, %wbyte : index
        %waddr = arith.index_cast %woff : index to i64
        %outoff = arith.addi %outidx, %xbyte : index
        %outaddr = arith.index_cast %outoff : index to i64
        %dotoff = arith.addi %dotidx, %flbyte : index
        %dotaddr = arith.index_cast %dotoff : index to i64
        %gateoff = arith.addi %gateidx, %flbyte : index
        %gateaddr = arith.index_cast %gateoff : index to i64
        %rxoff = arith.addi %rxidx, %flbyte : index
        %rxaddr = arith.index_cast %rxoff : index to i64
        %rkoff = arith.addi %rkidx, %flbyte : index
        %rkaddr = arith.index_cast %rkoff : index to i64
        llvm.call @packed_head(%xaddr, %kaddr, %vaddr, %waddr, %outaddr, %dotaddr, %gateaddr, %rxaddr, %rkaddr) : (i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
      }
    }

    }
    } else {
          %one = arith.constant 1 : index
      %four = arith.constant 4 : index
      %sixteen = arith.constant 16 : index
      %step = arith.constant 32 : index
      %width = arith.constant 512 : index
      %z = arith.constant 0.0 : f32
      %unit = arith.constant 1.0 : f32
      %eps = arith.constant 1.0e-6 : f32
      %scalar = arith.constant 0.75 : f32
      %widthf = arith.constant 512.0 : f32
      scf.for %t = %zero to %nt step %one {
        scf.for %h = %zero to %four step %one {
            %v22, %v23, %v27 = scf.for %j = %zero to %width step %one iter_args(%ds = %z, %xx = %z, %kk = %z) -> (f32, f32, f32) {
              %xb = memref.load %x[%t,%h,%j] : memref<?x4x512xbf16>
              %kb = memref.load %k[%t,%h,%j] : memref<?x4x512xbf16>
              %wf = memref.load %w[%h,%j] : memref<4x512xf32>
              %xf = arith.extf %xb : bf16 to f32
              %kf = arith.extf %kb : bf16 to f32
              %wx = arith.mulf %xf, %wf : f32
              %wxk = arith.mulf %wx, %kf : f32
              %x2 = arith.mulf %xf, %xf : f32
              %k2 = arith.mulf %kf, %kf : f32
              %dn = arith.addf %ds, %wxk : f32
              %xn = arith.addf %xx, %x2 : f32
              %kn = arith.addf %kk, %k2 : f32
              scf.yield %dn, %xn, %kn : f32, f32, f32
            }
          %v24 = arith.divf %v23, %widthf : f32
          %v25 = arith.addf %v24, %eps : f32
          %v26 = math.rsqrt %v25 : f32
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
    }
    return
  }
}
