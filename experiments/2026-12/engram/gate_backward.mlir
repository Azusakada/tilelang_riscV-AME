!acc = !llvm.target<"riscv.ztt.acc", i32, 4, 4>
!tile = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
module {
  func.func private @to_configure_pair(%wide: i64, %bf: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r8_8 = "ame.msettyp"(%group8, %wide) : (!tile, i64) -> !tile
    %lane9_9 = "ame.subreg"(%r8_8) {offset = 1 : i64} : (!tile) -> !tile
    %r9_10 = "ame.msettyp"(%lane9_9, %bf) : (!tile, i64) -> !tile
    %lane10_11 = "ame.subreg"(%r8_8) {offset = 2 : i64} : (!tile) -> !tile
    %r10_12 = "ame.msettyp"(%lane10_11, %bf) : (!tile, i64) -> !tile
    %lane11_13 = "ame.subreg"(%r8_8) {offset = 3 : i64} : (!tile) -> !tile
    %r11_14 = "ame.msettyp"(%lane11_13, %bf) : (!tile, i64) -> !tile
    %r12_15 = "ame.msettyp"(%group12, %wide) : (!tile, i64) -> !tile
    %r16_16 = "ame.msettyp"(%group16, %wide) : (!tile, i64) -> !tile
    %lane17_17 = "ame.subreg"(%r16_16) {offset = 1 : i64} : (!tile) -> !tile
    %r17_18 = "ame.msettyp"(%lane17_17, %fp) : (!tile, i64) -> !tile
    %lane19_19 = "ame.subreg"(%r16_16) {offset = 3 : i64} : (!tile) -> !tile
    %r19_20 = "ame.msettyp"(%lane19_19, %fp) : (!tile, i64) -> !tile
    %r20_21 = "ame.msettyp"(%group20, %wide) : (!tile, i64) -> !tile
    %lane21_22 = "ame.subreg"(%r20_21) {offset = 1 : i64} : (!tile) -> !tile
    %r21_23 = "ame.msettyp"(%lane21_22, %fp) : (!tile, i64) -> !tile
    %lane22_24 = "ame.subreg"(%r20_21) {offset = 2 : i64} : (!tile) -> !tile
    %r22_25 = "ame.msettyp"(%lane22_24, %fp) : (!tile, i64) -> !tile
    %lane23_26 = "ame.subreg"(%r20_21) {offset = 3 : i64} : (!tile) -> !tile
    %r23_27 = "ame.msettyp"(%lane23_26, %fp) : (!tile, i64) -> !tile
    %r24_28 = "ame.msettyp"(%group24, %wide) : (!tile, i64) -> !tile
    %r28_29 = "ame.msettyp"(%group28, %wide) : (!tile, i64) -> !tile
    return
  }

  func.func private @to_configure_gradients(%wide: i64, %bf: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r8_8 = "ame.msettyp"(%group8, %wide) : (!tile, i64) -> !tile
    %lane9_9 = "ame.subreg"(%r8_8) {offset = 1 : i64} : (!tile) -> !tile
    %r9_10 = "ame.msettyp"(%lane9_9, %bf) : (!tile, i64) -> !tile
    %lane10_11 = "ame.subreg"(%r8_8) {offset = 2 : i64} : (!tile) -> !tile
    %r10_12 = "ame.msettyp"(%lane10_11, %bf) : (!tile, i64) -> !tile
    %lane11_13 = "ame.subreg"(%r8_8) {offset = 3 : i64} : (!tile) -> !tile
    %r11_14 = "ame.msettyp"(%lane11_13, %bf) : (!tile, i64) -> !tile
    %r12_15 = "ame.msettyp"(%group12, %wide) : (!tile, i64) -> !tile
    %r16_16 = "ame.msettyp"(%group16, %wide) : (!tile, i64) -> !tile
    %lane17_17 = "ame.subreg"(%r16_16) {offset = 1 : i64} : (!tile) -> !tile
    %r17_18 = "ame.msettyp"(%lane17_17, %fp) : (!tile, i64) -> !tile
    %lane21_19 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r21_20 = "ame.msettyp"(%lane21_19, %fp) : (!tile, i64) -> !tile
    %lane22_21 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r22_22 = "ame.msettyp"(%lane22_21, %fp) : (!tile, i64) -> !tile
    %lane23_23 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r23_24 = "ame.msettyp"(%lane23_23, %fp) : (!tile, i64) -> !tile
    %r28_25 = "ame.msettyp"(%group28, %wide) : (!tile, i64) -> !tile
    return
  }

  func.func private @restore_dot_formats(%fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r8_8 = "ame.msettyp"(%group8, %fp) : (!tile, i64) -> !tile
    %lane9_9 = "ame.subreg"(%r8_8) {offset = 1 : i64} : (!tile) -> !tile
    %r9_10 = "ame.msettyp"(%lane9_9, %fp) : (!tile, i64) -> !tile
    %lane10_11 = "ame.subreg"(%r8_8) {offset = 2 : i64} : (!tile) -> !tile
    %r10_12 = "ame.msettyp"(%lane10_11, %fp) : (!tile, i64) -> !tile
    %lane11_13 = "ame.subreg"(%r8_8) {offset = 3 : i64} : (!tile) -> !tile
    %r11_14 = "ame.msettyp"(%lane11_13, %fp) : (!tile, i64) -> !tile
    %r12_15 = "ame.msettyp"(%group12, %fp) : (!tile, i64) -> !tile
    %r16_16 = "ame.msettyp"(%group16, %fp) : (!tile, i64) -> !tile
    %lane18_17 = "ame.subreg"(%r16_16) {offset = 2 : i64} : (!tile) -> !tile
    %r18_18 = "ame.msettyp"(%lane18_17, %fp) : (!tile, i64) -> !tile
    %r20_19 = "ame.msettyp"(%group20, %fp) : (!tile, i64) -> !tile
    %r24_20 = "ame.msettyp"(%group24, %fp) : (!tile, i64) -> !tile
    %lane27_21 = "ame.subreg"(%r24_20) {offset = 3 : i64} : (!tile) -> !tile
    %r27_22 = "ame.msettyp"(%lane27_21, %fp) : (!tile, i64) -> !tile
    %r28_23 = "ame.msettyp"(%group28, %fp) : (!tile, i64) -> !tile
    %lane29_24 = "ame.subreg"(%r28_23) {offset = 1 : i64} : (!tile) -> !tile
    %r29_25 = "ame.msettyp"(%lane29_24, %fp) : (!tile, i64) -> !tile
    return
  }

  func.func private @gk_store1(%dx: i64, %dk: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %lane1_2 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    "ame.mss.rm"(%lane1_2, %dx) : (!tile, i64) -> ()
    %lane5_4 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    "ame.mss.rm"(%lane5_4, %dk) : (!tile, i64) -> ()
    return
  }

  func.func private @gk_store3(%dx: i64, %dk: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group0, %dx) : (!tile, i64) -> ()
    "ame.mss.rm"(%group4, %dk) : (!tile, i64) -> ()
    return
  }

  func.func private @configure_dots_and_dv(%wide: i64, %bf: i64, %fp: i64) attributes {ame.inline} {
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
    %r8_22 = "ame.msettyp"(%group8, %fp) : (!tile, i64) -> !tile
    %lane9_23 = "ame.subreg"(%r8_22) {offset = 1 : i64} : (!tile) -> !tile
    %r9_24 = "ame.msettyp"(%lane9_23, %fp) : (!tile, i64) -> !tile
    %lane10_25 = "ame.subreg"(%r8_22) {offset = 2 : i64} : (!tile) -> !tile
    %r10_26 = "ame.msettyp"(%lane10_25, %fp) : (!tile, i64) -> !tile
    %lane11_27 = "ame.subreg"(%r8_22) {offset = 3 : i64} : (!tile) -> !tile
    %r11_28 = "ame.msettyp"(%lane11_27, %fp) : (!tile, i64) -> !tile
    %r12_29 = "ame.msettyp"(%group12, %fp) : (!tile, i64) -> !tile
    %lane13_30 = "ame.subreg"(%r12_29) {offset = 1 : i64} : (!tile) -> !tile
    %r13_31 = "ame.msettyp"(%lane13_30, %fp) : (!tile, i64) -> !tile
    %lane14_32 = "ame.subreg"(%r12_29) {offset = 2 : i64} : (!tile) -> !tile
    %r14_33 = "ame.msettyp"(%lane14_32, %fp) : (!tile, i64) -> !tile
    %lane15_34 = "ame.subreg"(%r12_29) {offset = 3 : i64} : (!tile) -> !tile
    %r15_35 = "ame.msettyp"(%lane15_34, %fp) : (!tile, i64) -> !tile
    %r16_36 = "ame.msettyp"(%group16, %fp) : (!tile, i64) -> !tile
    %lane18_37 = "ame.subreg"(%r16_36) {offset = 2 : i64} : (!tile) -> !tile
    %r18_38 = "ame.msettyp"(%lane18_37, %fp) : (!tile, i64) -> !tile
    %r20_39 = "ame.msettyp"(%group20, %fp) : (!tile, i64) -> !tile
    %r24_40 = "ame.msettyp"(%group24, %fp) : (!tile, i64) -> !tile
    %lane25_41 = "ame.subreg"(%r24_40) {offset = 1 : i64} : (!tile) -> !tile
    %r25_42 = "ame.msettyp"(%lane25_41, %fp) : (!tile, i64) -> !tile
    %lane26_43 = "ame.subreg"(%r24_40) {offset = 2 : i64} : (!tile) -> !tile
    %r26_44 = "ame.msettyp"(%lane26_43, %fp) : (!tile, i64) -> !tile
    %lane27_45 = "ame.subreg"(%r24_40) {offset = 3 : i64} : (!tile) -> !tile
    %r27_46 = "ame.msettyp"(%lane27_45, %fp) : (!tile, i64) -> !tile
    %r28_47 = "ame.msettyp"(%group28, %fp) : (!tile, i64) -> !tile
    %lane29_48 = "ame.subreg"(%r28_47) {offset = 1 : i64} : (!tile) -> !tile
    %r29_49 = "ame.msettyp"(%lane29_48, %fp) : (!tile, i64) -> !tile
    %lane30_50 = "ame.subreg"(%r28_47) {offset = 2 : i64} : (!tile) -> !tile
    %r30_51 = "ame.msettyp"(%lane30_50, %fp) : (!tile, i64) -> !tile
    %lane31_52 = "ame.subreg"(%r28_47) {offset = 3 : i64} : (!tile) -> !tile
    %r31_53 = "ame.msettyp"(%lane31_52, %fp) : (!tile, i64) -> !tile
    return
  }

  func.func private @gate_for_dv_0(%value: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r24_7 = "ame.mbcast.m.x"(%group24, %value, %fp) : (!tile, i64, i64) -> !tile
    %lane25_8 = "ame.subreg"(%r24_7) {offset = 1 : i64} : (!tile) -> !tile
    %r25_9 = "ame.mbcast.m.x"(%lane25_8, %value, %fp) : (!tile, i64, i64) -> !tile
    return
  }

  func.func private @gate_for_dv_1(%value: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane26_7 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %r26_8 = "ame.mbcast.m.x"(%lane26_7, %value, %fp) : (!tile, i64, i64) -> !tile
    %lane27_9 = "ame.subreg"(%group24) {offset = 3 : i64} : (!tile) -> !tile
    %r27_10 = "ame.mbcast.m.x"(%lane27_9, %value, %fp) : (!tile, i64, i64) -> !tile
    return
  }

  func.func private @gate_for_dv_2(%value: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mbcast.m.x"(%group28, %value, %fp) : (!tile, i64, i64) -> !tile
    %lane29_9 = "ame.subreg"(%r28_8) {offset = 1 : i64} : (!tile) -> !tile
    %r29_10 = "ame.mbcast.m.x"(%lane29_9, %value, %fp) : (!tile, i64, i64) -> !tile
    return
  }

  func.func private @gate_for_dv_3(%value: i64, %fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane30_8 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r30_9 = "ame.mbcast.m.x"(%lane30_8, %value, %fp) : (!tile, i64, i64) -> !tile
    %lane31_10 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r31_11 = "ame.mbcast.m.x"(%lane31_10, %value, %fp) : (!tile, i64, i64) -> !tile
    return
  }

  func.func private @dot_v1(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %lane1_1 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_2 = "ame.mls.rm"(%lane1_1, %p) : (!tile, i64) -> !tile
    return
  }

  func.func private @dot_dv_0_1_init(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane5_7 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_8 = "ame.mls.rm"(%lane5_7, %p) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r8_10 = "ame.mmul.ew"(%group8, %lane1_9, %r5_8) : (!tile, !tile, !tile) -> !tile
    %r16_11 = "ame.mmul.ew"(%group16, %r5_8, %group24) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_1_1_init(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane5_7 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_8 = "ame.mls.rm"(%lane5_7, %p) : (!tile, i64) -> !tile
    %lane10_9 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_10 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r10_11 = "ame.mmul.ew"(%lane10_9, %lane1_10, %r5_8) : (!tile, !tile, !tile) -> !tile
    %lane26_12 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %r16_13 = "ame.mmulacc.ew"(%group16, %r5_8, %lane26_12) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_2_1_init(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane5_8 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_9 = "ame.mls.rm"(%lane5_8, %p) : (!tile, i64) -> !tile
    %lane1_10 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r12_11 = "ame.mmul.ew"(%group12, %lane1_10, %r5_9) : (!tile, !tile, !tile) -> !tile
    %r16_12 = "ame.mmulacc.ew"(%group16, %r5_9, %group28) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_3_1_init(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane5_8 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_9 = "ame.mls.rm"(%lane5_8, %p) : (!tile, i64) -> !tile
    %lane14_10 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_11 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r14_12 = "ame.mmul.ew"(%lane14_10, %lane1_11, %r5_9) : (!tile, !tile, !tile) -> !tile
    %lane30_13 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r5_14 = "ame.mmuladd.ew"(%r5_9, %group16, %lane30_13) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @store_dv1(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %lane5_2 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    "ame.mss.rm"(%lane5_2, %p) : (!tile, i64) -> ()
    return
  }

  func.func private @dot_v3(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %r0_1 = "ame.mls.rm"(%group0, %p) : (!tile, i64) -> !tile
    return
  }

  func.func private @dot_dv_0_3(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r4_7 = "ame.mls.rm"(%group4, %p) : (!tile, i64) -> !tile
    %lane1_8 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane5_9 = "ame.subreg"(%r4_7) {offset = 1 : i64} : (!tile) -> !tile
    %r8_10 = "ame.mmulacc.ew"(%group8, %lane1_8, %lane5_9) : (!tile, !tile, !tile) -> !tile
    %r16_11 = "ame.mmul.ew"(%group16, %lane5_9, %group24) : (!tile, !tile, !tile) -> !tile
    %lane2_12 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane6_13 = "ame.subreg"(%r4_7) {offset = 2 : i64} : (!tile) -> !tile
    %r8_14 = "ame.mmulacc.ew"(%r8_10, %lane2_12, %lane6_13) : (!tile, !tile, !tile) -> !tile
    %lane18_15 = "ame.subreg"(%r16_11) {offset = 2 : i64} : (!tile) -> !tile
    %r18_16 = "ame.mmul.ew"(%lane18_15, %lane6_13, %group24) : (!tile, !tile, !tile) -> !tile
    %lane3_17 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_18 = "ame.subreg"(%r4_7) {offset = 3 : i64} : (!tile) -> !tile
    %r8_19 = "ame.mmulacc.ew"(%r8_14, %lane3_17, %lane7_18) : (!tile, !tile, !tile) -> !tile
    %r20_20 = "ame.mmul.ew"(%group20, %lane7_18, %group24) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_1_3(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r4_7 = "ame.mls.rm"(%group4, %p) : (!tile, i64) -> !tile
    %lane10_8 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane5_10 = "ame.subreg"(%r4_7) {offset = 1 : i64} : (!tile) -> !tile
    %r10_11 = "ame.mmulacc.ew"(%lane10_8, %lane1_9, %lane5_10) : (!tile, !tile, !tile) -> !tile
    %lane26_12 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %r16_13 = "ame.mmulacc.ew"(%group16, %lane5_10, %lane26_12) : (!tile, !tile, !tile) -> !tile
    %lane2_14 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane6_15 = "ame.subreg"(%r4_7) {offset = 2 : i64} : (!tile) -> !tile
    %r10_16 = "ame.mmulacc.ew"(%r10_11, %lane2_14, %lane6_15) : (!tile, !tile, !tile) -> !tile
    %lane18_17 = "ame.subreg"(%r16_13) {offset = 2 : i64} : (!tile) -> !tile
    %r18_18 = "ame.mmulacc.ew"(%lane18_17, %lane6_15, %lane26_12) : (!tile, !tile, !tile) -> !tile
    %lane3_19 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_20 = "ame.subreg"(%r4_7) {offset = 3 : i64} : (!tile) -> !tile
    %r10_21 = "ame.mmulacc.ew"(%r10_16, %lane3_19, %lane7_20) : (!tile, !tile, !tile) -> !tile
    %r20_22 = "ame.mmulacc.ew"(%group20, %lane7_20, %lane26_12) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_2_3(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r4_8 = "ame.mls.rm"(%group4, %p) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane5_10 = "ame.subreg"(%r4_8) {offset = 1 : i64} : (!tile) -> !tile
    %r12_11 = "ame.mmulacc.ew"(%group12, %lane1_9, %lane5_10) : (!tile, !tile, !tile) -> !tile
    %r16_12 = "ame.mmulacc.ew"(%group16, %lane5_10, %group28) : (!tile, !tile, !tile) -> !tile
    %lane2_13 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane6_14 = "ame.subreg"(%r4_8) {offset = 2 : i64} : (!tile) -> !tile
    %r12_15 = "ame.mmulacc.ew"(%r12_11, %lane2_13, %lane6_14) : (!tile, !tile, !tile) -> !tile
    %lane18_16 = "ame.subreg"(%r16_12) {offset = 2 : i64} : (!tile) -> !tile
    %r18_17 = "ame.mmulacc.ew"(%lane18_16, %lane6_14, %group28) : (!tile, !tile, !tile) -> !tile
    %lane3_18 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_19 = "ame.subreg"(%r4_8) {offset = 3 : i64} : (!tile) -> !tile
    %r12_20 = "ame.mmulacc.ew"(%r12_15, %lane3_18, %lane7_19) : (!tile, !tile, !tile) -> !tile
    %r20_21 = "ame.mmulacc.ew"(%group20, %lane7_19, %group28) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_3_3(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r4_8 = "ame.mls.rm"(%group4, %p) : (!tile, i64) -> !tile
    %lane14_9 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_10 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %lane5_11 = "ame.subreg"(%r4_8) {offset = 1 : i64} : (!tile) -> !tile
    %r14_12 = "ame.mmulacc.ew"(%lane14_9, %lane1_10, %lane5_11) : (!tile, !tile, !tile) -> !tile
    %lane30_13 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r5_14 = "ame.mmuladd.ew"(%lane5_11, %group16, %lane30_13) : (!tile, !tile, !tile) -> !tile
    %lane2_15 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %lane6_16 = "ame.subreg"(%r4_8) {offset = 2 : i64} : (!tile) -> !tile
    %r14_17 = "ame.mmulacc.ew"(%r14_12, %lane2_15, %lane6_16) : (!tile, !tile, !tile) -> !tile
    %lane18_18 = "ame.subreg"(%group16) {offset = 2 : i64} : (!tile) -> !tile
    %r6_19 = "ame.mmuladd.ew"(%lane6_16, %lane18_18, %lane30_13) : (!tile, !tile, !tile) -> !tile
    %lane3_20 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_21 = "ame.subreg"(%r4_8) {offset = 3 : i64} : (!tile) -> !tile
    %r14_22 = "ame.mmulacc.ew"(%r14_17, %lane3_20, %lane7_21) : (!tile, !tile, !tile) -> !tile
    %r7_23 = "ame.mmuladd.ew"(%lane7_21, %group20, %lane30_13) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @store_dv3(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group4, %p) : (!tile, i64) -> ()
    return
  }

  func.func private @dot_dv_0_1(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane5_7 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_8 = "ame.mls.rm"(%lane5_7, %p) : (!tile, i64) -> !tile
    %lane1_9 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r8_10 = "ame.mmulacc.ew"(%group8, %lane1_9, %r5_8) : (!tile, !tile, !tile) -> !tile
    %r16_11 = "ame.mmul.ew"(%group16, %r5_8, %group24) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_1_1(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane5_7 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_8 = "ame.mls.rm"(%lane5_7, %p) : (!tile, i64) -> !tile
    %lane10_9 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_10 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r10_11 = "ame.mmulacc.ew"(%lane10_9, %lane1_10, %r5_8) : (!tile, !tile, !tile) -> !tile
    %lane26_12 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %r16_13 = "ame.mmulacc.ew"(%group16, %r5_8, %lane26_12) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_2_1(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane5_8 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_9 = "ame.mls.rm"(%lane5_8, %p) : (!tile, i64) -> !tile
    %lane1_10 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r12_11 = "ame.mmulacc.ew"(%group12, %lane1_10, %r5_9) : (!tile, !tile, !tile) -> !tile
    %r16_12 = "ame.mmulacc.ew"(%group16, %r5_9, %group28) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @dot_dv_3_1(%p: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane5_8 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_9 = "ame.mls.rm"(%lane5_8, %p) : (!tile, i64) -> !tile
    %lane14_10 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_11 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r14_12 = "ame.mmulacc.ew"(%lane14_10, %lane1_11, %r5_9) : (!tile, !tile, !tile) -> !tile
    %lane30_13 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r5_14 = "ame.mmuladd.ew"(%r5_9, %group16, %lane30_13) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @reduce_dot_0(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %lane9_3 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r8_4 = "ame.madd.ew"(%group8, %group8, %lane9_3) : (!tile, !tile, !tile) -> !tile
    %r8_5 = "ame.mreduceadd.row"(%r8_4, %r8_4) : (!tile, !tile) -> !tile
    %r8_6 = "ame.mreduceadd.col"(%r8_5, %r8_5) : (!tile, !tile) -> !tile
    %r8_7 = "ame.mmove32.x.m"(%r8_6, %zero) : (!tile, i64) -> i64
    return %r8_7 : i64
  }

  func.func private @reduce_dot_1(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %lane10_3 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %lane11_4 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r10_5 = "ame.madd.ew"(%lane10_3, %lane10_3, %lane11_4) : (!tile, !tile, !tile) -> !tile
    %r10_6 = "ame.mreduceadd.row"(%r10_5, %r10_5) : (!tile, !tile) -> !tile
    %r10_7 = "ame.mreduceadd.col"(%r10_6, %r10_6) : (!tile, !tile) -> !tile
    %r10_8 = "ame.mmove32.x.m"(%r10_7, %zero) : (!tile, i64) -> i64
    return %r10_8 : i64
  }

  func.func private @reduce_dot_2(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %lane13_4 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r12_5 = "ame.madd.ew"(%group12, %group12, %lane13_4) : (!tile, !tile, !tile) -> !tile
    %r12_6 = "ame.mreduceadd.row"(%r12_5, %r12_5) : (!tile, !tile) -> !tile
    %r12_7 = "ame.mreduceadd.col"(%r12_6, %r12_6) : (!tile, !tile) -> !tile
    %r12_8 = "ame.mmove32.x.m"(%r12_7, %zero) : (!tile, i64) -> i64
    return %r12_8 : i64
  }

  func.func private @reduce_dot_3(%zero: i64) -> i64 attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %lane14_4 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %lane15_5 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r14_6 = "ame.madd.ew"(%lane14_4, %lane14_4, %lane15_5) : (!tile, !tile, !tile) -> !tile
    %r14_7 = "ame.mreduceadd.row"(%r14_6, %r14_6) : (!tile, !tile) -> !tile
    %r14_8 = "ame.mreduceadd.col"(%r14_7, %r14_7) : (!tile, !tile) -> !tile
    %r14_9 = "ame.mmove32.x.m"(%r14_8, %zero) : (!tile, i64) -> i64
    return %r14_9 : i64
  }

  func.func private @broadcast_factors(%g: i64, %fp: i64, %cx: i64, %ck: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %r20_7 = "ame.mbcast.m.x"(%group20, %g, %fp) : (!tile, i64, i64) -> !tile
    %lane21_8 = "ame.subreg"(%r20_7) {offset = 1 : i64} : (!tile) -> !tile
    %r21_9 = "ame.mbcast.m.x"(%lane21_8, %g, %fp) : (!tile, i64, i64) -> !tile
    %lane22_10 = "ame.subreg"(%r20_7) {offset = 2 : i64} : (!tile) -> !tile
    %r22_11 = "ame.mbcast.m.x"(%lane22_10, %cx, %fp) : (!tile, i64, i64) -> !tile
    %lane23_12 = "ame.subreg"(%r20_7) {offset = 3 : i64} : (!tile) -> !tile
    %r23_13 = "ame.mbcast.m.x"(%lane23_12, %cx, %fp) : (!tile, i64, i64) -> !tile
    %r24_14 = "ame.mbcast.m.x"(%group24, %ck, %fp) : (!tile, i64, i64) -> !tile
    %lane25_15 = "ame.subreg"(%r24_14) {offset = 1 : i64} : (!tile) -> !tile
    %r25_16 = "ame.mbcast.m.x"(%lane25_15, %ck, %fp) : (!tile, i64, i64) -> !tile
    return
  }

  func.func private @weight_pair(%lo: i64, %hi: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %lane13_4 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r13_5 = "ame.mls.rm"(%lane13_4, %lo) : (!tile, i64) -> !tile
    %lane14_6 = "ame.subreg"(%group12) {offset = 2 : i64} : (!tile) -> !tile
    %r14_7 = "ame.mls.1r"(%lane14_6, %hi) : (!tile, i64) -> !tile
    return
  }

  func.func private @grad_inputs1(%x: i64, %k: i64, %dy: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %lane1_3 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_4 = "ame.mls.rm"(%lane1_3, %x) : (!tile, i64) -> !tile
    %lane5_5 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r5_6 = "ame.mls.rm"(%lane5_5, %k) : (!tile, i64) -> !tile
    %lane9_7 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r9_8 = "ame.mls.rm"(%lane9_7, %dy) : (!tile, i64) -> !tile
    return
  }

  func.func private @grad_lane_0_write(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane5_9 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r26_10 = "ame.mmul.ew"(%lane26_8, %lane5_9, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_11 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_12 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_13 = "ame.mmul.ew"(%lane30_11, %r26_10, %lane1_12) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%group28, %out) : (!tile, i64) -> ()
    %lane13_15 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmul.ew"(%r30_13, %lane1_12, %lane13_15) : (!tile, !tile, !tile) -> !tile
    %lane9_17 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_18 = "ame.mmuladd.ew"(%r26_10, %lane9_17, %lane13_15) : (!tile, !tile, !tile) -> !tile
    %r30_19 = "ame.mmulaccneg.ew"(%r30_16, %lane5_9, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_20 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r1_21 = "ame.mmuladd.ew"(%lane1_12, %r26_18, %lane22_20) : (!tile, !tile, !tile) -> !tile
    %r5_22 = "ame.mmul.ew"(%lane5_9, %r30_19, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @weight_windows(%lo: i64, %hi: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %r12_5 = "ame.mls.rm"(%group12, %lo) : (!tile, i64) -> !tile
    %r16_6 = "ame.mls.rm"(%group16, %hi) : (!tile, i64) -> !tile
    return
  }

  func.func private @grad_inputs3(%x: i64, %k: i64, %dy: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %r0_3 = "ame.mls.rm"(%group0, %x) : (!tile, i64) -> !tile
    %r4_4 = "ame.mls.rm"(%group4, %k) : (!tile, i64) -> !tile
    %r8_5 = "ame.mls.rm"(%group8, %dy) : (!tile, i64) -> !tile
    return
  }

  func.func private @grad_lane_2_write(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane7_9 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_10 = "ame.mmul.ew"(%lane26_8, %lane7_9, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_11 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_12 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %r30_13 = "ame.mmul.ew"(%lane30_11, %r26_10, %lane3_12) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%group28, %out) : (!tile, i64) -> ()
    %lane17_15 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmul.ew"(%r30_13, %lane3_12, %lane17_15) : (!tile, !tile, !tile) -> !tile
    %lane11_17 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_18 = "ame.mmuladd.ew"(%r26_10, %lane11_17, %lane17_15) : (!tile, !tile, !tile) -> !tile
    %r30_19 = "ame.mmulaccneg.ew"(%r30_16, %lane7_9, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_20 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r3_21 = "ame.mmuladd.ew"(%lane3_12, %r26_18, %lane22_20) : (!tile, !tile, !tile) -> !tile
    %r7_22 = "ame.mmul.ew"(%lane7_9, %r30_19, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @grad_lane_1_write(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane6_9 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %r26_10 = "ame.mmul.ew"(%lane26_8, %lane6_9, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_11 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_12 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %r30_13 = "ame.mmul.ew"(%lane30_11, %r26_10, %lane2_12) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%group28, %out) : (!tile, i64) -> ()
    %lane15_15 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmul.ew"(%r30_13, %lane2_12, %lane15_15) : (!tile, !tile, !tile) -> !tile
    %lane10_17 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %r26_18 = "ame.mmuladd.ew"(%r26_10, %lane10_17, %lane15_15) : (!tile, !tile, !tile) -> !tile
    %r30_19 = "ame.mmulaccneg.ew"(%r30_16, %lane6_9, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_20 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r2_21 = "ame.mmuladd.ew"(%lane2_12, %r26_18, %lane22_20) : (!tile, !tile, !tile) -> !tile
    %r6_22 = "ame.mmul.ew"(%lane6_9, %r30_19, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @grad_lane_0_write_edge(%out: i64, %hi: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane26_8 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane5_9 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r26_10 = "ame.mmul.ew"(%lane26_8, %lane5_9, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_11 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_12 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_13 = "ame.mmul.ew"(%lane30_11, %r26_10, %lane1_12) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r30_13, %out) : (!tile, i64) -> ()
    %lane31_15 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    "ame.mss.rm"(%lane31_15, %hi) : (!tile, i64) -> ()
    %lane13_17 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_18 = "ame.mmul.ew"(%r30_13, %lane1_12, %lane13_17) : (!tile, !tile, !tile) -> !tile
    %lane9_19 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_20 = "ame.mmuladd.ew"(%r26_10, %lane9_19, %lane13_17) : (!tile, !tile, !tile) -> !tile
    %r30_21 = "ame.mmulaccneg.ew"(%r30_18, %lane5_9, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_22 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r1_23 = "ame.mmuladd.ew"(%lane1_12, %r26_20, %lane22_22) : (!tile, !tile, !tile) -> !tile
    %r5_24 = "ame.mmul.ew"(%lane5_9, %r30_21, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @grad_lane_0_add(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %out) : (!tile, i64) -> !tile
    %lane26_9 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane5_10 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_9, %lane5_10, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%r28_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_13 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmulacc.ew"(%lane30_12, %r26_11, %lane1_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r28_8, %out) : (!tile, i64) -> ()
    %lane13_16 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmul.ew"(%r30_14, %lane1_13, %lane13_16) : (!tile, !tile, !tile) -> !tile
    %lane9_18 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_19 = "ame.mmuladd.ew"(%r26_11, %lane9_18, %lane13_16) : (!tile, !tile, !tile) -> !tile
    %r30_20 = "ame.mmulaccneg.ew"(%r30_17, %lane5_10, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_21 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r1_22 = "ame.mmuladd.ew"(%lane1_13, %r26_19, %lane22_21) : (!tile, !tile, !tile) -> !tile
    %r5_23 = "ame.mmul.ew"(%lane5_10, %r30_20, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @grad_lane_2_add(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %out) : (!tile, i64) -> !tile
    %lane26_9 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_9, %lane7_10, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%r28_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_13 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmulacc.ew"(%lane30_12, %r26_11, %lane3_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r28_8, %out) : (!tile, i64) -> ()
    %lane17_16 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmul.ew"(%r30_14, %lane3_13, %lane17_16) : (!tile, !tile, !tile) -> !tile
    %lane11_18 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r26_19 = "ame.mmuladd.ew"(%r26_11, %lane11_18, %lane17_16) : (!tile, !tile, !tile) -> !tile
    %r30_20 = "ame.mmulaccneg.ew"(%r30_17, %lane7_10, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_21 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r3_22 = "ame.mmuladd.ew"(%lane3_13, %r26_19, %lane22_21) : (!tile, !tile, !tile) -> !tile
    %r7_23 = "ame.mmul.ew"(%lane7_10, %r30_20, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @grad_lane_1_add(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %out) : (!tile, i64) -> !tile
    %lane26_9 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane6_10 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %r26_11 = "ame.mmul.ew"(%lane26_9, %lane6_10, %group20) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%r28_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_13 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmulacc.ew"(%lane30_12, %r26_11, %lane2_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r28_8, %out) : (!tile, i64) -> ()
    %lane15_16 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmul.ew"(%r30_14, %lane2_13, %lane15_16) : (!tile, !tile, !tile) -> !tile
    %lane10_18 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %r26_19 = "ame.mmuladd.ew"(%r26_11, %lane10_18, %lane15_16) : (!tile, !tile, !tile) -> !tile
    %r30_20 = "ame.mmulaccneg.ew"(%r30_17, %lane6_10, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_21 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r2_22 = "ame.mmuladd.ew"(%lane2_13, %r26_19, %lane22_21) : (!tile, !tile, !tile) -> !tile
    %r6_23 = "ame.mmul.ew"(%lane6_10, %r30_20, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @grad_lane_0_add_edge(%out: i64, %hi: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane30_8 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r30_9 = "ame.mls.rm"(%lane30_8, %out) : (!tile, i64) -> !tile
    %lane31_10 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r31_11 = "ame.mls.rm"(%lane31_10, %hi) : (!tile, i64) -> !tile
    %lane26_12 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %lane5_13 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %r26_14 = "ame.mmul.ew"(%lane26_12, %lane5_13, %group20) : (!tile, !tile, !tile) -> !tile
    %lane1_15 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_16 = "ame.mmulacc.ew"(%r30_9, %r26_14, %lane1_15) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r30_16, %out) : (!tile, i64) -> ()
    "ame.mss.rm"(%r31_11, %hi) : (!tile, i64) -> ()
    %lane13_19 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_20 = "ame.mmul.ew"(%r30_16, %lane1_15, %lane13_19) : (!tile, !tile, !tile) -> !tile
    %lane9_21 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r26_22 = "ame.mmuladd.ew"(%r26_14, %lane9_21, %lane13_19) : (!tile, !tile, !tile) -> !tile
    %r30_23 = "ame.mmulaccneg.ew"(%r30_20, %lane5_13, %group24) : (!tile, !tile, !tile) -> !tile
    %lane22_24 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r1_25 = "ame.mmuladd.ew"(%lane1_15, %r26_22, %lane22_24) : (!tile, !tile, !tile) -> !tile
    %r5_26 = "ame.mmul.ew"(%lane5_13, %r30_23, %group20) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @make_bf_one(%one: i64, %bf: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %lane1_1 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r1_2 = "ame.mbcast.m.x"(%lane1_1, %one, %bf) : (!tile, i64, i64) -> !tile
    return
  }

  // A BF16 one copies the full FP32 CX pair across the adjacent UInt128 base.
  // The first register selects the result format for both squares.
  func.func private @make_pair_factors(%cx: i64, %fp: i64, %g: i64, %ck: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %lane21_7 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r21_8 = "ame.mbcast.m.x"(%lane21_7, %cx, %fp) : (!tile, i64, i64) -> !tile
    %lane22_9 = "ame.subreg"(%group20) {offset = 2 : i64} : (!tile) -> !tile
    %r22_10 = "ame.mbcast.m.x"(%lane22_9, %cx, %fp) : (!tile, i64, i64) -> !tile
    %lane23_11 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %lane1_12 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r23_13 = "ame.mmul.ew"(%lane23_11, %lane1_12, %r21_8) : (!tile, !tile, !tile) -> !tile
    %r21_14 = "ame.mbcast.m.x"(%r21_8, %g, %fp) : (!tile, i64, i64) -> !tile
    %r22_15 = "ame.mbcast.m.x"(%r22_10, %g, %fp) : (!tile, i64, i64) -> !tile
    %lane25_16 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r25_17 = "ame.mbcast.m.x"(%lane25_16, %ck, %fp) : (!tile, i64, i64) -> !tile
    %lane26_18 = "ame.subreg"(%group24) {offset = 2 : i64} : (!tile) -> !tile
    %r26_19 = "ame.mbcast.m.x"(%lane26_18, %ck, %fp) : (!tile, i64, i64) -> !tile
    return
  }

  func.func private @mmov_a_m_2_20() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %a2 = llvm.mlir.undef : !acc
    %result = "ame.mmov.a.m"(%a2, %m20) : (!acc, !tile) -> !acc
    return
  }

  func.func private @mmov_a_m_3_24() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %m24 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %a2 = llvm.mlir.undef : !acc
    %a3 = llvm.mlir.undef : !acc
    %result = "ame.mmov.a.m"(%a3, %m24) : (!acc, !tile) -> !acc
    return
  }

  func.func private @mmov_a_m_0_20() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %result = "ame.mmov.a.m"(%a0, %m20) : (!acc, !tile) -> !acc
    return
  }

  func.func private @mmov_a_m_1_24() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %m24 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %result = "ame.mmov.a.m"(%a1, %m24) : (!acc, !tile) -> !acc
    return
  }

  func.func private @pair_grad_lane_0_write(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane19_8 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane5_9 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %lane21_10 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_11 = "ame.mmul.ew"(%lane19_8, %lane5_9, %lane21_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_13 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmul.ew"(%lane30_12, %r19_11, %lane1_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%group28, %out) : (!tile, i64) -> ()
    %lane13_16 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmul.ew"(%r30_14, %lane1_13, %lane13_16) : (!tile, !tile, !tile) -> !tile
    %lane9_18 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r19_19 = "ame.mmuladd.ew"(%r19_11, %lane9_18, %lane13_16) : (!tile, !tile, !tile) -> !tile
    %lane25_20 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_21 = "ame.mmulaccneg.ew"(%r30_17, %lane5_9, %lane25_20) : (!tile, !tile, !tile) -> !tile
    %lane23_22 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r1_23 = "ame.mmuladd.ew"(%lane1_13, %r19_19, %lane23_22) : (!tile, !tile, !tile) -> !tile
    %r5_24 = "ame.mmul.ew"(%lane5_9, %r30_21, %lane21_10) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @mmov_m_a_2_20() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %a2 = llvm.mlir.undef : !acc
    %result = "ame.mmov.m.a"(%m20, %a2) : (!tile, !acc) -> !tile
    return
  }

  func.func private @mmov_m_a_3_24() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %m24 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %a2 = llvm.mlir.undef : !acc
    %a3 = llvm.mlir.undef : !acc
    %result = "ame.mmov.m.a"(%m24, %a3) : (!tile, !acc) -> !tile
    return
  }

  func.func private @pair_grad_lane_2_write(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane19_8 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_9 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %lane21_10 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_11 = "ame.mmul.ew"(%lane19_8, %lane7_9, %lane21_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_13 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmul.ew"(%lane30_12, %r19_11, %lane3_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%group28, %out) : (!tile, i64) -> ()
    %lane17_16 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmul.ew"(%r30_14, %lane3_13, %lane17_16) : (!tile, !tile, !tile) -> !tile
    %lane11_18 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r19_19 = "ame.mmuladd.ew"(%r19_11, %lane11_18, %lane17_16) : (!tile, !tile, !tile) -> !tile
    %lane25_20 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_21 = "ame.mmulaccneg.ew"(%r30_17, %lane7_9, %lane25_20) : (!tile, !tile, !tile) -> !tile
    %lane23_22 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r3_23 = "ame.mmuladd.ew"(%lane3_13, %r19_19, %lane23_22) : (!tile, !tile, !tile) -> !tile
    %r7_24 = "ame.mmul.ew"(%lane7_9, %r30_21, %lane21_10) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @pair_grad_lane_1_write(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane19_8 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane6_9 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %lane21_10 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_11 = "ame.mmul.ew"(%lane19_8, %lane6_9, %lane21_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_13 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmul.ew"(%lane30_12, %r19_11, %lane2_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%group28, %out) : (!tile, i64) -> ()
    %lane15_16 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmul.ew"(%r30_14, %lane2_13, %lane15_16) : (!tile, !tile, !tile) -> !tile
    %lane10_18 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %r19_19 = "ame.mmuladd.ew"(%r19_11, %lane10_18, %lane15_16) : (!tile, !tile, !tile) -> !tile
    %lane25_20 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_21 = "ame.mmulaccneg.ew"(%r30_17, %lane6_9, %lane25_20) : (!tile, !tile, !tile) -> !tile
    %lane23_22 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r2_23 = "ame.mmuladd.ew"(%lane2_13, %r19_19, %lane23_22) : (!tile, !tile, !tile) -> !tile
    %r6_24 = "ame.mmul.ew"(%lane6_9, %r30_21, %lane21_10) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @mmov_m_a_0_20() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %result = "ame.mmov.m.a"(%m20, %a0) : (!tile, !acc) -> !tile
    return
  }

  func.func private @mmov_m_a_1_24() attributes {ame.inline} {
    %m0 = llvm.mlir.undef : !tile
    %m4 = llvm.mlir.undef : !tile
    %m8 = llvm.mlir.undef : !tile
    %m12 = llvm.mlir.undef : !tile
    %m16 = llvm.mlir.undef : !tile
    %m20 = llvm.mlir.undef : !tile
    %m24 = llvm.mlir.undef : !tile
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %result = "ame.mmov.m.a"(%m24, %a1) : (!tile, !acc) -> !tile
    return
  }

  func.func private @pair_grad_lane_0_write_edge(%out: i64, %hi: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane19_8 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane5_9 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %lane21_10 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_11 = "ame.mmul.ew"(%lane19_8, %lane5_9, %lane21_10) : (!tile, !tile, !tile) -> !tile
    %lane30_12 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_13 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_14 = "ame.mmul.ew"(%lane30_12, %r19_11, %lane1_13) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r30_14, %out) : (!tile, i64) -> ()
    %lane31_16 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    "ame.mss.rm"(%lane31_16, %hi) : (!tile, i64) -> ()
    %lane13_18 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_19 = "ame.mmul.ew"(%r30_14, %lane1_13, %lane13_18) : (!tile, !tile, !tile) -> !tile
    %lane9_20 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r19_21 = "ame.mmuladd.ew"(%r19_11, %lane9_20, %lane13_18) : (!tile, !tile, !tile) -> !tile
    %lane25_22 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_23 = "ame.mmulaccneg.ew"(%r30_19, %lane5_9, %lane25_22) : (!tile, !tile, !tile) -> !tile
    %lane23_24 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r1_25 = "ame.mmuladd.ew"(%lane1_13, %r19_21, %lane23_24) : (!tile, !tile, !tile) -> !tile
    %r5_26 = "ame.mmul.ew"(%lane5_9, %r30_23, %lane21_10) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @pair_grad_lane_0_add(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %out) : (!tile, i64) -> !tile
    %lane19_9 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane5_10 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %lane21_11 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_12 = "ame.mmul.ew"(%lane19_9, %lane5_10, %lane21_11) : (!tile, !tile, !tile) -> !tile
    %lane30_13 = "ame.subreg"(%r28_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane1_14 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_13, %r19_12, %lane1_14) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r28_8, %out) : (!tile, i64) -> ()
    %lane13_17 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_18 = "ame.mmul.ew"(%r30_15, %lane1_14, %lane13_17) : (!tile, !tile, !tile) -> !tile
    %lane9_19 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r19_20 = "ame.mmuladd.ew"(%r19_12, %lane9_19, %lane13_17) : (!tile, !tile, !tile) -> !tile
    %lane25_21 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_22 = "ame.mmulaccneg.ew"(%r30_18, %lane5_10, %lane25_21) : (!tile, !tile, !tile) -> !tile
    %lane23_23 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r1_24 = "ame.mmuladd.ew"(%lane1_14, %r19_20, %lane23_23) : (!tile, !tile, !tile) -> !tile
    %r5_25 = "ame.mmul.ew"(%lane5_10, %r30_22, %lane21_11) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @pair_grad_lane_2_add(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %out) : (!tile, i64) -> !tile
    %lane19_9 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane7_10 = "ame.subreg"(%group4) {offset = 3 : i64} : (!tile) -> !tile
    %lane21_11 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_12 = "ame.mmul.ew"(%lane19_9, %lane7_10, %lane21_11) : (!tile, !tile, !tile) -> !tile
    %lane30_13 = "ame.subreg"(%r28_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane3_14 = "ame.subreg"(%group0) {offset = 3 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_13, %r19_12, %lane3_14) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r28_8, %out) : (!tile, i64) -> ()
    %lane17_17 = "ame.subreg"(%group16) {offset = 1 : i64} : (!tile) -> !tile
    %r30_18 = "ame.mmul.ew"(%r30_15, %lane3_14, %lane17_17) : (!tile, !tile, !tile) -> !tile
    %lane11_19 = "ame.subreg"(%group8) {offset = 3 : i64} : (!tile) -> !tile
    %r19_20 = "ame.mmuladd.ew"(%r19_12, %lane11_19, %lane17_17) : (!tile, !tile, !tile) -> !tile
    %lane25_21 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_22 = "ame.mmulaccneg.ew"(%r30_18, %lane7_10, %lane25_21) : (!tile, !tile, !tile) -> !tile
    %lane23_23 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r3_24 = "ame.mmuladd.ew"(%lane3_14, %r19_20, %lane23_23) : (!tile, !tile, !tile) -> !tile
    %r7_25 = "ame.mmul.ew"(%lane7_10, %r30_22, %lane21_11) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @pair_grad_lane_1_add(%out: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %r28_8 = "ame.mls.rm"(%group28, %out) : (!tile, i64) -> !tile
    %lane19_9 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane6_10 = "ame.subreg"(%group4) {offset = 2 : i64} : (!tile) -> !tile
    %lane21_11 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_12 = "ame.mmul.ew"(%lane19_9, %lane6_10, %lane21_11) : (!tile, !tile, !tile) -> !tile
    %lane30_13 = "ame.subreg"(%r28_8) {offset = 2 : i64} : (!tile) -> !tile
    %lane2_14 = "ame.subreg"(%group0) {offset = 2 : i64} : (!tile) -> !tile
    %r30_15 = "ame.mmulacc.ew"(%lane30_13, %r19_12, %lane2_14) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r28_8, %out) : (!tile, i64) -> ()
    %lane15_17 = "ame.subreg"(%group12) {offset = 3 : i64} : (!tile) -> !tile
    %r30_18 = "ame.mmul.ew"(%r30_15, %lane2_14, %lane15_17) : (!tile, !tile, !tile) -> !tile
    %lane10_19 = "ame.subreg"(%group8) {offset = 2 : i64} : (!tile) -> !tile
    %r19_20 = "ame.mmuladd.ew"(%r19_12, %lane10_19, %lane15_17) : (!tile, !tile, !tile) -> !tile
    %lane25_21 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_22 = "ame.mmulaccneg.ew"(%r30_18, %lane6_10, %lane25_21) : (!tile, !tile, !tile) -> !tile
    %lane23_23 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r2_24 = "ame.mmuladd.ew"(%lane2_14, %r19_20, %lane23_23) : (!tile, !tile, !tile) -> !tile
    %r6_25 = "ame.mmul.ew"(%lane6_10, %r30_22, %lane21_11) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @pair_grad_lane_0_add_edge(%out: i64, %hi: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %group4 = llvm.mlir.undef : !tile
    %group8 = llvm.mlir.undef : !tile
    %group12 = llvm.mlir.undef : !tile
    %group16 = llvm.mlir.undef : !tile
    %group20 = llvm.mlir.undef : !tile
    %group24 = llvm.mlir.undef : !tile
    %group28 = llvm.mlir.undef : !tile
    %lane30_8 = "ame.subreg"(%group28) {offset = 2 : i64} : (!tile) -> !tile
    %r30_9 = "ame.mls.rm"(%lane30_8, %out) : (!tile, i64) -> !tile
    %lane31_10 = "ame.subreg"(%group28) {offset = 3 : i64} : (!tile) -> !tile
    %r31_11 = "ame.mls.rm"(%lane31_10, %hi) : (!tile, i64) -> !tile
    %lane19_12 = "ame.subreg"(%group16) {offset = 3 : i64} : (!tile) -> !tile
    %lane5_13 = "ame.subreg"(%group4) {offset = 1 : i64} : (!tile) -> !tile
    %lane21_14 = "ame.subreg"(%group20) {offset = 1 : i64} : (!tile) -> !tile
    %r19_15 = "ame.mmul.ew"(%lane19_12, %lane5_13, %lane21_14) : (!tile, !tile, !tile) -> !tile
    %lane1_16 = "ame.subreg"(%group0) {offset = 1 : i64} : (!tile) -> !tile
    %r30_17 = "ame.mmulacc.ew"(%r30_9, %r19_15, %lane1_16) : (!tile, !tile, !tile) -> !tile
    "ame.mss.rm"(%r30_17, %out) : (!tile, i64) -> ()
    "ame.mss.rm"(%r31_11, %hi) : (!tile, i64) -> ()
    %lane13_20 = "ame.subreg"(%group12) {offset = 1 : i64} : (!tile) -> !tile
    %r30_21 = "ame.mmul.ew"(%r30_17, %lane1_16, %lane13_20) : (!tile, !tile, !tile) -> !tile
    %lane9_22 = "ame.subreg"(%group8) {offset = 1 : i64} : (!tile) -> !tile
    %r19_23 = "ame.mmuladd.ew"(%r19_15, %lane9_22, %lane13_20) : (!tile, !tile, !tile) -> !tile
    %lane25_24 = "ame.subreg"(%group24) {offset = 1 : i64} : (!tile) -> !tile
    %r30_25 = "ame.mmulaccneg.ew"(%r30_21, %lane5_13, %lane25_24) : (!tile, !tile, !tile) -> !tile
    %lane23_26 = "ame.subreg"(%group20) {offset = 3 : i64} : (!tile) -> !tile
    %r1_27 = "ame.mmuladd.ew"(%lane1_16, %r19_23, %lane23_26) : (!tile, !tile, !tile) -> !tile
    %r5_28 = "ame.mmul.ew"(%lane5_13, %r30_25, %lane21_14) : (!tile, !tile, !tile) -> !tile
    return
  }

  func.func private @asettyp_0_0(%wide: i64) attributes {ame.inline} {
    %a0 = llvm.mlir.undef : !acc
    %result = "ame.asettyp"(%a0, %wide) : (!acc, i64) -> !acc
    return
  }

  func.func private @asettyp_1_0(%wide: i64) attributes {ame.inline} {
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %result = "ame.asettyp"(%a1, %wide) : (!acc, i64) -> !acc
    return
  }

  func.func private @asettyp_2_0(%wide: i64) attributes {ame.inline} {
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %a2 = llvm.mlir.undef : !acc
    %result = "ame.asettyp"(%a2, %wide) : (!acc, i64) -> !acc
    return
  }

  func.func private @asettyp_3_0(%wide: i64) attributes {ame.inline} {
    %a0 = llvm.mlir.undef : !acc
    %a1 = llvm.mlir.undef : !acc
    %a2 = llvm.mlir.undef : !acc
    %a3 = llvm.mlir.undef : !acc
    %result = "ame.asettyp"(%a3, %wide) : (!acc, i64) -> !acc
    return
  }

  func.func private @zero_wide(%wide: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    %r0_1 = "ame.msettyp"(%group0, %wide) : (!tile, i64) -> !tile
    %r0_2 = "ame.mzero.2d.m"(%r0_1) : (!tile) -> !tile
    return
  }

  func.func private @clear_dw_window(%dst: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !tile
    "ame.mss.rm"(%group0, %dst) : (!tile, i64) -> ()
    return
  }

  // One shared V window and four distinct DY windows feed the dot products and DV.
  // A descending sweep overwrites the unused leading square of each wide store.
  llvm.func internal @dots_and_dv(%v: i64, %dy: i64, %dv: i64, %g0: i64, %g1: i64, %g2: i64, %g3: i64) {
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @gate_for_dv_0(%g0, %bytes540016928) : (i64, i64) -> ()
    func.call @gate_for_dv_1(%g1, %bytes540016928) : (i64, i64) -> ()
    func.call @gate_for_dv_2(%g2, %bytes540016928) : (i64, i64) -> ()
    func.call @gate_for_dv_3(%g3, %bytes540016928) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %vAt1984 = arith.addi %v, %bytes1984 : i64
    func.call @dot_v1(%vAt1984) : (i64) -> ()
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @dot_dv_0_1_init(%dyAt1984) : (i64) -> ()
    %bytes4032 = arith.constant 4032 : i64
    %dyAt4032 = arith.addi %dy, %bytes4032 : i64
    func.call @dot_dv_1_1_init(%dyAt4032) : (i64) -> ()
    %bytes6080 = arith.constant 6080 : i64
    %dyAt6080 = arith.addi %dy, %bytes6080 : i64
    func.call @dot_dv_2_1_init(%dyAt6080) : (i64) -> ()
    %bytes8128 = arith.constant 8128 : i64
    %dyAt8128 = arith.addi %dy, %bytes8128 : i64
    func.call @dot_dv_3_1_init(%dyAt8128) : (i64) -> ()
    %dvAt1984 = arith.addi %dv, %bytes1984 : i64
    func.call @store_dv1(%dvAt1984) : (i64) -> ()
    %bytes1728 = arith.constant 1728 : i64
    %vAt1728 = arith.addi %v, %bytes1728 : i64
    func.call @dot_v3(%vAt1728) : (i64) -> ()
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @dot_dv_0_3(%dyAt1728) : (i64) -> ()
    %bytes3776 = arith.constant 3776 : i64
    %dyAt3776 = arith.addi %dy, %bytes3776 : i64
    func.call @dot_dv_1_3(%dyAt3776) : (i64) -> ()
    %bytes5824 = arith.constant 5824 : i64
    %dyAt5824 = arith.addi %dy, %bytes5824 : i64
    func.call @dot_dv_2_3(%dyAt5824) : (i64) -> ()
    %bytes7872 = arith.constant 7872 : i64
    %dyAt7872 = arith.addi %dy, %bytes7872 : i64
    func.call @dot_dv_3_3(%dyAt7872) : (i64) -> ()
    %dvAt1728 = arith.addi %dv, %bytes1728 : i64
    func.call @store_dv3(%dvAt1728) : (i64) -> ()
    %bytes1536 = arith.constant 1536 : i64
    %vAt1536 = arith.addi %v, %bytes1536 : i64
    func.call @dot_v3(%vAt1536) : (i64) -> ()
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @dot_dv_0_3(%dyAt1536) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dyAt3584 = arith.addi %dy, %bytes3584 : i64
    func.call @dot_dv_1_3(%dyAt3584) : (i64) -> ()
    %bytes5632 = arith.constant 5632 : i64
    %dyAt5632 = arith.addi %dy, %bytes5632 : i64
    func.call @dot_dv_2_3(%dyAt5632) : (i64) -> ()
    %bytes7680 = arith.constant 7680 : i64
    %dyAt7680 = arith.addi %dy, %bytes7680 : i64
    func.call @dot_dv_3_3(%dyAt7680) : (i64) -> ()
    %dvAt1536 = arith.addi %dv, %bytes1536 : i64
    func.call @store_dv3(%dvAt1536) : (i64) -> ()
    %bytes1344 = arith.constant 1344 : i64
    %vAt1344 = arith.addi %v, %bytes1344 : i64
    func.call @dot_v3(%vAt1344) : (i64) -> ()
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @dot_dv_0_3(%dyAt1344) : (i64) -> ()
    %bytes3392 = arith.constant 3392 : i64
    %dyAt3392 = arith.addi %dy, %bytes3392 : i64
    func.call @dot_dv_1_3(%dyAt3392) : (i64) -> ()
    %bytes5440 = arith.constant 5440 : i64
    %dyAt5440 = arith.addi %dy, %bytes5440 : i64
    func.call @dot_dv_2_3(%dyAt5440) : (i64) -> ()
    %bytes7488 = arith.constant 7488 : i64
    %dyAt7488 = arith.addi %dy, %bytes7488 : i64
    func.call @dot_dv_3_3(%dyAt7488) : (i64) -> ()
    %dvAt1344 = arith.addi %dv, %bytes1344 : i64
    func.call @store_dv3(%dvAt1344) : (i64) -> ()
    %bytes1152 = arith.constant 1152 : i64
    %vAt1152 = arith.addi %v, %bytes1152 : i64
    func.call @dot_v3(%vAt1152) : (i64) -> ()
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @dot_dv_0_3(%dyAt1152) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dyAt3200 = arith.addi %dy, %bytes3200 : i64
    func.call @dot_dv_1_3(%dyAt3200) : (i64) -> ()
    %bytes5248 = arith.constant 5248 : i64
    %dyAt5248 = arith.addi %dy, %bytes5248 : i64
    func.call @dot_dv_2_3(%dyAt5248) : (i64) -> ()
    %bytes7296 = arith.constant 7296 : i64
    %dyAt7296 = arith.addi %dy, %bytes7296 : i64
    func.call @dot_dv_3_3(%dyAt7296) : (i64) -> ()
    %dvAt1152 = arith.addi %dv, %bytes1152 : i64
    func.call @store_dv3(%dvAt1152) : (i64) -> ()
    %bytes960 = arith.constant 960 : i64
    %vAt960 = arith.addi %v, %bytes960 : i64
    func.call @dot_v3(%vAt960) : (i64) -> ()
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @dot_dv_0_3(%dyAt960) : (i64) -> ()
    %bytes3008 = arith.constant 3008 : i64
    %dyAt3008 = arith.addi %dy, %bytes3008 : i64
    func.call @dot_dv_1_3(%dyAt3008) : (i64) -> ()
    %bytes5056 = arith.constant 5056 : i64
    %dyAt5056 = arith.addi %dy, %bytes5056 : i64
    func.call @dot_dv_2_3(%dyAt5056) : (i64) -> ()
    %bytes7104 = arith.constant 7104 : i64
    %dyAt7104 = arith.addi %dy, %bytes7104 : i64
    func.call @dot_dv_3_3(%dyAt7104) : (i64) -> ()
    %dvAt960 = arith.addi %dv, %bytes960 : i64
    func.call @store_dv3(%dvAt960) : (i64) -> ()
    %bytes768 = arith.constant 768 : i64
    %vAt768 = arith.addi %v, %bytes768 : i64
    func.call @dot_v3(%vAt768) : (i64) -> ()
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @dot_dv_0_3(%dyAt768) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dyAt2816 = arith.addi %dy, %bytes2816 : i64
    func.call @dot_dv_1_3(%dyAt2816) : (i64) -> ()
    %bytes4864 = arith.constant 4864 : i64
    %dyAt4864 = arith.addi %dy, %bytes4864 : i64
    func.call @dot_dv_2_3(%dyAt4864) : (i64) -> ()
    %bytes6912 = arith.constant 6912 : i64
    %dyAt6912 = arith.addi %dy, %bytes6912 : i64
    func.call @dot_dv_3_3(%dyAt6912) : (i64) -> ()
    %dvAt768 = arith.addi %dv, %bytes768 : i64
    func.call @store_dv3(%dvAt768) : (i64) -> ()
    %bytes576 = arith.constant 576 : i64
    %vAt576 = arith.addi %v, %bytes576 : i64
    func.call @dot_v3(%vAt576) : (i64) -> ()
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @dot_dv_0_3(%dyAt576) : (i64) -> ()
    %bytes2624 = arith.constant 2624 : i64
    %dyAt2624 = arith.addi %dy, %bytes2624 : i64
    func.call @dot_dv_1_3(%dyAt2624) : (i64) -> ()
    %bytes4672 = arith.constant 4672 : i64
    %dyAt4672 = arith.addi %dy, %bytes4672 : i64
    func.call @dot_dv_2_3(%dyAt4672) : (i64) -> ()
    %bytes6720 = arith.constant 6720 : i64
    %dyAt6720 = arith.addi %dy, %bytes6720 : i64
    func.call @dot_dv_3_3(%dyAt6720) : (i64) -> ()
    %dvAt576 = arith.addi %dv, %bytes576 : i64
    func.call @store_dv3(%dvAt576) : (i64) -> ()
    %bytes384 = arith.constant 384 : i64
    %vAt384 = arith.addi %v, %bytes384 : i64
    func.call @dot_v3(%vAt384) : (i64) -> ()
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @dot_dv_0_3(%dyAt384) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dyAt2432 = arith.addi %dy, %bytes2432 : i64
    func.call @dot_dv_1_3(%dyAt2432) : (i64) -> ()
    %bytes4480 = arith.constant 4480 : i64
    %dyAt4480 = arith.addi %dy, %bytes4480 : i64
    func.call @dot_dv_2_3(%dyAt4480) : (i64) -> ()
    %bytes6528 = arith.constant 6528 : i64
    %dyAt6528 = arith.addi %dy, %bytes6528 : i64
    func.call @dot_dv_3_3(%dyAt6528) : (i64) -> ()
    %dvAt384 = arith.addi %dv, %bytes384 : i64
    func.call @store_dv3(%dvAt384) : (i64) -> ()
    %bytes192 = arith.constant 192 : i64
    %vAt192 = arith.addi %v, %bytes192 : i64
    func.call @dot_v3(%vAt192) : (i64) -> ()
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @dot_dv_0_3(%dyAt192) : (i64) -> ()
    %bytes2240 = arith.constant 2240 : i64
    %dyAt2240 = arith.addi %dy, %bytes2240 : i64
    func.call @dot_dv_1_3(%dyAt2240) : (i64) -> ()
    %bytes4288 = arith.constant 4288 : i64
    %dyAt4288 = arith.addi %dy, %bytes4288 : i64
    func.call @dot_dv_2_3(%dyAt4288) : (i64) -> ()
    %bytes6336 = arith.constant 6336 : i64
    %dyAt6336 = arith.addi %dy, %bytes6336 : i64
    func.call @dot_dv_3_3(%dyAt6336) : (i64) -> ()
    %dvAt192 = arith.addi %dv, %bytes192 : i64
    func.call @store_dv3(%dvAt192) : (i64) -> ()
    func.call @dot_v3(%v) : (i64) -> ()
    func.call @dot_dv_0_3(%dy) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dyAt2048 = arith.addi %dy, %bytes2048 : i64
    func.call @dot_dv_1_3(%dyAt2048) : (i64) -> ()
    %bytes4096 = arith.constant 4096 : i64
    %dyAt4096 = arith.addi %dy, %bytes4096 : i64
    func.call @dot_dv_2_3(%dyAt4096) : (i64) -> ()
    %bytes6144 = arith.constant 6144 : i64
    %dyAt6144 = arith.addi %dy, %bytes6144 : i64
    func.call @dot_dv_3_3(%dyAt6144) : (i64) -> ()
    func.call @store_dv3(%dv) : (i64) -> ()
    func.call @dot_v1(%v) : (i64) -> ()
    func.call @dot_dv_0_1(%dy) : (i64) -> ()
    func.call @dot_dv_1_1(%dyAt2048) : (i64) -> ()
    func.call @dot_dv_2_1(%dyAt4096) : (i64) -> ()
    func.call @dot_dv_3_1(%dyAt6144) : (i64) -> ()
    func.call @store_dv1(%dv) : (i64) -> ()
    llvm.return
  }

  // Unpaired tail, first contribution to this block.
  llvm.func internal @write_head(%dy: i64, %x: i64, %k: i64, %w: i64, %dx: i64, %dk: i64, %dw: i64, %g: i64, %cx: i64, %ck: i64) {
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @broadcast_factors(%g, %bytes540016928, %cx, %ck) : (i64, i64, i64, i64) -> ()
    %bytes3968 = arith.constant 3968 : i64
    %wAt3968 = arith.addi %w, %bytes3968 : i64
    %bytes4032 = arith.constant 4032 : i64
    %wAt4032 = arith.addi %w, %bytes4032 : i64
    func.call @weight_pair(%wAt3968, %wAt4032) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %xAt1984 = arith.addi %x, %bytes1984 : i64
    %kAt1984 = arith.addi %k, %bytes1984 : i64
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @grad_inputs1(%xAt1984, %kAt1984, %dyAt1984) : (i64, i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %dwAt3840 = arith.addi %dw, %bytes3840 : i64
    func.call @grad_lane_0_write(%dwAt3840) : (i64) -> ()
    %dxAt1984 = arith.addi %dx, %bytes1984 : i64
    %dkAt1984 = arith.addi %dk, %bytes1984 : i64
    func.call @gk_store1(%dxAt1984, %dkAt1984) : (i64, i64) -> ()
    %bytes3520 = arith.constant 3520 : i64
    %wAt3520 = arith.addi %w, %bytes3520 : i64
    %bytes3776 = arith.constant 3776 : i64
    %wAt3776 = arith.addi %w, %bytes3776 : i64
    func.call @weight_windows(%wAt3520, %wAt3776) : (i64, i64) -> ()
    %bytes1728 = arith.constant 1728 : i64
    %xAt1728 = arith.addi %x, %bytes1728 : i64
    %kAt1728 = arith.addi %k, %bytes1728 : i64
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @grad_inputs3(%xAt1728, %kAt1728, %dyAt1728) : (i64, i64, i64) -> ()
    %bytes3712 = arith.constant 3712 : i64
    %dwAt3712 = arith.addi %dw, %bytes3712 : i64
    func.call @grad_lane_2_write(%dwAt3712) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dwAt3584 = arith.addi %dw, %bytes3584 : i64
    func.call @grad_lane_1_write(%dwAt3584) : (i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %dwAt3456 = arith.addi %dw, %bytes3456 : i64
    func.call @grad_lane_0_write(%dwAt3456) : (i64) -> ()
    %dxAt1728 = arith.addi %dx, %bytes1728 : i64
    %dkAt1728 = arith.addi %dk, %bytes1728 : i64
    func.call @gk_store3(%dxAt1728, %dkAt1728) : (i64, i64) -> ()
    %bytes3136 = arith.constant 3136 : i64
    %wAt3136 = arith.addi %w, %bytes3136 : i64
    %bytes3392 = arith.constant 3392 : i64
    %wAt3392 = arith.addi %w, %bytes3392 : i64
    func.call @weight_windows(%wAt3136, %wAt3392) : (i64, i64) -> ()
    %bytes1536 = arith.constant 1536 : i64
    %xAt1536 = arith.addi %x, %bytes1536 : i64
    %kAt1536 = arith.addi %k, %bytes1536 : i64
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @grad_inputs3(%xAt1536, %kAt1536, %dyAt1536) : (i64, i64, i64) -> ()
    %bytes3328 = arith.constant 3328 : i64
    %dwAt3328 = arith.addi %dw, %bytes3328 : i64
    func.call @grad_lane_2_write(%dwAt3328) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dwAt3200 = arith.addi %dw, %bytes3200 : i64
    func.call @grad_lane_1_write(%dwAt3200) : (i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %dwAt3072 = arith.addi %dw, %bytes3072 : i64
    func.call @grad_lane_0_write(%dwAt3072) : (i64) -> ()
    %dxAt1536 = arith.addi %dx, %bytes1536 : i64
    %dkAt1536 = arith.addi %dk, %bytes1536 : i64
    func.call @gk_store3(%dxAt1536, %dkAt1536) : (i64, i64) -> ()
    %bytes2752 = arith.constant 2752 : i64
    %wAt2752 = arith.addi %w, %bytes2752 : i64
    %bytes3008 = arith.constant 3008 : i64
    %wAt3008 = arith.addi %w, %bytes3008 : i64
    func.call @weight_windows(%wAt2752, %wAt3008) : (i64, i64) -> ()
    %bytes1344 = arith.constant 1344 : i64
    %xAt1344 = arith.addi %x, %bytes1344 : i64
    %kAt1344 = arith.addi %k, %bytes1344 : i64
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @grad_inputs3(%xAt1344, %kAt1344, %dyAt1344) : (i64, i64, i64) -> ()
    %bytes2944 = arith.constant 2944 : i64
    %dwAt2944 = arith.addi %dw, %bytes2944 : i64
    func.call @grad_lane_2_write(%dwAt2944) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dwAt2816 = arith.addi %dw, %bytes2816 : i64
    func.call @grad_lane_1_write(%dwAt2816) : (i64) -> ()
    %bytes2688 = arith.constant 2688 : i64
    %dwAt2688 = arith.addi %dw, %bytes2688 : i64
    func.call @grad_lane_0_write(%dwAt2688) : (i64) -> ()
    %dxAt1344 = arith.addi %dx, %bytes1344 : i64
    %dkAt1344 = arith.addi %dk, %bytes1344 : i64
    func.call @gk_store3(%dxAt1344, %dkAt1344) : (i64, i64) -> ()
    %bytes2368 = arith.constant 2368 : i64
    %wAt2368 = arith.addi %w, %bytes2368 : i64
    %bytes2624 = arith.constant 2624 : i64
    %wAt2624 = arith.addi %w, %bytes2624 : i64
    func.call @weight_windows(%wAt2368, %wAt2624) : (i64, i64) -> ()
    %bytes1152 = arith.constant 1152 : i64
    %xAt1152 = arith.addi %x, %bytes1152 : i64
    %kAt1152 = arith.addi %k, %bytes1152 : i64
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @grad_inputs3(%xAt1152, %kAt1152, %dyAt1152) : (i64, i64, i64) -> ()
    %bytes2560 = arith.constant 2560 : i64
    %dwAt2560 = arith.addi %dw, %bytes2560 : i64
    func.call @grad_lane_2_write(%dwAt2560) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dwAt2432 = arith.addi %dw, %bytes2432 : i64
    func.call @grad_lane_1_write(%dwAt2432) : (i64) -> ()
    %bytes2304 = arith.constant 2304 : i64
    %dwAt2304 = arith.addi %dw, %bytes2304 : i64
    func.call @grad_lane_0_write(%dwAt2304) : (i64) -> ()
    %dxAt1152 = arith.addi %dx, %bytes1152 : i64
    %dkAt1152 = arith.addi %dk, %bytes1152 : i64
    func.call @gk_store3(%dxAt1152, %dkAt1152) : (i64, i64) -> ()
    %wAt1984 = arith.addi %w, %bytes1984 : i64
    %bytes2240 = arith.constant 2240 : i64
    %wAt2240 = arith.addi %w, %bytes2240 : i64
    func.call @weight_windows(%wAt1984, %wAt2240) : (i64, i64) -> ()
    %bytes960 = arith.constant 960 : i64
    %xAt960 = arith.addi %x, %bytes960 : i64
    %kAt960 = arith.addi %k, %bytes960 : i64
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @grad_inputs3(%xAt960, %kAt960, %dyAt960) : (i64, i64, i64) -> ()
    %bytes2176 = arith.constant 2176 : i64
    %dwAt2176 = arith.addi %dw, %bytes2176 : i64
    func.call @grad_lane_2_write(%dwAt2176) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dwAt2048 = arith.addi %dw, %bytes2048 : i64
    func.call @grad_lane_1_write(%dwAt2048) : (i64) -> ()
    %bytes1920 = arith.constant 1920 : i64
    %dwAt1920 = arith.addi %dw, %bytes1920 : i64
    func.call @grad_lane_0_write(%dwAt1920) : (i64) -> ()
    %dxAt960 = arith.addi %dx, %bytes960 : i64
    %dkAt960 = arith.addi %dk, %bytes960 : i64
    func.call @gk_store3(%dxAt960, %dkAt960) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %wAt1600 = arith.addi %w, %bytes1600 : i64
    %bytes1856 = arith.constant 1856 : i64
    %wAt1856 = arith.addi %w, %bytes1856 : i64
    func.call @weight_windows(%wAt1600, %wAt1856) : (i64, i64) -> ()
    %bytes768 = arith.constant 768 : i64
    %xAt768 = arith.addi %x, %bytes768 : i64
    %kAt768 = arith.addi %k, %bytes768 : i64
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @grad_inputs3(%xAt768, %kAt768, %dyAt768) : (i64, i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %dwAt1792 = arith.addi %dw, %bytes1792 : i64
    func.call @grad_lane_2_write(%dwAt1792) : (i64) -> ()
    %bytes1664 = arith.constant 1664 : i64
    %dwAt1664 = arith.addi %dw, %bytes1664 : i64
    func.call @grad_lane_1_write(%dwAt1664) : (i64) -> ()
    %dwAt1536 = arith.addi %dw, %bytes1536 : i64
    func.call @grad_lane_0_write(%dwAt1536) : (i64) -> ()
    %dxAt768 = arith.addi %dx, %bytes768 : i64
    %dkAt768 = arith.addi %dk, %bytes768 : i64
    func.call @gk_store3(%dxAt768, %dkAt768) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %wAt1216 = arith.addi %w, %bytes1216 : i64
    %bytes1472 = arith.constant 1472 : i64
    %wAt1472 = arith.addi %w, %bytes1472 : i64
    func.call @weight_windows(%wAt1216, %wAt1472) : (i64, i64) -> ()
    %bytes576 = arith.constant 576 : i64
    %xAt576 = arith.addi %x, %bytes576 : i64
    %kAt576 = arith.addi %k, %bytes576 : i64
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @grad_inputs3(%xAt576, %kAt576, %dyAt576) : (i64, i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %dwAt1408 = arith.addi %dw, %bytes1408 : i64
    func.call @grad_lane_2_write(%dwAt1408) : (i64) -> ()
    %bytes1280 = arith.constant 1280 : i64
    %dwAt1280 = arith.addi %dw, %bytes1280 : i64
    func.call @grad_lane_1_write(%dwAt1280) : (i64) -> ()
    %dwAt1152 = arith.addi %dw, %bytes1152 : i64
    func.call @grad_lane_0_write(%dwAt1152) : (i64) -> ()
    %dxAt576 = arith.addi %dx, %bytes576 : i64
    %dkAt576 = arith.addi %dk, %bytes576 : i64
    func.call @gk_store3(%dxAt576, %dkAt576) : (i64, i64) -> ()
    %bytes832 = arith.constant 832 : i64
    %wAt832 = arith.addi %w, %bytes832 : i64
    %bytes1088 = arith.constant 1088 : i64
    %wAt1088 = arith.addi %w, %bytes1088 : i64
    func.call @weight_windows(%wAt832, %wAt1088) : (i64, i64) -> ()
    %bytes384 = arith.constant 384 : i64
    %xAt384 = arith.addi %x, %bytes384 : i64
    %kAt384 = arith.addi %k, %bytes384 : i64
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @grad_inputs3(%xAt384, %kAt384, %dyAt384) : (i64, i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %dwAt1024 = arith.addi %dw, %bytes1024 : i64
    func.call @grad_lane_2_write(%dwAt1024) : (i64) -> ()
    %bytes896 = arith.constant 896 : i64
    %dwAt896 = arith.addi %dw, %bytes896 : i64
    func.call @grad_lane_1_write(%dwAt896) : (i64) -> ()
    %dwAt768 = arith.addi %dw, %bytes768 : i64
    func.call @grad_lane_0_write(%dwAt768) : (i64) -> ()
    %dxAt384 = arith.addi %dx, %bytes384 : i64
    %dkAt384 = arith.addi %dk, %bytes384 : i64
    func.call @gk_store3(%dxAt384, %dkAt384) : (i64, i64) -> ()
    %bytes448 = arith.constant 448 : i64
    %wAt448 = arith.addi %w, %bytes448 : i64
    %bytes704 = arith.constant 704 : i64
    %wAt704 = arith.addi %w, %bytes704 : i64
    func.call @weight_windows(%wAt448, %wAt704) : (i64, i64) -> ()
    %bytes192 = arith.constant 192 : i64
    %xAt192 = arith.addi %x, %bytes192 : i64
    %kAt192 = arith.addi %k, %bytes192 : i64
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @grad_inputs3(%xAt192, %kAt192, %dyAt192) : (i64, i64, i64) -> ()
    %bytes640 = arith.constant 640 : i64
    %dwAt640 = arith.addi %dw, %bytes640 : i64
    func.call @grad_lane_2_write(%dwAt640) : (i64) -> ()
    %bytes512 = arith.constant 512 : i64
    %dwAt512 = arith.addi %dw, %bytes512 : i64
    func.call @grad_lane_1_write(%dwAt512) : (i64) -> ()
    %dwAt384 = arith.addi %dw, %bytes384 : i64
    func.call @grad_lane_0_write(%dwAt384) : (i64) -> ()
    %dxAt192 = arith.addi %dx, %bytes192 : i64
    %dkAt192 = arith.addi %dk, %bytes192 : i64
    func.call @gk_store3(%dxAt192, %dkAt192) : (i64, i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %wAt64 = arith.addi %w, %bytes64 : i64
    %bytes320 = arith.constant 320 : i64
    %wAt320 = arith.addi %w, %bytes320 : i64
    func.call @weight_windows(%wAt64, %wAt320) : (i64, i64) -> ()
    func.call @grad_inputs3(%x, %k, %dy) : (i64, i64, i64) -> ()
    %bytes256 = arith.constant 256 : i64
    %dwAt256 = arith.addi %dw, %bytes256 : i64
    func.call @grad_lane_2_write(%dwAt256) : (i64) -> ()
    %bytes128 = arith.constant 128 : i64
    %dwAt128 = arith.addi %dw, %bytes128 : i64
    func.call @grad_lane_1_write(%dwAt128) : (i64) -> ()
    func.call @grad_lane_0_write(%dw) : (i64) -> ()
    func.call @gk_store3(%dx, %dk) : (i64, i64) -> ()
    func.call @weight_pair(%w, %wAt64) : (i64, i64) -> ()
    func.call @grad_inputs1(%x, %k, %dy) : (i64, i64, i64) -> ()
    %dwAt64 = arith.addi %dw, %bytes64 : i64
    func.call @grad_lane_0_write_edge(%dw, %dwAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dx, %dk) : (i64, i64) -> ()
    llvm.return
  }

  // Unpaired tail, accumulate into the existing FP32 block.
  llvm.func internal @add_head(%dy: i64, %x: i64, %k: i64, %w: i64, %dx: i64, %dk: i64, %dw: i64, %g: i64, %cx: i64, %ck: i64) {
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @broadcast_factors(%g, %bytes540016928, %cx, %ck) : (i64, i64, i64, i64) -> ()
    %bytes3968 = arith.constant 3968 : i64
    %wAt3968 = arith.addi %w, %bytes3968 : i64
    %bytes4032 = arith.constant 4032 : i64
    %wAt4032 = arith.addi %w, %bytes4032 : i64
    func.call @weight_pair(%wAt3968, %wAt4032) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %xAt1984 = arith.addi %x, %bytes1984 : i64
    %kAt1984 = arith.addi %k, %bytes1984 : i64
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @grad_inputs1(%xAt1984, %kAt1984, %dyAt1984) : (i64, i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %dwAt3840 = arith.addi %dw, %bytes3840 : i64
    func.call @grad_lane_0_add(%dwAt3840) : (i64) -> ()
    %dxAt1984 = arith.addi %dx, %bytes1984 : i64
    %dkAt1984 = arith.addi %dk, %bytes1984 : i64
    func.call @gk_store1(%dxAt1984, %dkAt1984) : (i64, i64) -> ()
    %bytes3520 = arith.constant 3520 : i64
    %wAt3520 = arith.addi %w, %bytes3520 : i64
    %bytes3776 = arith.constant 3776 : i64
    %wAt3776 = arith.addi %w, %bytes3776 : i64
    func.call @weight_windows(%wAt3520, %wAt3776) : (i64, i64) -> ()
    %bytes1728 = arith.constant 1728 : i64
    %xAt1728 = arith.addi %x, %bytes1728 : i64
    %kAt1728 = arith.addi %k, %bytes1728 : i64
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @grad_inputs3(%xAt1728, %kAt1728, %dyAt1728) : (i64, i64, i64) -> ()
    %bytes3712 = arith.constant 3712 : i64
    %dwAt3712 = arith.addi %dw, %bytes3712 : i64
    func.call @grad_lane_2_add(%dwAt3712) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dwAt3584 = arith.addi %dw, %bytes3584 : i64
    func.call @grad_lane_1_add(%dwAt3584) : (i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %dwAt3456 = arith.addi %dw, %bytes3456 : i64
    func.call @grad_lane_0_add(%dwAt3456) : (i64) -> ()
    %dxAt1728 = arith.addi %dx, %bytes1728 : i64
    %dkAt1728 = arith.addi %dk, %bytes1728 : i64
    func.call @gk_store3(%dxAt1728, %dkAt1728) : (i64, i64) -> ()
    %bytes3136 = arith.constant 3136 : i64
    %wAt3136 = arith.addi %w, %bytes3136 : i64
    %bytes3392 = arith.constant 3392 : i64
    %wAt3392 = arith.addi %w, %bytes3392 : i64
    func.call @weight_windows(%wAt3136, %wAt3392) : (i64, i64) -> ()
    %bytes1536 = arith.constant 1536 : i64
    %xAt1536 = arith.addi %x, %bytes1536 : i64
    %kAt1536 = arith.addi %k, %bytes1536 : i64
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @grad_inputs3(%xAt1536, %kAt1536, %dyAt1536) : (i64, i64, i64) -> ()
    %bytes3328 = arith.constant 3328 : i64
    %dwAt3328 = arith.addi %dw, %bytes3328 : i64
    func.call @grad_lane_2_add(%dwAt3328) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dwAt3200 = arith.addi %dw, %bytes3200 : i64
    func.call @grad_lane_1_add(%dwAt3200) : (i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %dwAt3072 = arith.addi %dw, %bytes3072 : i64
    func.call @grad_lane_0_add(%dwAt3072) : (i64) -> ()
    %dxAt1536 = arith.addi %dx, %bytes1536 : i64
    %dkAt1536 = arith.addi %dk, %bytes1536 : i64
    func.call @gk_store3(%dxAt1536, %dkAt1536) : (i64, i64) -> ()
    %bytes2752 = arith.constant 2752 : i64
    %wAt2752 = arith.addi %w, %bytes2752 : i64
    %bytes3008 = arith.constant 3008 : i64
    %wAt3008 = arith.addi %w, %bytes3008 : i64
    func.call @weight_windows(%wAt2752, %wAt3008) : (i64, i64) -> ()
    %bytes1344 = arith.constant 1344 : i64
    %xAt1344 = arith.addi %x, %bytes1344 : i64
    %kAt1344 = arith.addi %k, %bytes1344 : i64
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @grad_inputs3(%xAt1344, %kAt1344, %dyAt1344) : (i64, i64, i64) -> ()
    %bytes2944 = arith.constant 2944 : i64
    %dwAt2944 = arith.addi %dw, %bytes2944 : i64
    func.call @grad_lane_2_add(%dwAt2944) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dwAt2816 = arith.addi %dw, %bytes2816 : i64
    func.call @grad_lane_1_add(%dwAt2816) : (i64) -> ()
    %bytes2688 = arith.constant 2688 : i64
    %dwAt2688 = arith.addi %dw, %bytes2688 : i64
    func.call @grad_lane_0_add(%dwAt2688) : (i64) -> ()
    %dxAt1344 = arith.addi %dx, %bytes1344 : i64
    %dkAt1344 = arith.addi %dk, %bytes1344 : i64
    func.call @gk_store3(%dxAt1344, %dkAt1344) : (i64, i64) -> ()
    %bytes2368 = arith.constant 2368 : i64
    %wAt2368 = arith.addi %w, %bytes2368 : i64
    %bytes2624 = arith.constant 2624 : i64
    %wAt2624 = arith.addi %w, %bytes2624 : i64
    func.call @weight_windows(%wAt2368, %wAt2624) : (i64, i64) -> ()
    %bytes1152 = arith.constant 1152 : i64
    %xAt1152 = arith.addi %x, %bytes1152 : i64
    %kAt1152 = arith.addi %k, %bytes1152 : i64
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @grad_inputs3(%xAt1152, %kAt1152, %dyAt1152) : (i64, i64, i64) -> ()
    %bytes2560 = arith.constant 2560 : i64
    %dwAt2560 = arith.addi %dw, %bytes2560 : i64
    func.call @grad_lane_2_add(%dwAt2560) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dwAt2432 = arith.addi %dw, %bytes2432 : i64
    func.call @grad_lane_1_add(%dwAt2432) : (i64) -> ()
    %bytes2304 = arith.constant 2304 : i64
    %dwAt2304 = arith.addi %dw, %bytes2304 : i64
    func.call @grad_lane_0_add(%dwAt2304) : (i64) -> ()
    %dxAt1152 = arith.addi %dx, %bytes1152 : i64
    %dkAt1152 = arith.addi %dk, %bytes1152 : i64
    func.call @gk_store3(%dxAt1152, %dkAt1152) : (i64, i64) -> ()
    %wAt1984 = arith.addi %w, %bytes1984 : i64
    %bytes2240 = arith.constant 2240 : i64
    %wAt2240 = arith.addi %w, %bytes2240 : i64
    func.call @weight_windows(%wAt1984, %wAt2240) : (i64, i64) -> ()
    %bytes960 = arith.constant 960 : i64
    %xAt960 = arith.addi %x, %bytes960 : i64
    %kAt960 = arith.addi %k, %bytes960 : i64
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @grad_inputs3(%xAt960, %kAt960, %dyAt960) : (i64, i64, i64) -> ()
    %bytes2176 = arith.constant 2176 : i64
    %dwAt2176 = arith.addi %dw, %bytes2176 : i64
    func.call @grad_lane_2_add(%dwAt2176) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dwAt2048 = arith.addi %dw, %bytes2048 : i64
    func.call @grad_lane_1_add(%dwAt2048) : (i64) -> ()
    %bytes1920 = arith.constant 1920 : i64
    %dwAt1920 = arith.addi %dw, %bytes1920 : i64
    func.call @grad_lane_0_add(%dwAt1920) : (i64) -> ()
    %dxAt960 = arith.addi %dx, %bytes960 : i64
    %dkAt960 = arith.addi %dk, %bytes960 : i64
    func.call @gk_store3(%dxAt960, %dkAt960) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %wAt1600 = arith.addi %w, %bytes1600 : i64
    %bytes1856 = arith.constant 1856 : i64
    %wAt1856 = arith.addi %w, %bytes1856 : i64
    func.call @weight_windows(%wAt1600, %wAt1856) : (i64, i64) -> ()
    %bytes768 = arith.constant 768 : i64
    %xAt768 = arith.addi %x, %bytes768 : i64
    %kAt768 = arith.addi %k, %bytes768 : i64
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @grad_inputs3(%xAt768, %kAt768, %dyAt768) : (i64, i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %dwAt1792 = arith.addi %dw, %bytes1792 : i64
    func.call @grad_lane_2_add(%dwAt1792) : (i64) -> ()
    %bytes1664 = arith.constant 1664 : i64
    %dwAt1664 = arith.addi %dw, %bytes1664 : i64
    func.call @grad_lane_1_add(%dwAt1664) : (i64) -> ()
    %dwAt1536 = arith.addi %dw, %bytes1536 : i64
    func.call @grad_lane_0_add(%dwAt1536) : (i64) -> ()
    %dxAt768 = arith.addi %dx, %bytes768 : i64
    %dkAt768 = arith.addi %dk, %bytes768 : i64
    func.call @gk_store3(%dxAt768, %dkAt768) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %wAt1216 = arith.addi %w, %bytes1216 : i64
    %bytes1472 = arith.constant 1472 : i64
    %wAt1472 = arith.addi %w, %bytes1472 : i64
    func.call @weight_windows(%wAt1216, %wAt1472) : (i64, i64) -> ()
    %bytes576 = arith.constant 576 : i64
    %xAt576 = arith.addi %x, %bytes576 : i64
    %kAt576 = arith.addi %k, %bytes576 : i64
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @grad_inputs3(%xAt576, %kAt576, %dyAt576) : (i64, i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %dwAt1408 = arith.addi %dw, %bytes1408 : i64
    func.call @grad_lane_2_add(%dwAt1408) : (i64) -> ()
    %bytes1280 = arith.constant 1280 : i64
    %dwAt1280 = arith.addi %dw, %bytes1280 : i64
    func.call @grad_lane_1_add(%dwAt1280) : (i64) -> ()
    %dwAt1152 = arith.addi %dw, %bytes1152 : i64
    func.call @grad_lane_0_add(%dwAt1152) : (i64) -> ()
    %dxAt576 = arith.addi %dx, %bytes576 : i64
    %dkAt576 = arith.addi %dk, %bytes576 : i64
    func.call @gk_store3(%dxAt576, %dkAt576) : (i64, i64) -> ()
    %bytes832 = arith.constant 832 : i64
    %wAt832 = arith.addi %w, %bytes832 : i64
    %bytes1088 = arith.constant 1088 : i64
    %wAt1088 = arith.addi %w, %bytes1088 : i64
    func.call @weight_windows(%wAt832, %wAt1088) : (i64, i64) -> ()
    %bytes384 = arith.constant 384 : i64
    %xAt384 = arith.addi %x, %bytes384 : i64
    %kAt384 = arith.addi %k, %bytes384 : i64
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @grad_inputs3(%xAt384, %kAt384, %dyAt384) : (i64, i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %dwAt1024 = arith.addi %dw, %bytes1024 : i64
    func.call @grad_lane_2_add(%dwAt1024) : (i64) -> ()
    %bytes896 = arith.constant 896 : i64
    %dwAt896 = arith.addi %dw, %bytes896 : i64
    func.call @grad_lane_1_add(%dwAt896) : (i64) -> ()
    %dwAt768 = arith.addi %dw, %bytes768 : i64
    func.call @grad_lane_0_add(%dwAt768) : (i64) -> ()
    %dxAt384 = arith.addi %dx, %bytes384 : i64
    %dkAt384 = arith.addi %dk, %bytes384 : i64
    func.call @gk_store3(%dxAt384, %dkAt384) : (i64, i64) -> ()
    %bytes448 = arith.constant 448 : i64
    %wAt448 = arith.addi %w, %bytes448 : i64
    %bytes704 = arith.constant 704 : i64
    %wAt704 = arith.addi %w, %bytes704 : i64
    func.call @weight_windows(%wAt448, %wAt704) : (i64, i64) -> ()
    %bytes192 = arith.constant 192 : i64
    %xAt192 = arith.addi %x, %bytes192 : i64
    %kAt192 = arith.addi %k, %bytes192 : i64
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @grad_inputs3(%xAt192, %kAt192, %dyAt192) : (i64, i64, i64) -> ()
    %bytes640 = arith.constant 640 : i64
    %dwAt640 = arith.addi %dw, %bytes640 : i64
    func.call @grad_lane_2_add(%dwAt640) : (i64) -> ()
    %bytes512 = arith.constant 512 : i64
    %dwAt512 = arith.addi %dw, %bytes512 : i64
    func.call @grad_lane_1_add(%dwAt512) : (i64) -> ()
    %dwAt384 = arith.addi %dw, %bytes384 : i64
    func.call @grad_lane_0_add(%dwAt384) : (i64) -> ()
    %dxAt192 = arith.addi %dx, %bytes192 : i64
    %dkAt192 = arith.addi %dk, %bytes192 : i64
    func.call @gk_store3(%dxAt192, %dkAt192) : (i64, i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %wAt64 = arith.addi %w, %bytes64 : i64
    %bytes320 = arith.constant 320 : i64
    %wAt320 = arith.addi %w, %bytes320 : i64
    func.call @weight_windows(%wAt64, %wAt320) : (i64, i64) -> ()
    func.call @grad_inputs3(%x, %k, %dy) : (i64, i64, i64) -> ()
    %bytes256 = arith.constant 256 : i64
    %dwAt256 = arith.addi %dw, %bytes256 : i64
    func.call @grad_lane_2_add(%dwAt256) : (i64) -> ()
    %bytes128 = arith.constant 128 : i64
    %dwAt128 = arith.addi %dw, %bytes128 : i64
    func.call @grad_lane_1_add(%dwAt128) : (i64) -> ()
    func.call @grad_lane_0_add(%dw) : (i64) -> ()
    func.call @gk_store3(%dx, %dk) : (i64, i64) -> ()
    func.call @weight_pair(%w, %wAt64) : (i64, i64) -> ()
    func.call @grad_inputs1(%x, %k, %dy) : (i64, i64, i64) -> ()
    %dwAt64 = arith.addi %dw, %bytes64 : i64
    func.call @grad_lane_0_add_edge(%dw, %dwAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dx, %dk) : (i64, i64) -> ()
    llvm.return
  }

  // Adjacent tokens both open a DW block. Alternate their order between windows
  // so that one factor bank stays live for the next shared weight window.
  llvm.func internal @pair_ww(%dy: i64, %x: i64, %k: i64, %w: i64, %dx: i64, %dk: i64, %dw: i64, %dwB: i64, %g: i64, %cx: i64, %ck: i64, %gB: i64, %cxB: i64, %ckB: i64) {
    %cx32 = arith.trunci %cx : i64 to i32
    %cxFP = arith.bitcast %cx32 : i32 to f32
    %g32 = arith.trunci %g : i64 to i32
    %gFP = arith.bitcast %g32 : i32 to f32
    %scaled = arith.mulf %cxFP, %gFP : f32
    %negative = arith.negf %scaled : f32
    %cxB32 = arith.trunci %cxB : i64 to i32
    %cxBFP = arith.bitcast %cxB32 : i32 to f32
    %gB32 = arith.trunci %gB : i64 to i32
    %gBFP = arith.bitcast %gB32 : i32 to f32
    %scaledB = arith.mulf %cxBFP, %gBFP : f32
    %negativeB = arith.negf %scaledB : f32
    %bytes16256 = arith.constant 16256 : i64
    %bytes540016912 = arith.constant 540016912 : i64
    func.call @make_bf_one(%bytes16256, %bytes540016912) : (i64, i64) -> ()
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @make_pair_factors(%cxB, %bytes540016928, %gB, %ckB) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_2_20() : () -> ()
    func.call @mmov_a_m_3_24() : () -> ()
    func.call @make_pair_factors(%cx, %bytes540016928, %g, %ck) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_0_20() : () -> ()
    func.call @mmov_a_m_1_24() : () -> ()
    %bytes3968 = arith.constant 3968 : i64
    %wAt3968 = arith.addi %w, %bytes3968 : i64
    %bytes4032 = arith.constant 4032 : i64
    %wAt4032 = arith.addi %w, %bytes4032 : i64
    func.call @weight_pair(%wAt3968, %wAt4032) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %xAt1984 = arith.addi %x, %bytes1984 : i64
    %kAt1984 = arith.addi %k, %bytes1984 : i64
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @grad_inputs1(%xAt1984, %kAt1984, %dyAt1984) : (i64, i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %dwAt3840 = arith.addi %dw, %bytes3840 : i64
    func.call @pair_grad_lane_0_write(%dwAt3840) : (i64) -> ()
    %dxAt1984 = arith.addi %dx, %bytes1984 : i64
    %dkAt1984 = arith.addi %dk, %bytes1984 : i64
    func.call @gk_store1(%dxAt1984, %dkAt1984) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes10176 = arith.constant 10176 : i64
    %xAt10176 = arith.addi %x, %bytes10176 : i64
    %kAt10176 = arith.addi %k, %bytes10176 : i64
    %dyAt10176 = arith.addi %dy, %bytes10176 : i64
    func.call @grad_inputs1(%xAt10176, %kAt10176, %dyAt10176) : (i64, i64, i64) -> ()
    %dwBAt3840 = arith.addi %dwB, %bytes3840 : i64
    func.call @pair_grad_lane_0_write(%dwBAt3840) : (i64) -> ()
    %dxAt10176 = arith.addi %dx, %bytes10176 : i64
    %dkAt10176 = arith.addi %dk, %bytes10176 : i64
    func.call @gk_store1(%dxAt10176, %dkAt10176) : (i64, i64) -> ()
    %bytes3520 = arith.constant 3520 : i64
    %wAt3520 = arith.addi %w, %bytes3520 : i64
    %bytes3776 = arith.constant 3776 : i64
    %wAt3776 = arith.addi %w, %bytes3776 : i64
    func.call @weight_windows(%wAt3520, %wAt3776) : (i64, i64) -> ()
    %bytes9920 = arith.constant 9920 : i64
    %xAt9920 = arith.addi %x, %bytes9920 : i64
    %kAt9920 = arith.addi %k, %bytes9920 : i64
    %dyAt9920 = arith.addi %dy, %bytes9920 : i64
    func.call @grad_inputs3(%xAt9920, %kAt9920, %dyAt9920) : (i64, i64, i64) -> ()
    %bytes3712 = arith.constant 3712 : i64
    %dwBAt3712 = arith.addi %dwB, %bytes3712 : i64
    func.call @pair_grad_lane_2_write(%dwBAt3712) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dwBAt3584 = arith.addi %dwB, %bytes3584 : i64
    func.call @pair_grad_lane_1_write(%dwBAt3584) : (i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %dwBAt3456 = arith.addi %dwB, %bytes3456 : i64
    func.call @pair_grad_lane_0_write(%dwBAt3456) : (i64) -> ()
    %dxAt9920 = arith.addi %dx, %bytes9920 : i64
    %dkAt9920 = arith.addi %dk, %bytes9920 : i64
    func.call @gk_store3(%dxAt9920, %dkAt9920) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1728 = arith.constant 1728 : i64
    %xAt1728 = arith.addi %x, %bytes1728 : i64
    %kAt1728 = arith.addi %k, %bytes1728 : i64
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @grad_inputs3(%xAt1728, %kAt1728, %dyAt1728) : (i64, i64, i64) -> ()
    %dwAt3712 = arith.addi %dw, %bytes3712 : i64
    func.call @pair_grad_lane_2_write(%dwAt3712) : (i64) -> ()
    %dwAt3584 = arith.addi %dw, %bytes3584 : i64
    func.call @pair_grad_lane_1_write(%dwAt3584) : (i64) -> ()
    %dwAt3456 = arith.addi %dw, %bytes3456 : i64
    func.call @pair_grad_lane_0_write(%dwAt3456) : (i64) -> ()
    %dxAt1728 = arith.addi %dx, %bytes1728 : i64
    %dkAt1728 = arith.addi %dk, %bytes1728 : i64
    func.call @gk_store3(%dxAt1728, %dkAt1728) : (i64, i64) -> ()
    %bytes3136 = arith.constant 3136 : i64
    %wAt3136 = arith.addi %w, %bytes3136 : i64
    %bytes3392 = arith.constant 3392 : i64
    %wAt3392 = arith.addi %w, %bytes3392 : i64
    func.call @weight_windows(%wAt3136, %wAt3392) : (i64, i64) -> ()
    %bytes1536 = arith.constant 1536 : i64
    %xAt1536 = arith.addi %x, %bytes1536 : i64
    %kAt1536 = arith.addi %k, %bytes1536 : i64
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @grad_inputs3(%xAt1536, %kAt1536, %dyAt1536) : (i64, i64, i64) -> ()
    %bytes3328 = arith.constant 3328 : i64
    %dwAt3328 = arith.addi %dw, %bytes3328 : i64
    func.call @pair_grad_lane_2_write(%dwAt3328) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dwAt3200 = arith.addi %dw, %bytes3200 : i64
    func.call @pair_grad_lane_1_write(%dwAt3200) : (i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %dwAt3072 = arith.addi %dw, %bytes3072 : i64
    func.call @pair_grad_lane_0_write(%dwAt3072) : (i64) -> ()
    %dxAt1536 = arith.addi %dx, %bytes1536 : i64
    %dkAt1536 = arith.addi %dk, %bytes1536 : i64
    func.call @gk_store3(%dxAt1536, %dkAt1536) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9728 = arith.constant 9728 : i64
    %xAt9728 = arith.addi %x, %bytes9728 : i64
    %kAt9728 = arith.addi %k, %bytes9728 : i64
    %dyAt9728 = arith.addi %dy, %bytes9728 : i64
    func.call @grad_inputs3(%xAt9728, %kAt9728, %dyAt9728) : (i64, i64, i64) -> ()
    %dwBAt3328 = arith.addi %dwB, %bytes3328 : i64
    func.call @pair_grad_lane_2_write(%dwBAt3328) : (i64) -> ()
    %dwBAt3200 = arith.addi %dwB, %bytes3200 : i64
    func.call @pair_grad_lane_1_write(%dwBAt3200) : (i64) -> ()
    %dwBAt3072 = arith.addi %dwB, %bytes3072 : i64
    func.call @pair_grad_lane_0_write(%dwBAt3072) : (i64) -> ()
    %dxAt9728 = arith.addi %dx, %bytes9728 : i64
    %dkAt9728 = arith.addi %dk, %bytes9728 : i64
    func.call @gk_store3(%dxAt9728, %dkAt9728) : (i64, i64) -> ()
    %bytes2752 = arith.constant 2752 : i64
    %wAt2752 = arith.addi %w, %bytes2752 : i64
    %bytes3008 = arith.constant 3008 : i64
    %wAt3008 = arith.addi %w, %bytes3008 : i64
    func.call @weight_windows(%wAt2752, %wAt3008) : (i64, i64) -> ()
    %bytes9536 = arith.constant 9536 : i64
    %xAt9536 = arith.addi %x, %bytes9536 : i64
    %kAt9536 = arith.addi %k, %bytes9536 : i64
    %dyAt9536 = arith.addi %dy, %bytes9536 : i64
    func.call @grad_inputs3(%xAt9536, %kAt9536, %dyAt9536) : (i64, i64, i64) -> ()
    %bytes2944 = arith.constant 2944 : i64
    %dwBAt2944 = arith.addi %dwB, %bytes2944 : i64
    func.call @pair_grad_lane_2_write(%dwBAt2944) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dwBAt2816 = arith.addi %dwB, %bytes2816 : i64
    func.call @pair_grad_lane_1_write(%dwBAt2816) : (i64) -> ()
    %bytes2688 = arith.constant 2688 : i64
    %dwBAt2688 = arith.addi %dwB, %bytes2688 : i64
    func.call @pair_grad_lane_0_write(%dwBAt2688) : (i64) -> ()
    %dxAt9536 = arith.addi %dx, %bytes9536 : i64
    %dkAt9536 = arith.addi %dk, %bytes9536 : i64
    func.call @gk_store3(%dxAt9536, %dkAt9536) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1344 = arith.constant 1344 : i64
    %xAt1344 = arith.addi %x, %bytes1344 : i64
    %kAt1344 = arith.addi %k, %bytes1344 : i64
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @grad_inputs3(%xAt1344, %kAt1344, %dyAt1344) : (i64, i64, i64) -> ()
    %dwAt2944 = arith.addi %dw, %bytes2944 : i64
    func.call @pair_grad_lane_2_write(%dwAt2944) : (i64) -> ()
    %dwAt2816 = arith.addi %dw, %bytes2816 : i64
    func.call @pair_grad_lane_1_write(%dwAt2816) : (i64) -> ()
    %dwAt2688 = arith.addi %dw, %bytes2688 : i64
    func.call @pair_grad_lane_0_write(%dwAt2688) : (i64) -> ()
    %dxAt1344 = arith.addi %dx, %bytes1344 : i64
    %dkAt1344 = arith.addi %dk, %bytes1344 : i64
    func.call @gk_store3(%dxAt1344, %dkAt1344) : (i64, i64) -> ()
    %bytes2368 = arith.constant 2368 : i64
    %wAt2368 = arith.addi %w, %bytes2368 : i64
    %bytes2624 = arith.constant 2624 : i64
    %wAt2624 = arith.addi %w, %bytes2624 : i64
    func.call @weight_windows(%wAt2368, %wAt2624) : (i64, i64) -> ()
    %bytes1152 = arith.constant 1152 : i64
    %xAt1152 = arith.addi %x, %bytes1152 : i64
    %kAt1152 = arith.addi %k, %bytes1152 : i64
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @grad_inputs3(%xAt1152, %kAt1152, %dyAt1152) : (i64, i64, i64) -> ()
    %bytes2560 = arith.constant 2560 : i64
    %dwAt2560 = arith.addi %dw, %bytes2560 : i64
    func.call @pair_grad_lane_2_write(%dwAt2560) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dwAt2432 = arith.addi %dw, %bytes2432 : i64
    func.call @pair_grad_lane_1_write(%dwAt2432) : (i64) -> ()
    %bytes2304 = arith.constant 2304 : i64
    %dwAt2304 = arith.addi %dw, %bytes2304 : i64
    func.call @pair_grad_lane_0_write(%dwAt2304) : (i64) -> ()
    %dxAt1152 = arith.addi %dx, %bytes1152 : i64
    %dkAt1152 = arith.addi %dk, %bytes1152 : i64
    func.call @gk_store3(%dxAt1152, %dkAt1152) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9344 = arith.constant 9344 : i64
    %xAt9344 = arith.addi %x, %bytes9344 : i64
    %kAt9344 = arith.addi %k, %bytes9344 : i64
    %dyAt9344 = arith.addi %dy, %bytes9344 : i64
    func.call @grad_inputs3(%xAt9344, %kAt9344, %dyAt9344) : (i64, i64, i64) -> ()
    %dwBAt2560 = arith.addi %dwB, %bytes2560 : i64
    func.call @pair_grad_lane_2_write(%dwBAt2560) : (i64) -> ()
    %dwBAt2432 = arith.addi %dwB, %bytes2432 : i64
    func.call @pair_grad_lane_1_write(%dwBAt2432) : (i64) -> ()
    %dwBAt2304 = arith.addi %dwB, %bytes2304 : i64
    func.call @pair_grad_lane_0_write(%dwBAt2304) : (i64) -> ()
    %dxAt9344 = arith.addi %dx, %bytes9344 : i64
    %dkAt9344 = arith.addi %dk, %bytes9344 : i64
    func.call @gk_store3(%dxAt9344, %dkAt9344) : (i64, i64) -> ()
    %wAt1984 = arith.addi %w, %bytes1984 : i64
    %bytes2240 = arith.constant 2240 : i64
    %wAt2240 = arith.addi %w, %bytes2240 : i64
    func.call @weight_windows(%wAt1984, %wAt2240) : (i64, i64) -> ()
    %bytes9152 = arith.constant 9152 : i64
    %xAt9152 = arith.addi %x, %bytes9152 : i64
    %kAt9152 = arith.addi %k, %bytes9152 : i64
    %dyAt9152 = arith.addi %dy, %bytes9152 : i64
    func.call @grad_inputs3(%xAt9152, %kAt9152, %dyAt9152) : (i64, i64, i64) -> ()
    %bytes2176 = arith.constant 2176 : i64
    %dwBAt2176 = arith.addi %dwB, %bytes2176 : i64
    func.call @pair_grad_lane_2_write(%dwBAt2176) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dwBAt2048 = arith.addi %dwB, %bytes2048 : i64
    func.call @pair_grad_lane_1_write(%dwBAt2048) : (i64) -> ()
    %bytes1920 = arith.constant 1920 : i64
    %dwBAt1920 = arith.addi %dwB, %bytes1920 : i64
    func.call @pair_grad_lane_0_write(%dwBAt1920) : (i64) -> ()
    %dxAt9152 = arith.addi %dx, %bytes9152 : i64
    %dkAt9152 = arith.addi %dk, %bytes9152 : i64
    func.call @gk_store3(%dxAt9152, %dkAt9152) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes960 = arith.constant 960 : i64
    %xAt960 = arith.addi %x, %bytes960 : i64
    %kAt960 = arith.addi %k, %bytes960 : i64
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @grad_inputs3(%xAt960, %kAt960, %dyAt960) : (i64, i64, i64) -> ()
    %dwAt2176 = arith.addi %dw, %bytes2176 : i64
    func.call @pair_grad_lane_2_write(%dwAt2176) : (i64) -> ()
    %dwAt2048 = arith.addi %dw, %bytes2048 : i64
    func.call @pair_grad_lane_1_write(%dwAt2048) : (i64) -> ()
    %dwAt1920 = arith.addi %dw, %bytes1920 : i64
    func.call @pair_grad_lane_0_write(%dwAt1920) : (i64) -> ()
    %dxAt960 = arith.addi %dx, %bytes960 : i64
    %dkAt960 = arith.addi %dk, %bytes960 : i64
    func.call @gk_store3(%dxAt960, %dkAt960) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %wAt1600 = arith.addi %w, %bytes1600 : i64
    %bytes1856 = arith.constant 1856 : i64
    %wAt1856 = arith.addi %w, %bytes1856 : i64
    func.call @weight_windows(%wAt1600, %wAt1856) : (i64, i64) -> ()
    %bytes768 = arith.constant 768 : i64
    %xAt768 = arith.addi %x, %bytes768 : i64
    %kAt768 = arith.addi %k, %bytes768 : i64
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @grad_inputs3(%xAt768, %kAt768, %dyAt768) : (i64, i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %dwAt1792 = arith.addi %dw, %bytes1792 : i64
    func.call @pair_grad_lane_2_write(%dwAt1792) : (i64) -> ()
    %bytes1664 = arith.constant 1664 : i64
    %dwAt1664 = arith.addi %dw, %bytes1664 : i64
    func.call @pair_grad_lane_1_write(%dwAt1664) : (i64) -> ()
    %dwAt1536 = arith.addi %dw, %bytes1536 : i64
    func.call @pair_grad_lane_0_write(%dwAt1536) : (i64) -> ()
    %dxAt768 = arith.addi %dx, %bytes768 : i64
    %dkAt768 = arith.addi %dk, %bytes768 : i64
    func.call @gk_store3(%dxAt768, %dkAt768) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8960 = arith.constant 8960 : i64
    %xAt8960 = arith.addi %x, %bytes8960 : i64
    %kAt8960 = arith.addi %k, %bytes8960 : i64
    %dyAt8960 = arith.addi %dy, %bytes8960 : i64
    func.call @grad_inputs3(%xAt8960, %kAt8960, %dyAt8960) : (i64, i64, i64) -> ()
    %dwBAt1792 = arith.addi %dwB, %bytes1792 : i64
    func.call @pair_grad_lane_2_write(%dwBAt1792) : (i64) -> ()
    %dwBAt1664 = arith.addi %dwB, %bytes1664 : i64
    func.call @pair_grad_lane_1_write(%dwBAt1664) : (i64) -> ()
    %dwBAt1536 = arith.addi %dwB, %bytes1536 : i64
    func.call @pair_grad_lane_0_write(%dwBAt1536) : (i64) -> ()
    %dxAt8960 = arith.addi %dx, %bytes8960 : i64
    %dkAt8960 = arith.addi %dk, %bytes8960 : i64
    func.call @gk_store3(%dxAt8960, %dkAt8960) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %wAt1216 = arith.addi %w, %bytes1216 : i64
    %bytes1472 = arith.constant 1472 : i64
    %wAt1472 = arith.addi %w, %bytes1472 : i64
    func.call @weight_windows(%wAt1216, %wAt1472) : (i64, i64) -> ()
    %bytes8768 = arith.constant 8768 : i64
    %xAt8768 = arith.addi %x, %bytes8768 : i64
    %kAt8768 = arith.addi %k, %bytes8768 : i64
    %dyAt8768 = arith.addi %dy, %bytes8768 : i64
    func.call @grad_inputs3(%xAt8768, %kAt8768, %dyAt8768) : (i64, i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %dwBAt1408 = arith.addi %dwB, %bytes1408 : i64
    func.call @pair_grad_lane_2_write(%dwBAt1408) : (i64) -> ()
    %bytes1280 = arith.constant 1280 : i64
    %dwBAt1280 = arith.addi %dwB, %bytes1280 : i64
    func.call @pair_grad_lane_1_write(%dwBAt1280) : (i64) -> ()
    %dwBAt1152 = arith.addi %dwB, %bytes1152 : i64
    func.call @pair_grad_lane_0_write(%dwBAt1152) : (i64) -> ()
    %dxAt8768 = arith.addi %dx, %bytes8768 : i64
    %dkAt8768 = arith.addi %dk, %bytes8768 : i64
    func.call @gk_store3(%dxAt8768, %dkAt8768) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes576 = arith.constant 576 : i64
    %xAt576 = arith.addi %x, %bytes576 : i64
    %kAt576 = arith.addi %k, %bytes576 : i64
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @grad_inputs3(%xAt576, %kAt576, %dyAt576) : (i64, i64, i64) -> ()
    %dwAt1408 = arith.addi %dw, %bytes1408 : i64
    func.call @pair_grad_lane_2_write(%dwAt1408) : (i64) -> ()
    %dwAt1280 = arith.addi %dw, %bytes1280 : i64
    func.call @pair_grad_lane_1_write(%dwAt1280) : (i64) -> ()
    %dwAt1152 = arith.addi %dw, %bytes1152 : i64
    func.call @pair_grad_lane_0_write(%dwAt1152) : (i64) -> ()
    %dxAt576 = arith.addi %dx, %bytes576 : i64
    %dkAt576 = arith.addi %dk, %bytes576 : i64
    func.call @gk_store3(%dxAt576, %dkAt576) : (i64, i64) -> ()
    %bytes832 = arith.constant 832 : i64
    %wAt832 = arith.addi %w, %bytes832 : i64
    %bytes1088 = arith.constant 1088 : i64
    %wAt1088 = arith.addi %w, %bytes1088 : i64
    func.call @weight_windows(%wAt832, %wAt1088) : (i64, i64) -> ()
    %bytes384 = arith.constant 384 : i64
    %xAt384 = arith.addi %x, %bytes384 : i64
    %kAt384 = arith.addi %k, %bytes384 : i64
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @grad_inputs3(%xAt384, %kAt384, %dyAt384) : (i64, i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %dwAt1024 = arith.addi %dw, %bytes1024 : i64
    func.call @pair_grad_lane_2_write(%dwAt1024) : (i64) -> ()
    %bytes896 = arith.constant 896 : i64
    %dwAt896 = arith.addi %dw, %bytes896 : i64
    func.call @pair_grad_lane_1_write(%dwAt896) : (i64) -> ()
    %dwAt768 = arith.addi %dw, %bytes768 : i64
    func.call @pair_grad_lane_0_write(%dwAt768) : (i64) -> ()
    %dxAt384 = arith.addi %dx, %bytes384 : i64
    %dkAt384 = arith.addi %dk, %bytes384 : i64
    func.call @gk_store3(%dxAt384, %dkAt384) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8576 = arith.constant 8576 : i64
    %xAt8576 = arith.addi %x, %bytes8576 : i64
    %kAt8576 = arith.addi %k, %bytes8576 : i64
    %dyAt8576 = arith.addi %dy, %bytes8576 : i64
    func.call @grad_inputs3(%xAt8576, %kAt8576, %dyAt8576) : (i64, i64, i64) -> ()
    %dwBAt1024 = arith.addi %dwB, %bytes1024 : i64
    func.call @pair_grad_lane_2_write(%dwBAt1024) : (i64) -> ()
    %dwBAt896 = arith.addi %dwB, %bytes896 : i64
    func.call @pair_grad_lane_1_write(%dwBAt896) : (i64) -> ()
    %dwBAt768 = arith.addi %dwB, %bytes768 : i64
    func.call @pair_grad_lane_0_write(%dwBAt768) : (i64) -> ()
    %dxAt8576 = arith.addi %dx, %bytes8576 : i64
    %dkAt8576 = arith.addi %dk, %bytes8576 : i64
    func.call @gk_store3(%dxAt8576, %dkAt8576) : (i64, i64) -> ()
    %bytes448 = arith.constant 448 : i64
    %wAt448 = arith.addi %w, %bytes448 : i64
    %bytes704 = arith.constant 704 : i64
    %wAt704 = arith.addi %w, %bytes704 : i64
    func.call @weight_windows(%wAt448, %wAt704) : (i64, i64) -> ()
    %bytes8384 = arith.constant 8384 : i64
    %xAt8384 = arith.addi %x, %bytes8384 : i64
    %kAt8384 = arith.addi %k, %bytes8384 : i64
    %dyAt8384 = arith.addi %dy, %bytes8384 : i64
    func.call @grad_inputs3(%xAt8384, %kAt8384, %dyAt8384) : (i64, i64, i64) -> ()
    %bytes640 = arith.constant 640 : i64
    %dwBAt640 = arith.addi %dwB, %bytes640 : i64
    func.call @pair_grad_lane_2_write(%dwBAt640) : (i64) -> ()
    %bytes512 = arith.constant 512 : i64
    %dwBAt512 = arith.addi %dwB, %bytes512 : i64
    func.call @pair_grad_lane_1_write(%dwBAt512) : (i64) -> ()
    %dwBAt384 = arith.addi %dwB, %bytes384 : i64
    func.call @pair_grad_lane_0_write(%dwBAt384) : (i64) -> ()
    %dxAt8384 = arith.addi %dx, %bytes8384 : i64
    %dkAt8384 = arith.addi %dk, %bytes8384 : i64
    func.call @gk_store3(%dxAt8384, %dkAt8384) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes192 = arith.constant 192 : i64
    %xAt192 = arith.addi %x, %bytes192 : i64
    %kAt192 = arith.addi %k, %bytes192 : i64
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @grad_inputs3(%xAt192, %kAt192, %dyAt192) : (i64, i64, i64) -> ()
    %dwAt640 = arith.addi %dw, %bytes640 : i64
    func.call @pair_grad_lane_2_write(%dwAt640) : (i64) -> ()
    %dwAt512 = arith.addi %dw, %bytes512 : i64
    func.call @pair_grad_lane_1_write(%dwAt512) : (i64) -> ()
    %dwAt384 = arith.addi %dw, %bytes384 : i64
    func.call @pair_grad_lane_0_write(%dwAt384) : (i64) -> ()
    %dxAt192 = arith.addi %dx, %bytes192 : i64
    %dkAt192 = arith.addi %dk, %bytes192 : i64
    func.call @gk_store3(%dxAt192, %dkAt192) : (i64, i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %wAt64 = arith.addi %w, %bytes64 : i64
    %bytes320 = arith.constant 320 : i64
    %wAt320 = arith.addi %w, %bytes320 : i64
    func.call @weight_windows(%wAt64, %wAt320) : (i64, i64) -> ()
    func.call @grad_inputs3(%x, %k, %dy) : (i64, i64, i64) -> ()
    %bytes256 = arith.constant 256 : i64
    %dwAt256 = arith.addi %dw, %bytes256 : i64
    func.call @pair_grad_lane_2_write(%dwAt256) : (i64) -> ()
    %bytes128 = arith.constant 128 : i64
    %dwAt128 = arith.addi %dw, %bytes128 : i64
    func.call @pair_grad_lane_1_write(%dwAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_write(%dw) : (i64) -> ()
    func.call @gk_store3(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8192 = arith.constant 8192 : i64
    %xAt8192 = arith.addi %x, %bytes8192 : i64
    %kAt8192 = arith.addi %k, %bytes8192 : i64
    %dyAt8192 = arith.addi %dy, %bytes8192 : i64
    func.call @grad_inputs3(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt256 = arith.addi %dwB, %bytes256 : i64
    func.call @pair_grad_lane_2_write(%dwBAt256) : (i64) -> ()
    %dwBAt128 = arith.addi %dwB, %bytes128 : i64
    func.call @pair_grad_lane_1_write(%dwBAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_write(%dwB) : (i64) -> ()
    %dxAt8192 = arith.addi %dx, %bytes8192 : i64
    %dkAt8192 = arith.addi %dk, %bytes8192 : i64
    func.call @gk_store3(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    func.call @weight_pair(%w, %wAt64) : (i64, i64) -> ()
    func.call @grad_inputs1(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt64 = arith.addi %dwB, %bytes64 : i64
    func.call @pair_grad_lane_0_write_edge(%dwB, %dwBAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs1(%x, %k, %dy) : (i64, i64, i64) -> ()
    %dwAt64 = arith.addi %dw, %bytes64 : i64
    func.call @pair_grad_lane_0_write_edge(%dw, %dwAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dx, %dk) : (i64, i64) -> ()
    llvm.return
  }

  // Token A opens a DW block and token B accumulates. Preserve timestep order.
  llvm.func internal @pair_wa(%dy: i64, %x: i64, %k: i64, %w: i64, %dx: i64, %dk: i64, %dw: i64, %dwB: i64, %g: i64, %cx: i64, %ck: i64, %gB: i64, %cxB: i64, %ckB: i64) {
    %cx32 = arith.trunci %cx : i64 to i32
    %cxFP = arith.bitcast %cx32 : i32 to f32
    %g32 = arith.trunci %g : i64 to i32
    %gFP = arith.bitcast %g32 : i32 to f32
    %scaled = arith.mulf %cxFP, %gFP : f32
    %negative = arith.negf %scaled : f32
    %cxB32 = arith.trunci %cxB : i64 to i32
    %cxBFP = arith.bitcast %cxB32 : i32 to f32
    %gB32 = arith.trunci %gB : i64 to i32
    %gBFP = arith.bitcast %gB32 : i32 to f32
    %scaledB = arith.mulf %cxBFP, %gBFP : f32
    %negativeB = arith.negf %scaledB : f32
    %bytes16256 = arith.constant 16256 : i64
    %bytes540016912 = arith.constant 540016912 : i64
    func.call @make_bf_one(%bytes16256, %bytes540016912) : (i64, i64) -> ()
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @make_pair_factors(%cxB, %bytes540016928, %gB, %ckB) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_2_20() : () -> ()
    func.call @mmov_a_m_3_24() : () -> ()
    func.call @make_pair_factors(%cx, %bytes540016928, %g, %ck) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_0_20() : () -> ()
    func.call @mmov_a_m_1_24() : () -> ()
    %bytes3968 = arith.constant 3968 : i64
    %wAt3968 = arith.addi %w, %bytes3968 : i64
    %bytes4032 = arith.constant 4032 : i64
    %wAt4032 = arith.addi %w, %bytes4032 : i64
    func.call @weight_pair(%wAt3968, %wAt4032) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %xAt1984 = arith.addi %x, %bytes1984 : i64
    %kAt1984 = arith.addi %k, %bytes1984 : i64
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @grad_inputs1(%xAt1984, %kAt1984, %dyAt1984) : (i64, i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %dwAt3840 = arith.addi %dw, %bytes3840 : i64
    func.call @pair_grad_lane_0_write(%dwAt3840) : (i64) -> ()
    %dxAt1984 = arith.addi %dx, %bytes1984 : i64
    %dkAt1984 = arith.addi %dk, %bytes1984 : i64
    func.call @gk_store1(%dxAt1984, %dkAt1984) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes10176 = arith.constant 10176 : i64
    %xAt10176 = arith.addi %x, %bytes10176 : i64
    %kAt10176 = arith.addi %k, %bytes10176 : i64
    %dyAt10176 = arith.addi %dy, %bytes10176 : i64
    func.call @grad_inputs1(%xAt10176, %kAt10176, %dyAt10176) : (i64, i64, i64) -> ()
    %dwBAt3840 = arith.addi %dwB, %bytes3840 : i64
    func.call @pair_grad_lane_0_add(%dwBAt3840) : (i64) -> ()
    %dxAt10176 = arith.addi %dx, %bytes10176 : i64
    %dkAt10176 = arith.addi %dk, %bytes10176 : i64
    func.call @gk_store1(%dxAt10176, %dkAt10176) : (i64, i64) -> ()
    %bytes3520 = arith.constant 3520 : i64
    %wAt3520 = arith.addi %w, %bytes3520 : i64
    %bytes3776 = arith.constant 3776 : i64
    %wAt3776 = arith.addi %w, %bytes3776 : i64
    func.call @weight_windows(%wAt3520, %wAt3776) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1728 = arith.constant 1728 : i64
    %xAt1728 = arith.addi %x, %bytes1728 : i64
    %kAt1728 = arith.addi %k, %bytes1728 : i64
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @grad_inputs3(%xAt1728, %kAt1728, %dyAt1728) : (i64, i64, i64) -> ()
    %bytes3712 = arith.constant 3712 : i64
    %dwAt3712 = arith.addi %dw, %bytes3712 : i64
    func.call @pair_grad_lane_2_write(%dwAt3712) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dwAt3584 = arith.addi %dw, %bytes3584 : i64
    func.call @pair_grad_lane_1_write(%dwAt3584) : (i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %dwAt3456 = arith.addi %dw, %bytes3456 : i64
    func.call @pair_grad_lane_0_write(%dwAt3456) : (i64) -> ()
    %dxAt1728 = arith.addi %dx, %bytes1728 : i64
    %dkAt1728 = arith.addi %dk, %bytes1728 : i64
    func.call @gk_store3(%dxAt1728, %dkAt1728) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9920 = arith.constant 9920 : i64
    %xAt9920 = arith.addi %x, %bytes9920 : i64
    %kAt9920 = arith.addi %k, %bytes9920 : i64
    %dyAt9920 = arith.addi %dy, %bytes9920 : i64
    func.call @grad_inputs3(%xAt9920, %kAt9920, %dyAt9920) : (i64, i64, i64) -> ()
    %dwBAt3712 = arith.addi %dwB, %bytes3712 : i64
    func.call @pair_grad_lane_2_add(%dwBAt3712) : (i64) -> ()
    %dwBAt3584 = arith.addi %dwB, %bytes3584 : i64
    func.call @pair_grad_lane_1_add(%dwBAt3584) : (i64) -> ()
    %dwBAt3456 = arith.addi %dwB, %bytes3456 : i64
    func.call @pair_grad_lane_0_add(%dwBAt3456) : (i64) -> ()
    %dxAt9920 = arith.addi %dx, %bytes9920 : i64
    %dkAt9920 = arith.addi %dk, %bytes9920 : i64
    func.call @gk_store3(%dxAt9920, %dkAt9920) : (i64, i64) -> ()
    %bytes3136 = arith.constant 3136 : i64
    %wAt3136 = arith.addi %w, %bytes3136 : i64
    %bytes3392 = arith.constant 3392 : i64
    %wAt3392 = arith.addi %w, %bytes3392 : i64
    func.call @weight_windows(%wAt3136, %wAt3392) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1536 = arith.constant 1536 : i64
    %xAt1536 = arith.addi %x, %bytes1536 : i64
    %kAt1536 = arith.addi %k, %bytes1536 : i64
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @grad_inputs3(%xAt1536, %kAt1536, %dyAt1536) : (i64, i64, i64) -> ()
    %bytes3328 = arith.constant 3328 : i64
    %dwAt3328 = arith.addi %dw, %bytes3328 : i64
    func.call @pair_grad_lane_2_write(%dwAt3328) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dwAt3200 = arith.addi %dw, %bytes3200 : i64
    func.call @pair_grad_lane_1_write(%dwAt3200) : (i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %dwAt3072 = arith.addi %dw, %bytes3072 : i64
    func.call @pair_grad_lane_0_write(%dwAt3072) : (i64) -> ()
    %dxAt1536 = arith.addi %dx, %bytes1536 : i64
    %dkAt1536 = arith.addi %dk, %bytes1536 : i64
    func.call @gk_store3(%dxAt1536, %dkAt1536) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9728 = arith.constant 9728 : i64
    %xAt9728 = arith.addi %x, %bytes9728 : i64
    %kAt9728 = arith.addi %k, %bytes9728 : i64
    %dyAt9728 = arith.addi %dy, %bytes9728 : i64
    func.call @grad_inputs3(%xAt9728, %kAt9728, %dyAt9728) : (i64, i64, i64) -> ()
    %dwBAt3328 = arith.addi %dwB, %bytes3328 : i64
    func.call @pair_grad_lane_2_add(%dwBAt3328) : (i64) -> ()
    %dwBAt3200 = arith.addi %dwB, %bytes3200 : i64
    func.call @pair_grad_lane_1_add(%dwBAt3200) : (i64) -> ()
    %dwBAt3072 = arith.addi %dwB, %bytes3072 : i64
    func.call @pair_grad_lane_0_add(%dwBAt3072) : (i64) -> ()
    %dxAt9728 = arith.addi %dx, %bytes9728 : i64
    %dkAt9728 = arith.addi %dk, %bytes9728 : i64
    func.call @gk_store3(%dxAt9728, %dkAt9728) : (i64, i64) -> ()
    %bytes2752 = arith.constant 2752 : i64
    %wAt2752 = arith.addi %w, %bytes2752 : i64
    %bytes3008 = arith.constant 3008 : i64
    %wAt3008 = arith.addi %w, %bytes3008 : i64
    func.call @weight_windows(%wAt2752, %wAt3008) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1344 = arith.constant 1344 : i64
    %xAt1344 = arith.addi %x, %bytes1344 : i64
    %kAt1344 = arith.addi %k, %bytes1344 : i64
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @grad_inputs3(%xAt1344, %kAt1344, %dyAt1344) : (i64, i64, i64) -> ()
    %bytes2944 = arith.constant 2944 : i64
    %dwAt2944 = arith.addi %dw, %bytes2944 : i64
    func.call @pair_grad_lane_2_write(%dwAt2944) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dwAt2816 = arith.addi %dw, %bytes2816 : i64
    func.call @pair_grad_lane_1_write(%dwAt2816) : (i64) -> ()
    %bytes2688 = arith.constant 2688 : i64
    %dwAt2688 = arith.addi %dw, %bytes2688 : i64
    func.call @pair_grad_lane_0_write(%dwAt2688) : (i64) -> ()
    %dxAt1344 = arith.addi %dx, %bytes1344 : i64
    %dkAt1344 = arith.addi %dk, %bytes1344 : i64
    func.call @gk_store3(%dxAt1344, %dkAt1344) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9536 = arith.constant 9536 : i64
    %xAt9536 = arith.addi %x, %bytes9536 : i64
    %kAt9536 = arith.addi %k, %bytes9536 : i64
    %dyAt9536 = arith.addi %dy, %bytes9536 : i64
    func.call @grad_inputs3(%xAt9536, %kAt9536, %dyAt9536) : (i64, i64, i64) -> ()
    %dwBAt2944 = arith.addi %dwB, %bytes2944 : i64
    func.call @pair_grad_lane_2_add(%dwBAt2944) : (i64) -> ()
    %dwBAt2816 = arith.addi %dwB, %bytes2816 : i64
    func.call @pair_grad_lane_1_add(%dwBAt2816) : (i64) -> ()
    %dwBAt2688 = arith.addi %dwB, %bytes2688 : i64
    func.call @pair_grad_lane_0_add(%dwBAt2688) : (i64) -> ()
    %dxAt9536 = arith.addi %dx, %bytes9536 : i64
    %dkAt9536 = arith.addi %dk, %bytes9536 : i64
    func.call @gk_store3(%dxAt9536, %dkAt9536) : (i64, i64) -> ()
    %bytes2368 = arith.constant 2368 : i64
    %wAt2368 = arith.addi %w, %bytes2368 : i64
    %bytes2624 = arith.constant 2624 : i64
    %wAt2624 = arith.addi %w, %bytes2624 : i64
    func.call @weight_windows(%wAt2368, %wAt2624) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1152 = arith.constant 1152 : i64
    %xAt1152 = arith.addi %x, %bytes1152 : i64
    %kAt1152 = arith.addi %k, %bytes1152 : i64
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @grad_inputs3(%xAt1152, %kAt1152, %dyAt1152) : (i64, i64, i64) -> ()
    %bytes2560 = arith.constant 2560 : i64
    %dwAt2560 = arith.addi %dw, %bytes2560 : i64
    func.call @pair_grad_lane_2_write(%dwAt2560) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dwAt2432 = arith.addi %dw, %bytes2432 : i64
    func.call @pair_grad_lane_1_write(%dwAt2432) : (i64) -> ()
    %bytes2304 = arith.constant 2304 : i64
    %dwAt2304 = arith.addi %dw, %bytes2304 : i64
    func.call @pair_grad_lane_0_write(%dwAt2304) : (i64) -> ()
    %dxAt1152 = arith.addi %dx, %bytes1152 : i64
    %dkAt1152 = arith.addi %dk, %bytes1152 : i64
    func.call @gk_store3(%dxAt1152, %dkAt1152) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9344 = arith.constant 9344 : i64
    %xAt9344 = arith.addi %x, %bytes9344 : i64
    %kAt9344 = arith.addi %k, %bytes9344 : i64
    %dyAt9344 = arith.addi %dy, %bytes9344 : i64
    func.call @grad_inputs3(%xAt9344, %kAt9344, %dyAt9344) : (i64, i64, i64) -> ()
    %dwBAt2560 = arith.addi %dwB, %bytes2560 : i64
    func.call @pair_grad_lane_2_add(%dwBAt2560) : (i64) -> ()
    %dwBAt2432 = arith.addi %dwB, %bytes2432 : i64
    func.call @pair_grad_lane_1_add(%dwBAt2432) : (i64) -> ()
    %dwBAt2304 = arith.addi %dwB, %bytes2304 : i64
    func.call @pair_grad_lane_0_add(%dwBAt2304) : (i64) -> ()
    %dxAt9344 = arith.addi %dx, %bytes9344 : i64
    %dkAt9344 = arith.addi %dk, %bytes9344 : i64
    func.call @gk_store3(%dxAt9344, %dkAt9344) : (i64, i64) -> ()
    %wAt1984 = arith.addi %w, %bytes1984 : i64
    %bytes2240 = arith.constant 2240 : i64
    %wAt2240 = arith.addi %w, %bytes2240 : i64
    func.call @weight_windows(%wAt1984, %wAt2240) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes960 = arith.constant 960 : i64
    %xAt960 = arith.addi %x, %bytes960 : i64
    %kAt960 = arith.addi %k, %bytes960 : i64
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @grad_inputs3(%xAt960, %kAt960, %dyAt960) : (i64, i64, i64) -> ()
    %bytes2176 = arith.constant 2176 : i64
    %dwAt2176 = arith.addi %dw, %bytes2176 : i64
    func.call @pair_grad_lane_2_write(%dwAt2176) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dwAt2048 = arith.addi %dw, %bytes2048 : i64
    func.call @pair_grad_lane_1_write(%dwAt2048) : (i64) -> ()
    %bytes1920 = arith.constant 1920 : i64
    %dwAt1920 = arith.addi %dw, %bytes1920 : i64
    func.call @pair_grad_lane_0_write(%dwAt1920) : (i64) -> ()
    %dxAt960 = arith.addi %dx, %bytes960 : i64
    %dkAt960 = arith.addi %dk, %bytes960 : i64
    func.call @gk_store3(%dxAt960, %dkAt960) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9152 = arith.constant 9152 : i64
    %xAt9152 = arith.addi %x, %bytes9152 : i64
    %kAt9152 = arith.addi %k, %bytes9152 : i64
    %dyAt9152 = arith.addi %dy, %bytes9152 : i64
    func.call @grad_inputs3(%xAt9152, %kAt9152, %dyAt9152) : (i64, i64, i64) -> ()
    %dwBAt2176 = arith.addi %dwB, %bytes2176 : i64
    func.call @pair_grad_lane_2_add(%dwBAt2176) : (i64) -> ()
    %dwBAt2048 = arith.addi %dwB, %bytes2048 : i64
    func.call @pair_grad_lane_1_add(%dwBAt2048) : (i64) -> ()
    %dwBAt1920 = arith.addi %dwB, %bytes1920 : i64
    func.call @pair_grad_lane_0_add(%dwBAt1920) : (i64) -> ()
    %dxAt9152 = arith.addi %dx, %bytes9152 : i64
    %dkAt9152 = arith.addi %dk, %bytes9152 : i64
    func.call @gk_store3(%dxAt9152, %dkAt9152) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %wAt1600 = arith.addi %w, %bytes1600 : i64
    %bytes1856 = arith.constant 1856 : i64
    %wAt1856 = arith.addi %w, %bytes1856 : i64
    func.call @weight_windows(%wAt1600, %wAt1856) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes768 = arith.constant 768 : i64
    %xAt768 = arith.addi %x, %bytes768 : i64
    %kAt768 = arith.addi %k, %bytes768 : i64
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @grad_inputs3(%xAt768, %kAt768, %dyAt768) : (i64, i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %dwAt1792 = arith.addi %dw, %bytes1792 : i64
    func.call @pair_grad_lane_2_write(%dwAt1792) : (i64) -> ()
    %bytes1664 = arith.constant 1664 : i64
    %dwAt1664 = arith.addi %dw, %bytes1664 : i64
    func.call @pair_grad_lane_1_write(%dwAt1664) : (i64) -> ()
    %dwAt1536 = arith.addi %dw, %bytes1536 : i64
    func.call @pair_grad_lane_0_write(%dwAt1536) : (i64) -> ()
    %dxAt768 = arith.addi %dx, %bytes768 : i64
    %dkAt768 = arith.addi %dk, %bytes768 : i64
    func.call @gk_store3(%dxAt768, %dkAt768) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8960 = arith.constant 8960 : i64
    %xAt8960 = arith.addi %x, %bytes8960 : i64
    %kAt8960 = arith.addi %k, %bytes8960 : i64
    %dyAt8960 = arith.addi %dy, %bytes8960 : i64
    func.call @grad_inputs3(%xAt8960, %kAt8960, %dyAt8960) : (i64, i64, i64) -> ()
    %dwBAt1792 = arith.addi %dwB, %bytes1792 : i64
    func.call @pair_grad_lane_2_add(%dwBAt1792) : (i64) -> ()
    %dwBAt1664 = arith.addi %dwB, %bytes1664 : i64
    func.call @pair_grad_lane_1_add(%dwBAt1664) : (i64) -> ()
    %dwBAt1536 = arith.addi %dwB, %bytes1536 : i64
    func.call @pair_grad_lane_0_add(%dwBAt1536) : (i64) -> ()
    %dxAt8960 = arith.addi %dx, %bytes8960 : i64
    %dkAt8960 = arith.addi %dk, %bytes8960 : i64
    func.call @gk_store3(%dxAt8960, %dkAt8960) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %wAt1216 = arith.addi %w, %bytes1216 : i64
    %bytes1472 = arith.constant 1472 : i64
    %wAt1472 = arith.addi %w, %bytes1472 : i64
    func.call @weight_windows(%wAt1216, %wAt1472) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes576 = arith.constant 576 : i64
    %xAt576 = arith.addi %x, %bytes576 : i64
    %kAt576 = arith.addi %k, %bytes576 : i64
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @grad_inputs3(%xAt576, %kAt576, %dyAt576) : (i64, i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %dwAt1408 = arith.addi %dw, %bytes1408 : i64
    func.call @pair_grad_lane_2_write(%dwAt1408) : (i64) -> ()
    %bytes1280 = arith.constant 1280 : i64
    %dwAt1280 = arith.addi %dw, %bytes1280 : i64
    func.call @pair_grad_lane_1_write(%dwAt1280) : (i64) -> ()
    %dwAt1152 = arith.addi %dw, %bytes1152 : i64
    func.call @pair_grad_lane_0_write(%dwAt1152) : (i64) -> ()
    %dxAt576 = arith.addi %dx, %bytes576 : i64
    %dkAt576 = arith.addi %dk, %bytes576 : i64
    func.call @gk_store3(%dxAt576, %dkAt576) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8768 = arith.constant 8768 : i64
    %xAt8768 = arith.addi %x, %bytes8768 : i64
    %kAt8768 = arith.addi %k, %bytes8768 : i64
    %dyAt8768 = arith.addi %dy, %bytes8768 : i64
    func.call @grad_inputs3(%xAt8768, %kAt8768, %dyAt8768) : (i64, i64, i64) -> ()
    %dwBAt1408 = arith.addi %dwB, %bytes1408 : i64
    func.call @pair_grad_lane_2_add(%dwBAt1408) : (i64) -> ()
    %dwBAt1280 = arith.addi %dwB, %bytes1280 : i64
    func.call @pair_grad_lane_1_add(%dwBAt1280) : (i64) -> ()
    %dwBAt1152 = arith.addi %dwB, %bytes1152 : i64
    func.call @pair_grad_lane_0_add(%dwBAt1152) : (i64) -> ()
    %dxAt8768 = arith.addi %dx, %bytes8768 : i64
    %dkAt8768 = arith.addi %dk, %bytes8768 : i64
    func.call @gk_store3(%dxAt8768, %dkAt8768) : (i64, i64) -> ()
    %bytes832 = arith.constant 832 : i64
    %wAt832 = arith.addi %w, %bytes832 : i64
    %bytes1088 = arith.constant 1088 : i64
    %wAt1088 = arith.addi %w, %bytes1088 : i64
    func.call @weight_windows(%wAt832, %wAt1088) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes384 = arith.constant 384 : i64
    %xAt384 = arith.addi %x, %bytes384 : i64
    %kAt384 = arith.addi %k, %bytes384 : i64
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @grad_inputs3(%xAt384, %kAt384, %dyAt384) : (i64, i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %dwAt1024 = arith.addi %dw, %bytes1024 : i64
    func.call @pair_grad_lane_2_write(%dwAt1024) : (i64) -> ()
    %bytes896 = arith.constant 896 : i64
    %dwAt896 = arith.addi %dw, %bytes896 : i64
    func.call @pair_grad_lane_1_write(%dwAt896) : (i64) -> ()
    %dwAt768 = arith.addi %dw, %bytes768 : i64
    func.call @pair_grad_lane_0_write(%dwAt768) : (i64) -> ()
    %dxAt384 = arith.addi %dx, %bytes384 : i64
    %dkAt384 = arith.addi %dk, %bytes384 : i64
    func.call @gk_store3(%dxAt384, %dkAt384) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8576 = arith.constant 8576 : i64
    %xAt8576 = arith.addi %x, %bytes8576 : i64
    %kAt8576 = arith.addi %k, %bytes8576 : i64
    %dyAt8576 = arith.addi %dy, %bytes8576 : i64
    func.call @grad_inputs3(%xAt8576, %kAt8576, %dyAt8576) : (i64, i64, i64) -> ()
    %dwBAt1024 = arith.addi %dwB, %bytes1024 : i64
    func.call @pair_grad_lane_2_add(%dwBAt1024) : (i64) -> ()
    %dwBAt896 = arith.addi %dwB, %bytes896 : i64
    func.call @pair_grad_lane_1_add(%dwBAt896) : (i64) -> ()
    %dwBAt768 = arith.addi %dwB, %bytes768 : i64
    func.call @pair_grad_lane_0_add(%dwBAt768) : (i64) -> ()
    %dxAt8576 = arith.addi %dx, %bytes8576 : i64
    %dkAt8576 = arith.addi %dk, %bytes8576 : i64
    func.call @gk_store3(%dxAt8576, %dkAt8576) : (i64, i64) -> ()
    %bytes448 = arith.constant 448 : i64
    %wAt448 = arith.addi %w, %bytes448 : i64
    %bytes704 = arith.constant 704 : i64
    %wAt704 = arith.addi %w, %bytes704 : i64
    func.call @weight_windows(%wAt448, %wAt704) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes192 = arith.constant 192 : i64
    %xAt192 = arith.addi %x, %bytes192 : i64
    %kAt192 = arith.addi %k, %bytes192 : i64
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @grad_inputs3(%xAt192, %kAt192, %dyAt192) : (i64, i64, i64) -> ()
    %bytes640 = arith.constant 640 : i64
    %dwAt640 = arith.addi %dw, %bytes640 : i64
    func.call @pair_grad_lane_2_write(%dwAt640) : (i64) -> ()
    %bytes512 = arith.constant 512 : i64
    %dwAt512 = arith.addi %dw, %bytes512 : i64
    func.call @pair_grad_lane_1_write(%dwAt512) : (i64) -> ()
    %dwAt384 = arith.addi %dw, %bytes384 : i64
    func.call @pair_grad_lane_0_write(%dwAt384) : (i64) -> ()
    %dxAt192 = arith.addi %dx, %bytes192 : i64
    %dkAt192 = arith.addi %dk, %bytes192 : i64
    func.call @gk_store3(%dxAt192, %dkAt192) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8384 = arith.constant 8384 : i64
    %xAt8384 = arith.addi %x, %bytes8384 : i64
    %kAt8384 = arith.addi %k, %bytes8384 : i64
    %dyAt8384 = arith.addi %dy, %bytes8384 : i64
    func.call @grad_inputs3(%xAt8384, %kAt8384, %dyAt8384) : (i64, i64, i64) -> ()
    %dwBAt640 = arith.addi %dwB, %bytes640 : i64
    func.call @pair_grad_lane_2_add(%dwBAt640) : (i64) -> ()
    %dwBAt512 = arith.addi %dwB, %bytes512 : i64
    func.call @pair_grad_lane_1_add(%dwBAt512) : (i64) -> ()
    %dwBAt384 = arith.addi %dwB, %bytes384 : i64
    func.call @pair_grad_lane_0_add(%dwBAt384) : (i64) -> ()
    %dxAt8384 = arith.addi %dx, %bytes8384 : i64
    %dkAt8384 = arith.addi %dk, %bytes8384 : i64
    func.call @gk_store3(%dxAt8384, %dkAt8384) : (i64, i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %wAt64 = arith.addi %w, %bytes64 : i64
    %bytes320 = arith.constant 320 : i64
    %wAt320 = arith.addi %w, %bytes320 : i64
    func.call @weight_windows(%wAt64, %wAt320) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs3(%x, %k, %dy) : (i64, i64, i64) -> ()
    %bytes256 = arith.constant 256 : i64
    %dwAt256 = arith.addi %dw, %bytes256 : i64
    func.call @pair_grad_lane_2_write(%dwAt256) : (i64) -> ()
    %bytes128 = arith.constant 128 : i64
    %dwAt128 = arith.addi %dw, %bytes128 : i64
    func.call @pair_grad_lane_1_write(%dwAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_write(%dw) : (i64) -> ()
    func.call @gk_store3(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8192 = arith.constant 8192 : i64
    %xAt8192 = arith.addi %x, %bytes8192 : i64
    %kAt8192 = arith.addi %k, %bytes8192 : i64
    %dyAt8192 = arith.addi %dy, %bytes8192 : i64
    func.call @grad_inputs3(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt256 = arith.addi %dwB, %bytes256 : i64
    func.call @pair_grad_lane_2_add(%dwBAt256) : (i64) -> ()
    %dwBAt128 = arith.addi %dwB, %bytes128 : i64
    func.call @pair_grad_lane_1_add(%dwBAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_add(%dwB) : (i64) -> ()
    %dxAt8192 = arith.addi %dx, %bytes8192 : i64
    %dkAt8192 = arith.addi %dk, %bytes8192 : i64
    func.call @gk_store3(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    func.call @weight_pair(%w, %wAt64) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs1(%x, %k, %dy) : (i64, i64, i64) -> ()
    %dwAt64 = arith.addi %dw, %bytes64 : i64
    func.call @pair_grad_lane_0_write_edge(%dw, %dwAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    func.call @grad_inputs1(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt64 = arith.addi %dwB, %bytes64 : i64
    func.call @pair_grad_lane_0_add_edge(%dwB, %dwBAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    llvm.return
  }

  // Token B opens the other DW block at the dynamic split.
  llvm.func internal @pair_aw(%dy: i64, %x: i64, %k: i64, %w: i64, %dx: i64, %dk: i64, %dw: i64, %dwB: i64, %g: i64, %cx: i64, %ck: i64, %gB: i64, %cxB: i64, %ckB: i64) {
    %cx32 = arith.trunci %cx : i64 to i32
    %cxFP = arith.bitcast %cx32 : i32 to f32
    %g32 = arith.trunci %g : i64 to i32
    %gFP = arith.bitcast %g32 : i32 to f32
    %scaled = arith.mulf %cxFP, %gFP : f32
    %negative = arith.negf %scaled : f32
    %cxB32 = arith.trunci %cxB : i64 to i32
    %cxBFP = arith.bitcast %cxB32 : i32 to f32
    %gB32 = arith.trunci %gB : i64 to i32
    %gBFP = arith.bitcast %gB32 : i32 to f32
    %scaledB = arith.mulf %cxBFP, %gBFP : f32
    %negativeB = arith.negf %scaledB : f32
    %bytes16256 = arith.constant 16256 : i64
    %bytes540016912 = arith.constant 540016912 : i64
    func.call @make_bf_one(%bytes16256, %bytes540016912) : (i64, i64) -> ()
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @make_pair_factors(%cxB, %bytes540016928, %gB, %ckB) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_2_20() : () -> ()
    func.call @mmov_a_m_3_24() : () -> ()
    func.call @make_pair_factors(%cx, %bytes540016928, %g, %ck) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_0_20() : () -> ()
    func.call @mmov_a_m_1_24() : () -> ()
    %bytes3968 = arith.constant 3968 : i64
    %wAt3968 = arith.addi %w, %bytes3968 : i64
    %bytes4032 = arith.constant 4032 : i64
    %wAt4032 = arith.addi %w, %bytes4032 : i64
    func.call @weight_pair(%wAt3968, %wAt4032) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %xAt1984 = arith.addi %x, %bytes1984 : i64
    %kAt1984 = arith.addi %k, %bytes1984 : i64
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @grad_inputs1(%xAt1984, %kAt1984, %dyAt1984) : (i64, i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %dwAt3840 = arith.addi %dw, %bytes3840 : i64
    func.call @pair_grad_lane_0_add(%dwAt3840) : (i64) -> ()
    %dxAt1984 = arith.addi %dx, %bytes1984 : i64
    %dkAt1984 = arith.addi %dk, %bytes1984 : i64
    func.call @gk_store1(%dxAt1984, %dkAt1984) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes10176 = arith.constant 10176 : i64
    %xAt10176 = arith.addi %x, %bytes10176 : i64
    %kAt10176 = arith.addi %k, %bytes10176 : i64
    %dyAt10176 = arith.addi %dy, %bytes10176 : i64
    func.call @grad_inputs1(%xAt10176, %kAt10176, %dyAt10176) : (i64, i64, i64) -> ()
    %dwBAt3840 = arith.addi %dwB, %bytes3840 : i64
    func.call @pair_grad_lane_0_write(%dwBAt3840) : (i64) -> ()
    %dxAt10176 = arith.addi %dx, %bytes10176 : i64
    %dkAt10176 = arith.addi %dk, %bytes10176 : i64
    func.call @gk_store1(%dxAt10176, %dkAt10176) : (i64, i64) -> ()
    %bytes3520 = arith.constant 3520 : i64
    %wAt3520 = arith.addi %w, %bytes3520 : i64
    %bytes3776 = arith.constant 3776 : i64
    %wAt3776 = arith.addi %w, %bytes3776 : i64
    func.call @weight_windows(%wAt3520, %wAt3776) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1728 = arith.constant 1728 : i64
    %xAt1728 = arith.addi %x, %bytes1728 : i64
    %kAt1728 = arith.addi %k, %bytes1728 : i64
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @grad_inputs3(%xAt1728, %kAt1728, %dyAt1728) : (i64, i64, i64) -> ()
    %bytes3712 = arith.constant 3712 : i64
    %dwAt3712 = arith.addi %dw, %bytes3712 : i64
    func.call @pair_grad_lane_2_add(%dwAt3712) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dwAt3584 = arith.addi %dw, %bytes3584 : i64
    func.call @pair_grad_lane_1_add(%dwAt3584) : (i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %dwAt3456 = arith.addi %dw, %bytes3456 : i64
    func.call @pair_grad_lane_0_add(%dwAt3456) : (i64) -> ()
    %dxAt1728 = arith.addi %dx, %bytes1728 : i64
    %dkAt1728 = arith.addi %dk, %bytes1728 : i64
    func.call @gk_store3(%dxAt1728, %dkAt1728) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9920 = arith.constant 9920 : i64
    %xAt9920 = arith.addi %x, %bytes9920 : i64
    %kAt9920 = arith.addi %k, %bytes9920 : i64
    %dyAt9920 = arith.addi %dy, %bytes9920 : i64
    func.call @grad_inputs3(%xAt9920, %kAt9920, %dyAt9920) : (i64, i64, i64) -> ()
    %dwBAt3712 = arith.addi %dwB, %bytes3712 : i64
    func.call @pair_grad_lane_2_write(%dwBAt3712) : (i64) -> ()
    %dwBAt3584 = arith.addi %dwB, %bytes3584 : i64
    func.call @pair_grad_lane_1_write(%dwBAt3584) : (i64) -> ()
    %dwBAt3456 = arith.addi %dwB, %bytes3456 : i64
    func.call @pair_grad_lane_0_write(%dwBAt3456) : (i64) -> ()
    %dxAt9920 = arith.addi %dx, %bytes9920 : i64
    %dkAt9920 = arith.addi %dk, %bytes9920 : i64
    func.call @gk_store3(%dxAt9920, %dkAt9920) : (i64, i64) -> ()
    %bytes3136 = arith.constant 3136 : i64
    %wAt3136 = arith.addi %w, %bytes3136 : i64
    %bytes3392 = arith.constant 3392 : i64
    %wAt3392 = arith.addi %w, %bytes3392 : i64
    func.call @weight_windows(%wAt3136, %wAt3392) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1536 = arith.constant 1536 : i64
    %xAt1536 = arith.addi %x, %bytes1536 : i64
    %kAt1536 = arith.addi %k, %bytes1536 : i64
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @grad_inputs3(%xAt1536, %kAt1536, %dyAt1536) : (i64, i64, i64) -> ()
    %bytes3328 = arith.constant 3328 : i64
    %dwAt3328 = arith.addi %dw, %bytes3328 : i64
    func.call @pair_grad_lane_2_add(%dwAt3328) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dwAt3200 = arith.addi %dw, %bytes3200 : i64
    func.call @pair_grad_lane_1_add(%dwAt3200) : (i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %dwAt3072 = arith.addi %dw, %bytes3072 : i64
    func.call @pair_grad_lane_0_add(%dwAt3072) : (i64) -> ()
    %dxAt1536 = arith.addi %dx, %bytes1536 : i64
    %dkAt1536 = arith.addi %dk, %bytes1536 : i64
    func.call @gk_store3(%dxAt1536, %dkAt1536) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9728 = arith.constant 9728 : i64
    %xAt9728 = arith.addi %x, %bytes9728 : i64
    %kAt9728 = arith.addi %k, %bytes9728 : i64
    %dyAt9728 = arith.addi %dy, %bytes9728 : i64
    func.call @grad_inputs3(%xAt9728, %kAt9728, %dyAt9728) : (i64, i64, i64) -> ()
    %dwBAt3328 = arith.addi %dwB, %bytes3328 : i64
    func.call @pair_grad_lane_2_write(%dwBAt3328) : (i64) -> ()
    %dwBAt3200 = arith.addi %dwB, %bytes3200 : i64
    func.call @pair_grad_lane_1_write(%dwBAt3200) : (i64) -> ()
    %dwBAt3072 = arith.addi %dwB, %bytes3072 : i64
    func.call @pair_grad_lane_0_write(%dwBAt3072) : (i64) -> ()
    %dxAt9728 = arith.addi %dx, %bytes9728 : i64
    %dkAt9728 = arith.addi %dk, %bytes9728 : i64
    func.call @gk_store3(%dxAt9728, %dkAt9728) : (i64, i64) -> ()
    %bytes2752 = arith.constant 2752 : i64
    %wAt2752 = arith.addi %w, %bytes2752 : i64
    %bytes3008 = arith.constant 3008 : i64
    %wAt3008 = arith.addi %w, %bytes3008 : i64
    func.call @weight_windows(%wAt2752, %wAt3008) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1344 = arith.constant 1344 : i64
    %xAt1344 = arith.addi %x, %bytes1344 : i64
    %kAt1344 = arith.addi %k, %bytes1344 : i64
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @grad_inputs3(%xAt1344, %kAt1344, %dyAt1344) : (i64, i64, i64) -> ()
    %bytes2944 = arith.constant 2944 : i64
    %dwAt2944 = arith.addi %dw, %bytes2944 : i64
    func.call @pair_grad_lane_2_add(%dwAt2944) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dwAt2816 = arith.addi %dw, %bytes2816 : i64
    func.call @pair_grad_lane_1_add(%dwAt2816) : (i64) -> ()
    %bytes2688 = arith.constant 2688 : i64
    %dwAt2688 = arith.addi %dw, %bytes2688 : i64
    func.call @pair_grad_lane_0_add(%dwAt2688) : (i64) -> ()
    %dxAt1344 = arith.addi %dx, %bytes1344 : i64
    %dkAt1344 = arith.addi %dk, %bytes1344 : i64
    func.call @gk_store3(%dxAt1344, %dkAt1344) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9536 = arith.constant 9536 : i64
    %xAt9536 = arith.addi %x, %bytes9536 : i64
    %kAt9536 = arith.addi %k, %bytes9536 : i64
    %dyAt9536 = arith.addi %dy, %bytes9536 : i64
    func.call @grad_inputs3(%xAt9536, %kAt9536, %dyAt9536) : (i64, i64, i64) -> ()
    %dwBAt2944 = arith.addi %dwB, %bytes2944 : i64
    func.call @pair_grad_lane_2_write(%dwBAt2944) : (i64) -> ()
    %dwBAt2816 = arith.addi %dwB, %bytes2816 : i64
    func.call @pair_grad_lane_1_write(%dwBAt2816) : (i64) -> ()
    %dwBAt2688 = arith.addi %dwB, %bytes2688 : i64
    func.call @pair_grad_lane_0_write(%dwBAt2688) : (i64) -> ()
    %dxAt9536 = arith.addi %dx, %bytes9536 : i64
    %dkAt9536 = arith.addi %dk, %bytes9536 : i64
    func.call @gk_store3(%dxAt9536, %dkAt9536) : (i64, i64) -> ()
    %bytes2368 = arith.constant 2368 : i64
    %wAt2368 = arith.addi %w, %bytes2368 : i64
    %bytes2624 = arith.constant 2624 : i64
    %wAt2624 = arith.addi %w, %bytes2624 : i64
    func.call @weight_windows(%wAt2368, %wAt2624) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1152 = arith.constant 1152 : i64
    %xAt1152 = arith.addi %x, %bytes1152 : i64
    %kAt1152 = arith.addi %k, %bytes1152 : i64
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @grad_inputs3(%xAt1152, %kAt1152, %dyAt1152) : (i64, i64, i64) -> ()
    %bytes2560 = arith.constant 2560 : i64
    %dwAt2560 = arith.addi %dw, %bytes2560 : i64
    func.call @pair_grad_lane_2_add(%dwAt2560) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dwAt2432 = arith.addi %dw, %bytes2432 : i64
    func.call @pair_grad_lane_1_add(%dwAt2432) : (i64) -> ()
    %bytes2304 = arith.constant 2304 : i64
    %dwAt2304 = arith.addi %dw, %bytes2304 : i64
    func.call @pair_grad_lane_0_add(%dwAt2304) : (i64) -> ()
    %dxAt1152 = arith.addi %dx, %bytes1152 : i64
    %dkAt1152 = arith.addi %dk, %bytes1152 : i64
    func.call @gk_store3(%dxAt1152, %dkAt1152) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9344 = arith.constant 9344 : i64
    %xAt9344 = arith.addi %x, %bytes9344 : i64
    %kAt9344 = arith.addi %k, %bytes9344 : i64
    %dyAt9344 = arith.addi %dy, %bytes9344 : i64
    func.call @grad_inputs3(%xAt9344, %kAt9344, %dyAt9344) : (i64, i64, i64) -> ()
    %dwBAt2560 = arith.addi %dwB, %bytes2560 : i64
    func.call @pair_grad_lane_2_write(%dwBAt2560) : (i64) -> ()
    %dwBAt2432 = arith.addi %dwB, %bytes2432 : i64
    func.call @pair_grad_lane_1_write(%dwBAt2432) : (i64) -> ()
    %dwBAt2304 = arith.addi %dwB, %bytes2304 : i64
    func.call @pair_grad_lane_0_write(%dwBAt2304) : (i64) -> ()
    %dxAt9344 = arith.addi %dx, %bytes9344 : i64
    %dkAt9344 = arith.addi %dk, %bytes9344 : i64
    func.call @gk_store3(%dxAt9344, %dkAt9344) : (i64, i64) -> ()
    %wAt1984 = arith.addi %w, %bytes1984 : i64
    %bytes2240 = arith.constant 2240 : i64
    %wAt2240 = arith.addi %w, %bytes2240 : i64
    func.call @weight_windows(%wAt1984, %wAt2240) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes960 = arith.constant 960 : i64
    %xAt960 = arith.addi %x, %bytes960 : i64
    %kAt960 = arith.addi %k, %bytes960 : i64
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @grad_inputs3(%xAt960, %kAt960, %dyAt960) : (i64, i64, i64) -> ()
    %bytes2176 = arith.constant 2176 : i64
    %dwAt2176 = arith.addi %dw, %bytes2176 : i64
    func.call @pair_grad_lane_2_add(%dwAt2176) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dwAt2048 = arith.addi %dw, %bytes2048 : i64
    func.call @pair_grad_lane_1_add(%dwAt2048) : (i64) -> ()
    %bytes1920 = arith.constant 1920 : i64
    %dwAt1920 = arith.addi %dw, %bytes1920 : i64
    func.call @pair_grad_lane_0_add(%dwAt1920) : (i64) -> ()
    %dxAt960 = arith.addi %dx, %bytes960 : i64
    %dkAt960 = arith.addi %dk, %bytes960 : i64
    func.call @gk_store3(%dxAt960, %dkAt960) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9152 = arith.constant 9152 : i64
    %xAt9152 = arith.addi %x, %bytes9152 : i64
    %kAt9152 = arith.addi %k, %bytes9152 : i64
    %dyAt9152 = arith.addi %dy, %bytes9152 : i64
    func.call @grad_inputs3(%xAt9152, %kAt9152, %dyAt9152) : (i64, i64, i64) -> ()
    %dwBAt2176 = arith.addi %dwB, %bytes2176 : i64
    func.call @pair_grad_lane_2_write(%dwBAt2176) : (i64) -> ()
    %dwBAt2048 = arith.addi %dwB, %bytes2048 : i64
    func.call @pair_grad_lane_1_write(%dwBAt2048) : (i64) -> ()
    %dwBAt1920 = arith.addi %dwB, %bytes1920 : i64
    func.call @pair_grad_lane_0_write(%dwBAt1920) : (i64) -> ()
    %dxAt9152 = arith.addi %dx, %bytes9152 : i64
    %dkAt9152 = arith.addi %dk, %bytes9152 : i64
    func.call @gk_store3(%dxAt9152, %dkAt9152) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %wAt1600 = arith.addi %w, %bytes1600 : i64
    %bytes1856 = arith.constant 1856 : i64
    %wAt1856 = arith.addi %w, %bytes1856 : i64
    func.call @weight_windows(%wAt1600, %wAt1856) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes768 = arith.constant 768 : i64
    %xAt768 = arith.addi %x, %bytes768 : i64
    %kAt768 = arith.addi %k, %bytes768 : i64
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @grad_inputs3(%xAt768, %kAt768, %dyAt768) : (i64, i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %dwAt1792 = arith.addi %dw, %bytes1792 : i64
    func.call @pair_grad_lane_2_add(%dwAt1792) : (i64) -> ()
    %bytes1664 = arith.constant 1664 : i64
    %dwAt1664 = arith.addi %dw, %bytes1664 : i64
    func.call @pair_grad_lane_1_add(%dwAt1664) : (i64) -> ()
    %dwAt1536 = arith.addi %dw, %bytes1536 : i64
    func.call @pair_grad_lane_0_add(%dwAt1536) : (i64) -> ()
    %dxAt768 = arith.addi %dx, %bytes768 : i64
    %dkAt768 = arith.addi %dk, %bytes768 : i64
    func.call @gk_store3(%dxAt768, %dkAt768) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8960 = arith.constant 8960 : i64
    %xAt8960 = arith.addi %x, %bytes8960 : i64
    %kAt8960 = arith.addi %k, %bytes8960 : i64
    %dyAt8960 = arith.addi %dy, %bytes8960 : i64
    func.call @grad_inputs3(%xAt8960, %kAt8960, %dyAt8960) : (i64, i64, i64) -> ()
    %dwBAt1792 = arith.addi %dwB, %bytes1792 : i64
    func.call @pair_grad_lane_2_write(%dwBAt1792) : (i64) -> ()
    %dwBAt1664 = arith.addi %dwB, %bytes1664 : i64
    func.call @pair_grad_lane_1_write(%dwBAt1664) : (i64) -> ()
    %dwBAt1536 = arith.addi %dwB, %bytes1536 : i64
    func.call @pair_grad_lane_0_write(%dwBAt1536) : (i64) -> ()
    %dxAt8960 = arith.addi %dx, %bytes8960 : i64
    %dkAt8960 = arith.addi %dk, %bytes8960 : i64
    func.call @gk_store3(%dxAt8960, %dkAt8960) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %wAt1216 = arith.addi %w, %bytes1216 : i64
    %bytes1472 = arith.constant 1472 : i64
    %wAt1472 = arith.addi %w, %bytes1472 : i64
    func.call @weight_windows(%wAt1216, %wAt1472) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes576 = arith.constant 576 : i64
    %xAt576 = arith.addi %x, %bytes576 : i64
    %kAt576 = arith.addi %k, %bytes576 : i64
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @grad_inputs3(%xAt576, %kAt576, %dyAt576) : (i64, i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %dwAt1408 = arith.addi %dw, %bytes1408 : i64
    func.call @pair_grad_lane_2_add(%dwAt1408) : (i64) -> ()
    %bytes1280 = arith.constant 1280 : i64
    %dwAt1280 = arith.addi %dw, %bytes1280 : i64
    func.call @pair_grad_lane_1_add(%dwAt1280) : (i64) -> ()
    %dwAt1152 = arith.addi %dw, %bytes1152 : i64
    func.call @pair_grad_lane_0_add(%dwAt1152) : (i64) -> ()
    %dxAt576 = arith.addi %dx, %bytes576 : i64
    %dkAt576 = arith.addi %dk, %bytes576 : i64
    func.call @gk_store3(%dxAt576, %dkAt576) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8768 = arith.constant 8768 : i64
    %xAt8768 = arith.addi %x, %bytes8768 : i64
    %kAt8768 = arith.addi %k, %bytes8768 : i64
    %dyAt8768 = arith.addi %dy, %bytes8768 : i64
    func.call @grad_inputs3(%xAt8768, %kAt8768, %dyAt8768) : (i64, i64, i64) -> ()
    %dwBAt1408 = arith.addi %dwB, %bytes1408 : i64
    func.call @pair_grad_lane_2_write(%dwBAt1408) : (i64) -> ()
    %dwBAt1280 = arith.addi %dwB, %bytes1280 : i64
    func.call @pair_grad_lane_1_write(%dwBAt1280) : (i64) -> ()
    %dwBAt1152 = arith.addi %dwB, %bytes1152 : i64
    func.call @pair_grad_lane_0_write(%dwBAt1152) : (i64) -> ()
    %dxAt8768 = arith.addi %dx, %bytes8768 : i64
    %dkAt8768 = arith.addi %dk, %bytes8768 : i64
    func.call @gk_store3(%dxAt8768, %dkAt8768) : (i64, i64) -> ()
    %bytes832 = arith.constant 832 : i64
    %wAt832 = arith.addi %w, %bytes832 : i64
    %bytes1088 = arith.constant 1088 : i64
    %wAt1088 = arith.addi %w, %bytes1088 : i64
    func.call @weight_windows(%wAt832, %wAt1088) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes384 = arith.constant 384 : i64
    %xAt384 = arith.addi %x, %bytes384 : i64
    %kAt384 = arith.addi %k, %bytes384 : i64
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @grad_inputs3(%xAt384, %kAt384, %dyAt384) : (i64, i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %dwAt1024 = arith.addi %dw, %bytes1024 : i64
    func.call @pair_grad_lane_2_add(%dwAt1024) : (i64) -> ()
    %bytes896 = arith.constant 896 : i64
    %dwAt896 = arith.addi %dw, %bytes896 : i64
    func.call @pair_grad_lane_1_add(%dwAt896) : (i64) -> ()
    %dwAt768 = arith.addi %dw, %bytes768 : i64
    func.call @pair_grad_lane_0_add(%dwAt768) : (i64) -> ()
    %dxAt384 = arith.addi %dx, %bytes384 : i64
    %dkAt384 = arith.addi %dk, %bytes384 : i64
    func.call @gk_store3(%dxAt384, %dkAt384) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8576 = arith.constant 8576 : i64
    %xAt8576 = arith.addi %x, %bytes8576 : i64
    %kAt8576 = arith.addi %k, %bytes8576 : i64
    %dyAt8576 = arith.addi %dy, %bytes8576 : i64
    func.call @grad_inputs3(%xAt8576, %kAt8576, %dyAt8576) : (i64, i64, i64) -> ()
    %dwBAt1024 = arith.addi %dwB, %bytes1024 : i64
    func.call @pair_grad_lane_2_write(%dwBAt1024) : (i64) -> ()
    %dwBAt896 = arith.addi %dwB, %bytes896 : i64
    func.call @pair_grad_lane_1_write(%dwBAt896) : (i64) -> ()
    %dwBAt768 = arith.addi %dwB, %bytes768 : i64
    func.call @pair_grad_lane_0_write(%dwBAt768) : (i64) -> ()
    %dxAt8576 = arith.addi %dx, %bytes8576 : i64
    %dkAt8576 = arith.addi %dk, %bytes8576 : i64
    func.call @gk_store3(%dxAt8576, %dkAt8576) : (i64, i64) -> ()
    %bytes448 = arith.constant 448 : i64
    %wAt448 = arith.addi %w, %bytes448 : i64
    %bytes704 = arith.constant 704 : i64
    %wAt704 = arith.addi %w, %bytes704 : i64
    func.call @weight_windows(%wAt448, %wAt704) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes192 = arith.constant 192 : i64
    %xAt192 = arith.addi %x, %bytes192 : i64
    %kAt192 = arith.addi %k, %bytes192 : i64
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @grad_inputs3(%xAt192, %kAt192, %dyAt192) : (i64, i64, i64) -> ()
    %bytes640 = arith.constant 640 : i64
    %dwAt640 = arith.addi %dw, %bytes640 : i64
    func.call @pair_grad_lane_2_add(%dwAt640) : (i64) -> ()
    %bytes512 = arith.constant 512 : i64
    %dwAt512 = arith.addi %dw, %bytes512 : i64
    func.call @pair_grad_lane_1_add(%dwAt512) : (i64) -> ()
    %dwAt384 = arith.addi %dw, %bytes384 : i64
    func.call @pair_grad_lane_0_add(%dwAt384) : (i64) -> ()
    %dxAt192 = arith.addi %dx, %bytes192 : i64
    %dkAt192 = arith.addi %dk, %bytes192 : i64
    func.call @gk_store3(%dxAt192, %dkAt192) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8384 = arith.constant 8384 : i64
    %xAt8384 = arith.addi %x, %bytes8384 : i64
    %kAt8384 = arith.addi %k, %bytes8384 : i64
    %dyAt8384 = arith.addi %dy, %bytes8384 : i64
    func.call @grad_inputs3(%xAt8384, %kAt8384, %dyAt8384) : (i64, i64, i64) -> ()
    %dwBAt640 = arith.addi %dwB, %bytes640 : i64
    func.call @pair_grad_lane_2_write(%dwBAt640) : (i64) -> ()
    %dwBAt512 = arith.addi %dwB, %bytes512 : i64
    func.call @pair_grad_lane_1_write(%dwBAt512) : (i64) -> ()
    %dwBAt384 = arith.addi %dwB, %bytes384 : i64
    func.call @pair_grad_lane_0_write(%dwBAt384) : (i64) -> ()
    %dxAt8384 = arith.addi %dx, %bytes8384 : i64
    %dkAt8384 = arith.addi %dk, %bytes8384 : i64
    func.call @gk_store3(%dxAt8384, %dkAt8384) : (i64, i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %wAt64 = arith.addi %w, %bytes64 : i64
    %bytes320 = arith.constant 320 : i64
    %wAt320 = arith.addi %w, %bytes320 : i64
    func.call @weight_windows(%wAt64, %wAt320) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs3(%x, %k, %dy) : (i64, i64, i64) -> ()
    %bytes256 = arith.constant 256 : i64
    %dwAt256 = arith.addi %dw, %bytes256 : i64
    func.call @pair_grad_lane_2_add(%dwAt256) : (i64) -> ()
    %bytes128 = arith.constant 128 : i64
    %dwAt128 = arith.addi %dw, %bytes128 : i64
    func.call @pair_grad_lane_1_add(%dwAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_add(%dw) : (i64) -> ()
    func.call @gk_store3(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8192 = arith.constant 8192 : i64
    %xAt8192 = arith.addi %x, %bytes8192 : i64
    %kAt8192 = arith.addi %k, %bytes8192 : i64
    %dyAt8192 = arith.addi %dy, %bytes8192 : i64
    func.call @grad_inputs3(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt256 = arith.addi %dwB, %bytes256 : i64
    func.call @pair_grad_lane_2_write(%dwBAt256) : (i64) -> ()
    %dwBAt128 = arith.addi %dwB, %bytes128 : i64
    func.call @pair_grad_lane_1_write(%dwBAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_write(%dwB) : (i64) -> ()
    %dxAt8192 = arith.addi %dx, %bytes8192 : i64
    %dkAt8192 = arith.addi %dk, %bytes8192 : i64
    func.call @gk_store3(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    func.call @weight_pair(%w, %wAt64) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs1(%x, %k, %dy) : (i64, i64, i64) -> ()
    %dwAt64 = arith.addi %dw, %bytes64 : i64
    func.call @pair_grad_lane_0_add_edge(%dw, %dwAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    func.call @grad_inputs1(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt64 = arith.addi %dwB, %bytes64 : i64
    func.call @pair_grad_lane_0_write_edge(%dwB, %dwBAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    llvm.return
  }

  // Both tokens accumulate into existing DW blocks, in timestep order.
  llvm.func internal @pair_aa(%dy: i64, %x: i64, %k: i64, %w: i64, %dx: i64, %dk: i64, %dw: i64, %dwB: i64, %g: i64, %cx: i64, %ck: i64, %gB: i64, %cxB: i64, %ckB: i64) {
    %cx32 = arith.trunci %cx : i64 to i32
    %cxFP = arith.bitcast %cx32 : i32 to f32
    %g32 = arith.trunci %g : i64 to i32
    %gFP = arith.bitcast %g32 : i32 to f32
    %scaled = arith.mulf %cxFP, %gFP : f32
    %negative = arith.negf %scaled : f32
    %cxB32 = arith.trunci %cxB : i64 to i32
    %cxBFP = arith.bitcast %cxB32 : i32 to f32
    %gB32 = arith.trunci %gB : i64 to i32
    %gBFP = arith.bitcast %gB32 : i32 to f32
    %scaledB = arith.mulf %cxBFP, %gBFP : f32
    %negativeB = arith.negf %scaledB : f32
    %bytes16256 = arith.constant 16256 : i64
    %bytes540016912 = arith.constant 540016912 : i64
    func.call @make_bf_one(%bytes16256, %bytes540016912) : (i64, i64) -> ()
    %bytes540016928 = arith.constant 540016928 : i64
    func.call @make_pair_factors(%cxB, %bytes540016928, %gB, %ckB) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_2_20() : () -> ()
    func.call @mmov_a_m_3_24() : () -> ()
    func.call @make_pair_factors(%cx, %bytes540016928, %g, %ck) : (i64, i64, i64, i64) -> ()
    func.call @mmov_a_m_0_20() : () -> ()
    func.call @mmov_a_m_1_24() : () -> ()
    %bytes3968 = arith.constant 3968 : i64
    %wAt3968 = arith.addi %w, %bytes3968 : i64
    %bytes4032 = arith.constant 4032 : i64
    %wAt4032 = arith.addi %w, %bytes4032 : i64
    func.call @weight_pair(%wAt3968, %wAt4032) : (i64, i64) -> ()
    %bytes1984 = arith.constant 1984 : i64
    %xAt1984 = arith.addi %x, %bytes1984 : i64
    %kAt1984 = arith.addi %k, %bytes1984 : i64
    %dyAt1984 = arith.addi %dy, %bytes1984 : i64
    func.call @grad_inputs1(%xAt1984, %kAt1984, %dyAt1984) : (i64, i64, i64) -> ()
    %bytes3840 = arith.constant 3840 : i64
    %dwAt3840 = arith.addi %dw, %bytes3840 : i64
    func.call @pair_grad_lane_0_add(%dwAt3840) : (i64) -> ()
    %dxAt1984 = arith.addi %dx, %bytes1984 : i64
    %dkAt1984 = arith.addi %dk, %bytes1984 : i64
    func.call @gk_store1(%dxAt1984, %dkAt1984) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes10176 = arith.constant 10176 : i64
    %xAt10176 = arith.addi %x, %bytes10176 : i64
    %kAt10176 = arith.addi %k, %bytes10176 : i64
    %dyAt10176 = arith.addi %dy, %bytes10176 : i64
    func.call @grad_inputs1(%xAt10176, %kAt10176, %dyAt10176) : (i64, i64, i64) -> ()
    %dwBAt3840 = arith.addi %dwB, %bytes3840 : i64
    func.call @pair_grad_lane_0_add(%dwBAt3840) : (i64) -> ()
    %dxAt10176 = arith.addi %dx, %bytes10176 : i64
    %dkAt10176 = arith.addi %dk, %bytes10176 : i64
    func.call @gk_store1(%dxAt10176, %dkAt10176) : (i64, i64) -> ()
    %bytes3520 = arith.constant 3520 : i64
    %wAt3520 = arith.addi %w, %bytes3520 : i64
    %bytes3776 = arith.constant 3776 : i64
    %wAt3776 = arith.addi %w, %bytes3776 : i64
    func.call @weight_windows(%wAt3520, %wAt3776) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1728 = arith.constant 1728 : i64
    %xAt1728 = arith.addi %x, %bytes1728 : i64
    %kAt1728 = arith.addi %k, %bytes1728 : i64
    %dyAt1728 = arith.addi %dy, %bytes1728 : i64
    func.call @grad_inputs3(%xAt1728, %kAt1728, %dyAt1728) : (i64, i64, i64) -> ()
    %bytes3712 = arith.constant 3712 : i64
    %dwAt3712 = arith.addi %dw, %bytes3712 : i64
    func.call @pair_grad_lane_2_add(%dwAt3712) : (i64) -> ()
    %bytes3584 = arith.constant 3584 : i64
    %dwAt3584 = arith.addi %dw, %bytes3584 : i64
    func.call @pair_grad_lane_1_add(%dwAt3584) : (i64) -> ()
    %bytes3456 = arith.constant 3456 : i64
    %dwAt3456 = arith.addi %dw, %bytes3456 : i64
    func.call @pair_grad_lane_0_add(%dwAt3456) : (i64) -> ()
    %dxAt1728 = arith.addi %dx, %bytes1728 : i64
    %dkAt1728 = arith.addi %dk, %bytes1728 : i64
    func.call @gk_store3(%dxAt1728, %dkAt1728) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9920 = arith.constant 9920 : i64
    %xAt9920 = arith.addi %x, %bytes9920 : i64
    %kAt9920 = arith.addi %k, %bytes9920 : i64
    %dyAt9920 = arith.addi %dy, %bytes9920 : i64
    func.call @grad_inputs3(%xAt9920, %kAt9920, %dyAt9920) : (i64, i64, i64) -> ()
    %dwBAt3712 = arith.addi %dwB, %bytes3712 : i64
    func.call @pair_grad_lane_2_add(%dwBAt3712) : (i64) -> ()
    %dwBAt3584 = arith.addi %dwB, %bytes3584 : i64
    func.call @pair_grad_lane_1_add(%dwBAt3584) : (i64) -> ()
    %dwBAt3456 = arith.addi %dwB, %bytes3456 : i64
    func.call @pair_grad_lane_0_add(%dwBAt3456) : (i64) -> ()
    %dxAt9920 = arith.addi %dx, %bytes9920 : i64
    %dkAt9920 = arith.addi %dk, %bytes9920 : i64
    func.call @gk_store3(%dxAt9920, %dkAt9920) : (i64, i64) -> ()
    %bytes3136 = arith.constant 3136 : i64
    %wAt3136 = arith.addi %w, %bytes3136 : i64
    %bytes3392 = arith.constant 3392 : i64
    %wAt3392 = arith.addi %w, %bytes3392 : i64
    func.call @weight_windows(%wAt3136, %wAt3392) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1536 = arith.constant 1536 : i64
    %xAt1536 = arith.addi %x, %bytes1536 : i64
    %kAt1536 = arith.addi %k, %bytes1536 : i64
    %dyAt1536 = arith.addi %dy, %bytes1536 : i64
    func.call @grad_inputs3(%xAt1536, %kAt1536, %dyAt1536) : (i64, i64, i64) -> ()
    %bytes3328 = arith.constant 3328 : i64
    %dwAt3328 = arith.addi %dw, %bytes3328 : i64
    func.call @pair_grad_lane_2_add(%dwAt3328) : (i64) -> ()
    %bytes3200 = arith.constant 3200 : i64
    %dwAt3200 = arith.addi %dw, %bytes3200 : i64
    func.call @pair_grad_lane_1_add(%dwAt3200) : (i64) -> ()
    %bytes3072 = arith.constant 3072 : i64
    %dwAt3072 = arith.addi %dw, %bytes3072 : i64
    func.call @pair_grad_lane_0_add(%dwAt3072) : (i64) -> ()
    %dxAt1536 = arith.addi %dx, %bytes1536 : i64
    %dkAt1536 = arith.addi %dk, %bytes1536 : i64
    func.call @gk_store3(%dxAt1536, %dkAt1536) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9728 = arith.constant 9728 : i64
    %xAt9728 = arith.addi %x, %bytes9728 : i64
    %kAt9728 = arith.addi %k, %bytes9728 : i64
    %dyAt9728 = arith.addi %dy, %bytes9728 : i64
    func.call @grad_inputs3(%xAt9728, %kAt9728, %dyAt9728) : (i64, i64, i64) -> ()
    %dwBAt3328 = arith.addi %dwB, %bytes3328 : i64
    func.call @pair_grad_lane_2_add(%dwBAt3328) : (i64) -> ()
    %dwBAt3200 = arith.addi %dwB, %bytes3200 : i64
    func.call @pair_grad_lane_1_add(%dwBAt3200) : (i64) -> ()
    %dwBAt3072 = arith.addi %dwB, %bytes3072 : i64
    func.call @pair_grad_lane_0_add(%dwBAt3072) : (i64) -> ()
    %dxAt9728 = arith.addi %dx, %bytes9728 : i64
    %dkAt9728 = arith.addi %dk, %bytes9728 : i64
    func.call @gk_store3(%dxAt9728, %dkAt9728) : (i64, i64) -> ()
    %bytes2752 = arith.constant 2752 : i64
    %wAt2752 = arith.addi %w, %bytes2752 : i64
    %bytes3008 = arith.constant 3008 : i64
    %wAt3008 = arith.addi %w, %bytes3008 : i64
    func.call @weight_windows(%wAt2752, %wAt3008) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1344 = arith.constant 1344 : i64
    %xAt1344 = arith.addi %x, %bytes1344 : i64
    %kAt1344 = arith.addi %k, %bytes1344 : i64
    %dyAt1344 = arith.addi %dy, %bytes1344 : i64
    func.call @grad_inputs3(%xAt1344, %kAt1344, %dyAt1344) : (i64, i64, i64) -> ()
    %bytes2944 = arith.constant 2944 : i64
    %dwAt2944 = arith.addi %dw, %bytes2944 : i64
    func.call @pair_grad_lane_2_add(%dwAt2944) : (i64) -> ()
    %bytes2816 = arith.constant 2816 : i64
    %dwAt2816 = arith.addi %dw, %bytes2816 : i64
    func.call @pair_grad_lane_1_add(%dwAt2816) : (i64) -> ()
    %bytes2688 = arith.constant 2688 : i64
    %dwAt2688 = arith.addi %dw, %bytes2688 : i64
    func.call @pair_grad_lane_0_add(%dwAt2688) : (i64) -> ()
    %dxAt1344 = arith.addi %dx, %bytes1344 : i64
    %dkAt1344 = arith.addi %dk, %bytes1344 : i64
    func.call @gk_store3(%dxAt1344, %dkAt1344) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9536 = arith.constant 9536 : i64
    %xAt9536 = arith.addi %x, %bytes9536 : i64
    %kAt9536 = arith.addi %k, %bytes9536 : i64
    %dyAt9536 = arith.addi %dy, %bytes9536 : i64
    func.call @grad_inputs3(%xAt9536, %kAt9536, %dyAt9536) : (i64, i64, i64) -> ()
    %dwBAt2944 = arith.addi %dwB, %bytes2944 : i64
    func.call @pair_grad_lane_2_add(%dwBAt2944) : (i64) -> ()
    %dwBAt2816 = arith.addi %dwB, %bytes2816 : i64
    func.call @pair_grad_lane_1_add(%dwBAt2816) : (i64) -> ()
    %dwBAt2688 = arith.addi %dwB, %bytes2688 : i64
    func.call @pair_grad_lane_0_add(%dwBAt2688) : (i64) -> ()
    %dxAt9536 = arith.addi %dx, %bytes9536 : i64
    %dkAt9536 = arith.addi %dk, %bytes9536 : i64
    func.call @gk_store3(%dxAt9536, %dkAt9536) : (i64, i64) -> ()
    %bytes2368 = arith.constant 2368 : i64
    %wAt2368 = arith.addi %w, %bytes2368 : i64
    %bytes2624 = arith.constant 2624 : i64
    %wAt2624 = arith.addi %w, %bytes2624 : i64
    func.call @weight_windows(%wAt2368, %wAt2624) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes1152 = arith.constant 1152 : i64
    %xAt1152 = arith.addi %x, %bytes1152 : i64
    %kAt1152 = arith.addi %k, %bytes1152 : i64
    %dyAt1152 = arith.addi %dy, %bytes1152 : i64
    func.call @grad_inputs3(%xAt1152, %kAt1152, %dyAt1152) : (i64, i64, i64) -> ()
    %bytes2560 = arith.constant 2560 : i64
    %dwAt2560 = arith.addi %dw, %bytes2560 : i64
    func.call @pair_grad_lane_2_add(%dwAt2560) : (i64) -> ()
    %bytes2432 = arith.constant 2432 : i64
    %dwAt2432 = arith.addi %dw, %bytes2432 : i64
    func.call @pair_grad_lane_1_add(%dwAt2432) : (i64) -> ()
    %bytes2304 = arith.constant 2304 : i64
    %dwAt2304 = arith.addi %dw, %bytes2304 : i64
    func.call @pair_grad_lane_0_add(%dwAt2304) : (i64) -> ()
    %dxAt1152 = arith.addi %dx, %bytes1152 : i64
    %dkAt1152 = arith.addi %dk, %bytes1152 : i64
    func.call @gk_store3(%dxAt1152, %dkAt1152) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9344 = arith.constant 9344 : i64
    %xAt9344 = arith.addi %x, %bytes9344 : i64
    %kAt9344 = arith.addi %k, %bytes9344 : i64
    %dyAt9344 = arith.addi %dy, %bytes9344 : i64
    func.call @grad_inputs3(%xAt9344, %kAt9344, %dyAt9344) : (i64, i64, i64) -> ()
    %dwBAt2560 = arith.addi %dwB, %bytes2560 : i64
    func.call @pair_grad_lane_2_add(%dwBAt2560) : (i64) -> ()
    %dwBAt2432 = arith.addi %dwB, %bytes2432 : i64
    func.call @pair_grad_lane_1_add(%dwBAt2432) : (i64) -> ()
    %dwBAt2304 = arith.addi %dwB, %bytes2304 : i64
    func.call @pair_grad_lane_0_add(%dwBAt2304) : (i64) -> ()
    %dxAt9344 = arith.addi %dx, %bytes9344 : i64
    %dkAt9344 = arith.addi %dk, %bytes9344 : i64
    func.call @gk_store3(%dxAt9344, %dkAt9344) : (i64, i64) -> ()
    %wAt1984 = arith.addi %w, %bytes1984 : i64
    %bytes2240 = arith.constant 2240 : i64
    %wAt2240 = arith.addi %w, %bytes2240 : i64
    func.call @weight_windows(%wAt1984, %wAt2240) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes960 = arith.constant 960 : i64
    %xAt960 = arith.addi %x, %bytes960 : i64
    %kAt960 = arith.addi %k, %bytes960 : i64
    %dyAt960 = arith.addi %dy, %bytes960 : i64
    func.call @grad_inputs3(%xAt960, %kAt960, %dyAt960) : (i64, i64, i64) -> ()
    %bytes2176 = arith.constant 2176 : i64
    %dwAt2176 = arith.addi %dw, %bytes2176 : i64
    func.call @pair_grad_lane_2_add(%dwAt2176) : (i64) -> ()
    %bytes2048 = arith.constant 2048 : i64
    %dwAt2048 = arith.addi %dw, %bytes2048 : i64
    func.call @pair_grad_lane_1_add(%dwAt2048) : (i64) -> ()
    %bytes1920 = arith.constant 1920 : i64
    %dwAt1920 = arith.addi %dw, %bytes1920 : i64
    func.call @pair_grad_lane_0_add(%dwAt1920) : (i64) -> ()
    %dxAt960 = arith.addi %dx, %bytes960 : i64
    %dkAt960 = arith.addi %dk, %bytes960 : i64
    func.call @gk_store3(%dxAt960, %dkAt960) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes9152 = arith.constant 9152 : i64
    %xAt9152 = arith.addi %x, %bytes9152 : i64
    %kAt9152 = arith.addi %k, %bytes9152 : i64
    %dyAt9152 = arith.addi %dy, %bytes9152 : i64
    func.call @grad_inputs3(%xAt9152, %kAt9152, %dyAt9152) : (i64, i64, i64) -> ()
    %dwBAt2176 = arith.addi %dwB, %bytes2176 : i64
    func.call @pair_grad_lane_2_add(%dwBAt2176) : (i64) -> ()
    %dwBAt2048 = arith.addi %dwB, %bytes2048 : i64
    func.call @pair_grad_lane_1_add(%dwBAt2048) : (i64) -> ()
    %dwBAt1920 = arith.addi %dwB, %bytes1920 : i64
    func.call @pair_grad_lane_0_add(%dwBAt1920) : (i64) -> ()
    %dxAt9152 = arith.addi %dx, %bytes9152 : i64
    %dkAt9152 = arith.addi %dk, %bytes9152 : i64
    func.call @gk_store3(%dxAt9152, %dkAt9152) : (i64, i64) -> ()
    %bytes1600 = arith.constant 1600 : i64
    %wAt1600 = arith.addi %w, %bytes1600 : i64
    %bytes1856 = arith.constant 1856 : i64
    %wAt1856 = arith.addi %w, %bytes1856 : i64
    func.call @weight_windows(%wAt1600, %wAt1856) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes768 = arith.constant 768 : i64
    %xAt768 = arith.addi %x, %bytes768 : i64
    %kAt768 = arith.addi %k, %bytes768 : i64
    %dyAt768 = arith.addi %dy, %bytes768 : i64
    func.call @grad_inputs3(%xAt768, %kAt768, %dyAt768) : (i64, i64, i64) -> ()
    %bytes1792 = arith.constant 1792 : i64
    %dwAt1792 = arith.addi %dw, %bytes1792 : i64
    func.call @pair_grad_lane_2_add(%dwAt1792) : (i64) -> ()
    %bytes1664 = arith.constant 1664 : i64
    %dwAt1664 = arith.addi %dw, %bytes1664 : i64
    func.call @pair_grad_lane_1_add(%dwAt1664) : (i64) -> ()
    %dwAt1536 = arith.addi %dw, %bytes1536 : i64
    func.call @pair_grad_lane_0_add(%dwAt1536) : (i64) -> ()
    %dxAt768 = arith.addi %dx, %bytes768 : i64
    %dkAt768 = arith.addi %dk, %bytes768 : i64
    func.call @gk_store3(%dxAt768, %dkAt768) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8960 = arith.constant 8960 : i64
    %xAt8960 = arith.addi %x, %bytes8960 : i64
    %kAt8960 = arith.addi %k, %bytes8960 : i64
    %dyAt8960 = arith.addi %dy, %bytes8960 : i64
    func.call @grad_inputs3(%xAt8960, %kAt8960, %dyAt8960) : (i64, i64, i64) -> ()
    %dwBAt1792 = arith.addi %dwB, %bytes1792 : i64
    func.call @pair_grad_lane_2_add(%dwBAt1792) : (i64) -> ()
    %dwBAt1664 = arith.addi %dwB, %bytes1664 : i64
    func.call @pair_grad_lane_1_add(%dwBAt1664) : (i64) -> ()
    %dwBAt1536 = arith.addi %dwB, %bytes1536 : i64
    func.call @pair_grad_lane_0_add(%dwBAt1536) : (i64) -> ()
    %dxAt8960 = arith.addi %dx, %bytes8960 : i64
    %dkAt8960 = arith.addi %dk, %bytes8960 : i64
    func.call @gk_store3(%dxAt8960, %dkAt8960) : (i64, i64) -> ()
    %bytes1216 = arith.constant 1216 : i64
    %wAt1216 = arith.addi %w, %bytes1216 : i64
    %bytes1472 = arith.constant 1472 : i64
    %wAt1472 = arith.addi %w, %bytes1472 : i64
    func.call @weight_windows(%wAt1216, %wAt1472) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes576 = arith.constant 576 : i64
    %xAt576 = arith.addi %x, %bytes576 : i64
    %kAt576 = arith.addi %k, %bytes576 : i64
    %dyAt576 = arith.addi %dy, %bytes576 : i64
    func.call @grad_inputs3(%xAt576, %kAt576, %dyAt576) : (i64, i64, i64) -> ()
    %bytes1408 = arith.constant 1408 : i64
    %dwAt1408 = arith.addi %dw, %bytes1408 : i64
    func.call @pair_grad_lane_2_add(%dwAt1408) : (i64) -> ()
    %bytes1280 = arith.constant 1280 : i64
    %dwAt1280 = arith.addi %dw, %bytes1280 : i64
    func.call @pair_grad_lane_1_add(%dwAt1280) : (i64) -> ()
    %dwAt1152 = arith.addi %dw, %bytes1152 : i64
    func.call @pair_grad_lane_0_add(%dwAt1152) : (i64) -> ()
    %dxAt576 = arith.addi %dx, %bytes576 : i64
    %dkAt576 = arith.addi %dk, %bytes576 : i64
    func.call @gk_store3(%dxAt576, %dkAt576) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8768 = arith.constant 8768 : i64
    %xAt8768 = arith.addi %x, %bytes8768 : i64
    %kAt8768 = arith.addi %k, %bytes8768 : i64
    %dyAt8768 = arith.addi %dy, %bytes8768 : i64
    func.call @grad_inputs3(%xAt8768, %kAt8768, %dyAt8768) : (i64, i64, i64) -> ()
    %dwBAt1408 = arith.addi %dwB, %bytes1408 : i64
    func.call @pair_grad_lane_2_add(%dwBAt1408) : (i64) -> ()
    %dwBAt1280 = arith.addi %dwB, %bytes1280 : i64
    func.call @pair_grad_lane_1_add(%dwBAt1280) : (i64) -> ()
    %dwBAt1152 = arith.addi %dwB, %bytes1152 : i64
    func.call @pair_grad_lane_0_add(%dwBAt1152) : (i64) -> ()
    %dxAt8768 = arith.addi %dx, %bytes8768 : i64
    %dkAt8768 = arith.addi %dk, %bytes8768 : i64
    func.call @gk_store3(%dxAt8768, %dkAt8768) : (i64, i64) -> ()
    %bytes832 = arith.constant 832 : i64
    %wAt832 = arith.addi %w, %bytes832 : i64
    %bytes1088 = arith.constant 1088 : i64
    %wAt1088 = arith.addi %w, %bytes1088 : i64
    func.call @weight_windows(%wAt832, %wAt1088) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes384 = arith.constant 384 : i64
    %xAt384 = arith.addi %x, %bytes384 : i64
    %kAt384 = arith.addi %k, %bytes384 : i64
    %dyAt384 = arith.addi %dy, %bytes384 : i64
    func.call @grad_inputs3(%xAt384, %kAt384, %dyAt384) : (i64, i64, i64) -> ()
    %bytes1024 = arith.constant 1024 : i64
    %dwAt1024 = arith.addi %dw, %bytes1024 : i64
    func.call @pair_grad_lane_2_add(%dwAt1024) : (i64) -> ()
    %bytes896 = arith.constant 896 : i64
    %dwAt896 = arith.addi %dw, %bytes896 : i64
    func.call @pair_grad_lane_1_add(%dwAt896) : (i64) -> ()
    %dwAt768 = arith.addi %dw, %bytes768 : i64
    func.call @pair_grad_lane_0_add(%dwAt768) : (i64) -> ()
    %dxAt384 = arith.addi %dx, %bytes384 : i64
    %dkAt384 = arith.addi %dk, %bytes384 : i64
    func.call @gk_store3(%dxAt384, %dkAt384) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8576 = arith.constant 8576 : i64
    %xAt8576 = arith.addi %x, %bytes8576 : i64
    %kAt8576 = arith.addi %k, %bytes8576 : i64
    %dyAt8576 = arith.addi %dy, %bytes8576 : i64
    func.call @grad_inputs3(%xAt8576, %kAt8576, %dyAt8576) : (i64, i64, i64) -> ()
    %dwBAt1024 = arith.addi %dwB, %bytes1024 : i64
    func.call @pair_grad_lane_2_add(%dwBAt1024) : (i64) -> ()
    %dwBAt896 = arith.addi %dwB, %bytes896 : i64
    func.call @pair_grad_lane_1_add(%dwBAt896) : (i64) -> ()
    %dwBAt768 = arith.addi %dwB, %bytes768 : i64
    func.call @pair_grad_lane_0_add(%dwBAt768) : (i64) -> ()
    %dxAt8576 = arith.addi %dx, %bytes8576 : i64
    %dkAt8576 = arith.addi %dk, %bytes8576 : i64
    func.call @gk_store3(%dxAt8576, %dkAt8576) : (i64, i64) -> ()
    %bytes448 = arith.constant 448 : i64
    %wAt448 = arith.addi %w, %bytes448 : i64
    %bytes704 = arith.constant 704 : i64
    %wAt704 = arith.addi %w, %bytes704 : i64
    func.call @weight_windows(%wAt448, %wAt704) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    %bytes192 = arith.constant 192 : i64
    %xAt192 = arith.addi %x, %bytes192 : i64
    %kAt192 = arith.addi %k, %bytes192 : i64
    %dyAt192 = arith.addi %dy, %bytes192 : i64
    func.call @grad_inputs3(%xAt192, %kAt192, %dyAt192) : (i64, i64, i64) -> ()
    %bytes640 = arith.constant 640 : i64
    %dwAt640 = arith.addi %dw, %bytes640 : i64
    func.call @pair_grad_lane_2_add(%dwAt640) : (i64) -> ()
    %bytes512 = arith.constant 512 : i64
    %dwAt512 = arith.addi %dw, %bytes512 : i64
    func.call @pair_grad_lane_1_add(%dwAt512) : (i64) -> ()
    %dwAt384 = arith.addi %dw, %bytes384 : i64
    func.call @pair_grad_lane_0_add(%dwAt384) : (i64) -> ()
    %dxAt192 = arith.addi %dx, %bytes192 : i64
    %dkAt192 = arith.addi %dk, %bytes192 : i64
    func.call @gk_store3(%dxAt192, %dkAt192) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8384 = arith.constant 8384 : i64
    %xAt8384 = arith.addi %x, %bytes8384 : i64
    %kAt8384 = arith.addi %k, %bytes8384 : i64
    %dyAt8384 = arith.addi %dy, %bytes8384 : i64
    func.call @grad_inputs3(%xAt8384, %kAt8384, %dyAt8384) : (i64, i64, i64) -> ()
    %dwBAt640 = arith.addi %dwB, %bytes640 : i64
    func.call @pair_grad_lane_2_add(%dwBAt640) : (i64) -> ()
    %dwBAt512 = arith.addi %dwB, %bytes512 : i64
    func.call @pair_grad_lane_1_add(%dwBAt512) : (i64) -> ()
    %dwBAt384 = arith.addi %dwB, %bytes384 : i64
    func.call @pair_grad_lane_0_add(%dwBAt384) : (i64) -> ()
    %dxAt8384 = arith.addi %dx, %bytes8384 : i64
    %dkAt8384 = arith.addi %dk, %bytes8384 : i64
    func.call @gk_store3(%dxAt8384, %dkAt8384) : (i64, i64) -> ()
    %bytes64 = arith.constant 64 : i64
    %wAt64 = arith.addi %w, %bytes64 : i64
    %bytes320 = arith.constant 320 : i64
    %wAt320 = arith.addi %w, %bytes320 : i64
    func.call @weight_windows(%wAt64, %wAt320) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs3(%x, %k, %dy) : (i64, i64, i64) -> ()
    %bytes256 = arith.constant 256 : i64
    %dwAt256 = arith.addi %dw, %bytes256 : i64
    func.call @pair_grad_lane_2_add(%dwAt256) : (i64) -> ()
    %bytes128 = arith.constant 128 : i64
    %dwAt128 = arith.addi %dw, %bytes128 : i64
    func.call @pair_grad_lane_1_add(%dwAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_add(%dw) : (i64) -> ()
    func.call @gk_store3(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    %bytes8192 = arith.constant 8192 : i64
    %xAt8192 = arith.addi %x, %bytes8192 : i64
    %kAt8192 = arith.addi %k, %bytes8192 : i64
    %dyAt8192 = arith.addi %dy, %bytes8192 : i64
    func.call @grad_inputs3(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt256 = arith.addi %dwB, %bytes256 : i64
    func.call @pair_grad_lane_2_add(%dwBAt256) : (i64) -> ()
    %dwBAt128 = arith.addi %dwB, %bytes128 : i64
    func.call @pair_grad_lane_1_add(%dwBAt128) : (i64) -> ()
    func.call @pair_grad_lane_0_add(%dwB) : (i64) -> ()
    %dxAt8192 = arith.addi %dx, %bytes8192 : i64
    %dkAt8192 = arith.addi %dk, %bytes8192 : i64
    func.call @gk_store3(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    func.call @weight_pair(%w, %wAt64) : (i64, i64) -> ()
    func.call @mmov_m_a_0_20() : () -> ()
    func.call @mmov_m_a_1_24() : () -> ()
    func.call @grad_inputs1(%x, %k, %dy) : (i64, i64, i64) -> ()
    %dwAt64 = arith.addi %dw, %bytes64 : i64
    func.call @pair_grad_lane_0_add_edge(%dw, %dwAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dx, %dk) : (i64, i64) -> ()
    func.call @mmov_m_a_2_20() : () -> ()
    func.call @mmov_m_a_3_24() : () -> ()
    func.call @grad_inputs1(%xAt8192, %kAt8192, %dyAt8192) : (i64, i64, i64) -> ()
    %dwBAt64 = arith.addi %dwB, %bytes64 : i64
    func.call @pair_grad_lane_0_add_edge(%dwB, %dwBAt64) : (i64, i64) -> ()
    func.call @gk_store1(%dxAt8192, %dkAt8192) : (i64, i64) -> ()
    llvm.return
  }

  func.func private @head_factors(%sg: f32, %dot: f32, %gate: f32, %rx: f32, %rk: f32) -> (f32, f32, f32) attributes {llvm.always_inline, llvm.linkage = #llvm.linkage<internal>} {
    %zero = arith.constant 0.0 : f32
    %one = arith.constant 1.0 : f32
    %half = arith.constant 0.5 : f32
    %eps = arith.constant 1.0e-6 : f32
    %scale = arith.constant 0.05 : f32
    %width = arith.constant 1024.0 : f32
    %absDot = llvm.intr.fabs(%dot) : (f32) -> f32
    %sx = arith.mulf %scale, %rx : f32
    %sxk = arith.mulf %sx, %rk : f32
    %m0 = arith.mulf %absDot, %scale : f32
    %m1 = arith.mulf %m0, %rx : f32
    %m2 = arith.mulf %m1, %rk : f32
    %small = arith.cmpf olt, %m2, %eps : f32
    %gradient = scf.if %small -> (f32) {
      scf.yield %zero : f32
    } else {
      %complement = arith.subf %one, %gate : f32
      %ratio = arith.divf %sxk, %absDot : f32
      %root = math.sqrt %ratio : f32
      %v0 = arith.mulf %sg, %gate : f32
      %v1 = arith.mulf %v0, %complement : f32
      %v2 = arith.mulf %v1, %half : f32
      %v3 = arith.mulf %v2, %root : f32
      scf.yield %v3 : f32
    }
    %d0 = arith.mulf %dot, %rx : f32
    %d1 = arith.mulf %d0, %rx : f32
    %cx = arith.divf %d1, %width : f32
    %d2 = arith.mulf %dot, %rk : f32
    %d3 = arith.mulf %d2, %rk : f32
    %ck = arith.divf %d3, %width : f32
    return %gradient, %cx, %ck : f32, f32, f32
  }

  // The packed path requires U=32 and 16-byte-aligned wide operands.
  // The scalar path implements the same two-block split for every other case.
  func.func @gate_backward(%dy: memref<?x4x1024xbf16>, %x: memref<?x4x1024xbf16>, %k: memref<?x4x1024xbf16>, %v: memref<?x1024xbf16>, %w: memref<4x1024xf32>, %dot: memref<?x4xf32>, %gate: memref<?x4xf32>, %rx: memref<?x4xf32>, %rk: memref<?x4xf32>, %dx: memref<?x4x1024xbf16>, %dk: memref<?x4x1024xbf16>, %dv: memref<?x1024xbf16>, %dw: memref<2x4x1024xf32>) attributes {llvm.emit_c_interface, llvm.always_inline} {
    %zero = arith.constant 0 : index
    %one = arith.constant 1 : index
    %two = arith.constant 2 : index
    %four = arith.constant 4 : index
    %sixtyFour = arith.constant 64 : index
    %width = arith.constant 1024 : index
    %unit32 = arith.constant 32 : i64
    %zeroI = arith.constant 0 : i64
    %fp = arith.constant 540016928 : i64
    %bf = arith.constant 540016912 : i64
    %z = arith.constant 0.0 : f32
    %nt = memref.dim %x, %zero : memref<?x4x1024xbf16>
    %v2 = arith.ceildivui %nt, %two : index
    // CSR 0xcc1 is ameudsz, the matrix unit datatype size in bits.
    %unitBits = llvm.inline_asm has_side_effects "csrr $0, 0xcc1", "=r" : () -> i64
    %packed32 = arith.cmpi eq, %unitBits, %unit32 : i64
      %dyBase = memref.extract_aligned_pointer_as_index %dy : memref<?x4x1024xbf16> -> index
      %xBase = memref.extract_aligned_pointer_as_index %x : memref<?x4x1024xbf16> -> index
      %kBase = memref.extract_aligned_pointer_as_index %k : memref<?x4x1024xbf16> -> index
      %vBase = memref.extract_aligned_pointer_as_index %v : memref<?x1024xbf16> -> index
      %wBase = memref.extract_aligned_pointer_as_index %w : memref<4x1024xf32> -> index
      %dxBase = memref.extract_aligned_pointer_as_index %dx : memref<?x4x1024xbf16> -> index
      %dkBase = memref.extract_aligned_pointer_as_index %dk : memref<?x4x1024xbf16> -> index
      %dvBase = memref.extract_aligned_pointer_as_index %dv : memref<?x1024xbf16> -> index
      %dwBase = memref.extract_aligned_pointer_as_index %dw : memref<2x4x1024xf32> -> index
    %alignBits0 = arith.ori %dyBase, %xBase : index
    %alignBits1 = arith.ori %alignBits0, %kBase : index
    %alignBits2 = arith.ori %alignBits1, %vBase : index
    %alignBits3 = arith.ori %alignBits2, %wBase : index
    %alignBits4 = arith.ori %alignBits3, %dxBase : index
    %alignBits5 = arith.ori %alignBits4, %dkBase : index
    %alignBits6 = arith.ori %alignBits5, %dvBase : index
    %alignBits7 = arith.ori %alignBits6, %dwBase : index
    %mask = arith.constant 15 : index
    %low = arith.andi %alignBits7, %mask : index
    %aligned = arith.cmpi eq, %low, %zero : index
    %usePacked = arith.andi %packed32, %aligned : i1
    scf.if %usePacked {

      %h0 = arith.constant 0 : index
      %h1 = arith.constant 1 : index
      %h2 = arith.constant 2 : index
      %h3 = arith.constant 3 : index
      %blockWidth = arith.constant 4096 : index

      // The first token overwrites its output block. Clear every untouched block explicitly.
      %usedBlocks = arith.minui %nt, %two : index
      scf.for %empty = %usedBlocks to %two step %one {
        %wideType = arith.constant 128 : i64
        func.call @zero_wide(%wideType) : (i64) -> ()
        %emptyStart = arith.muli %empty, %blockWidth : index
        %emptyRowOffset = arith.muli %emptyStart, %four : index
        %emptyRow = arith.addi %dwBase, %emptyRowOffset : index
        scf.for %j = %zero to %blockWidth step %sixtyFour {
          %fOff = arith.muli %j, %four : index
          %dstIndex = arith.addi %emptyRow, %fOff : index
          %dst = arith.index_cast %dstIndex : index to i64
          func.call @clear_dw_window(%dst) : (i64) -> ()
        }
      }
      %wideDescriptor = arith.constant 128 : i64
    func.call @configure_dots_and_dv(%wideDescriptor, %bf, %fp) : (i64, i64, i64) -> ()
      %factorBuf = memref.alloca() : memref<2x4x3xi64>
      scf.for %pairStart = %zero to %nt step %two {
        %after = arith.addi %pairStart, %two : index
        %pairEnd = arith.minui %after, %nt : index

        scf.for %t = %pairStart to %pairEnd step %one {
        %v3 = arith.divui %t, %v2 : index
        %tHeads = arith.muli %t, %four : index
        %tStart = arith.muli %t, %width : index
        %vRowOffset = arith.muli %tStart, %two : index
        %vRow = arith.addi %vBase, %vRowOffset : index
        %dvRowOffset = arith.muli %tStart, %two : index
        %dvRow = arith.addi %dvBase, %dvRowOffset : index
        %thStart = arith.muli %tHeads, %width : index
        %dyRowOffset = arith.muli %thStart, %two : index
        %dyRow = arith.addi %dyBase, %dyRowOffset : index
        %vRowAddress = arith.index_cast %vRow : index to i64
        %dyRowAddress = arith.index_cast %dyRow : index to i64
        %dvRowAddress = arith.index_cast %dvRow : index to i64
        %gate0 = memref.load %gate[%t, %h0] : memref<?x4xf32>
        %gate0I32 = arith.bitcast %gate0 : f32 to i32
        %gate0Bits = arith.extui %gate0I32 : i32 to i64
        %gate1 = memref.load %gate[%t, %h1] : memref<?x4xf32>
        %gate1I32 = arith.bitcast %gate1 : f32 to i32
        %gate1Bits = arith.extui %gate1I32 : i32 to i64
        %gate2 = memref.load %gate[%t, %h2] : memref<?x4xf32>
        %gate2I32 = arith.bitcast %gate2 : f32 to i32
        %gate2Bits = arith.extui %gate2I32 : i32 to i64
        %gate3 = memref.load %gate[%t, %h3] : memref<?x4xf32>
        %gate3I32 = arith.bitcast %gate3 : f32 to i32
        %gate3Bits = arith.extui %gate3I32 : i32 to i64
        llvm.call @dots_and_dv(%vRowAddress, %dyRowAddress, %dvRowAddress, %gate0Bits, %gate1Bits, %gate2Bits, %gate3Bits) : (i64, i64, i64, i64, i64, i64, i64) -> ()
        // Extract every sum before assigning its matrix registers to the gradient factors.
    %sumBits0 = func.call @reduce_dot_0(%zeroI) : (i64) -> i64
        %sum32_0 = arith.trunci %sumBits0 : i64 to i32
        %sum0 = arith.bitcast %sum32_0 : i32 to f32
    %sumBits1 = func.call @reduce_dot_1(%zeroI) : (i64) -> i64
        %sum32_1 = arith.trunci %sumBits1 : i64 to i32
        %sum1 = arith.bitcast %sum32_1 : i32 to f32
    %sumBits2 = func.call @reduce_dot_2(%zeroI) : (i64) -> i64
        %sum32_2 = arith.trunci %sumBits2 : i64 to i32
        %sum2 = arith.bitcast %sum32_2 : i32 to f32
    %sumBits3 = func.call @reduce_dot_3(%zeroI) : (i64) -> i64
        %sum32_3 = arith.trunci %sumBits3 : i64 to i32
        %sum3 = arith.bitcast %sum32_3 : i32 to f32
        %dot0 = memref.load %dot[%t, %h0] : memref<?x4xf32>
        %rx0 = memref.load %rx[%t, %h0] : memref<?x4xf32>
        %rk0 = memref.load %rk[%t, %h0] : memref<?x4xf32>
        %grad0, %cx0, %ck0 = func.call @head_factors(%sum0, %dot0, %gate0, %rx0, %rk0) : (f32, f32, f32, f32, f32) -> (f32, f32, f32)
        %grad0I32 = arith.bitcast %grad0 : f32 to i32
        %grad0Bits = arith.extui %grad0I32 : i32 to i64
        %corrProduct0 = arith.mulf %grad0, %cx0 : f32
        %xCorrection0 = arith.negf %corrProduct0 : f32
        %cx0I32 = arith.bitcast %xCorrection0 : f32 to i32
        %cx0Bits = arith.extui %cx0I32 : i32 to i64
        %ck0I32 = arith.bitcast %ck0 : f32 to i32
        %ck0Bits = arith.extui %ck0I32 : i32 to i64
        %dot1 = memref.load %dot[%t, %h1] : memref<?x4xf32>
        %rx1 = memref.load %rx[%t, %h1] : memref<?x4xf32>
        %rk1 = memref.load %rk[%t, %h1] : memref<?x4xf32>
        %grad1, %cx1, %ck1 = func.call @head_factors(%sum1, %dot1, %gate1, %rx1, %rk1) : (f32, f32, f32, f32, f32) -> (f32, f32, f32)
        %grad1I32 = arith.bitcast %grad1 : f32 to i32
        %grad1Bits = arith.extui %grad1I32 : i32 to i64
        %corrProduct1 = arith.mulf %grad1, %cx1 : f32
        %xCorrection1 = arith.negf %corrProduct1 : f32
        %cx1I32 = arith.bitcast %xCorrection1 : f32 to i32
        %cx1Bits = arith.extui %cx1I32 : i32 to i64
        %ck1I32 = arith.bitcast %ck1 : f32 to i32
        %ck1Bits = arith.extui %ck1I32 : i32 to i64
        %dot2 = memref.load %dot[%t, %h2] : memref<?x4xf32>
        %rx2 = memref.load %rx[%t, %h2] : memref<?x4xf32>
        %rk2 = memref.load %rk[%t, %h2] : memref<?x4xf32>
        %grad2, %cx2, %ck2 = func.call @head_factors(%sum2, %dot2, %gate2, %rx2, %rk2) : (f32, f32, f32, f32, f32) -> (f32, f32, f32)
        %grad2I32 = arith.bitcast %grad2 : f32 to i32
        %grad2Bits = arith.extui %grad2I32 : i32 to i64
        %corrProduct2 = arith.mulf %grad2, %cx2 : f32
        %xCorrection2 = arith.negf %corrProduct2 : f32
        %cx2I32 = arith.bitcast %xCorrection2 : f32 to i32
        %cx2Bits = arith.extui %cx2I32 : i32 to i64
        %ck2I32 = arith.bitcast %ck2 : f32 to i32
        %ck2Bits = arith.extui %ck2I32 : i32 to i64
        %dot3 = memref.load %dot[%t, %h3] : memref<?x4xf32>
        %rx3 = memref.load %rx[%t, %h3] : memref<?x4xf32>
        %rk3 = memref.load %rk[%t, %h3] : memref<?x4xf32>
        %grad3, %cx3, %ck3 = func.call @head_factors(%sum3, %dot3, %gate3, %rx3, %rk3) : (f32, f32, f32, f32, f32) -> (f32, f32, f32)
        %grad3I32 = arith.bitcast %grad3 : f32 to i32
        %grad3Bits = arith.extui %grad3I32 : i32 to i64
        %corrProduct3 = arith.mulf %grad3, %cx3 : f32
        %xCorrection3 = arith.negf %corrProduct3 : f32
        %cx3I32 = arith.bitcast %xCorrection3 : f32 to i32
        %cx3Bits = arith.extui %cx3I32 : i32 to i64
        %ck3I32 = arith.bitcast %ck3 : f32 to i32
        %ck3Bits = arith.extui %ck3I32 : i32 to i64
        %slot = arith.subi %t, %pairStart : index
        memref.store %grad0Bits, %factorBuf[%slot, %h0, %h0] : memref<2x4x3xi64>
        memref.store %cx0Bits, %factorBuf[%slot, %h0, %h1] : memref<2x4x3xi64>
        memref.store %ck0Bits, %factorBuf[%slot, %h0, %h2] : memref<2x4x3xi64>
        memref.store %grad1Bits, %factorBuf[%slot, %h1, %h0] : memref<2x4x3xi64>
        memref.store %cx1Bits, %factorBuf[%slot, %h1, %h1] : memref<2x4x3xi64>
        memref.store %ck1Bits, %factorBuf[%slot, %h1, %h2] : memref<2x4x3xi64>
        memref.store %grad2Bits, %factorBuf[%slot, %h2, %h0] : memref<2x4x3xi64>
        memref.store %cx2Bits, %factorBuf[%slot, %h2, %h1] : memref<2x4x3xi64>
        memref.store %ck2Bits, %factorBuf[%slot, %h2, %h2] : memref<2x4x3xi64>
        memref.store %grad3Bits, %factorBuf[%slot, %h3, %h0] : memref<2x4x3xi64>
        memref.store %cx3Bits, %factorBuf[%slot, %h3, %h1] : memref<2x4x3xi64>
        memref.store %ck3Bits, %factorBuf[%slot, %h3, %h2] : memref<2x4x3xi64>

        }
        %tB = arith.addi %pairStart, %one : index
        %hasB = arith.cmpi ult, %tB, %nt : index
        %blockA = arith.divui %pairStart, %v2 : index
        %blockB = arith.divui %tB, %v2 : index
        %a0 = arith.cmpi eq, %pairStart, %zero : index
        %aSplit = arith.cmpi eq, %pairStart, %v2 : index
        %firstA = arith.ori %a0, %aSplit : i1
        %firstB = arith.cmpi eq, %tB, %v2 : index
        scf.if %hasB {
    %bytes540016912 = arith.constant 540016912 : i64
    %bytes540016928 = arith.constant 540016928 : i64
    %bytes128 = arith.constant 128 : i64
    func.call @to_configure_pair(%wideDescriptor, %bf, %fp) : (i64, i64, i64) -> ()
    func.call @asettyp_0_0(%bytes128) : (i64) -> ()
    func.call @asettyp_1_0(%bytes128) : (i64) -> ()
    func.call @asettyp_2_0(%bytes128) : (i64) -> ()
    func.call @asettyp_3_0(%bytes128) : (i64) -> ()
        } else {
    %bytes540016912 = arith.constant 540016912 : i64
    %bytes540016928 = arith.constant 540016928 : i64
    %bytes128 = arith.constant 128 : i64
    func.call @to_configure_gradients(%wideDescriptor, %bf, %fp) : (i64, i64, i64) -> ()
        }
        // All four heads use the same two block-update modes.
        scf.if %hasB {
          scf.if %firstA {
            scf.if %firstB {
              scf.for %h = %zero to %four step %one {
                %hBase = arith.muli %pairStart, %four : index
                %th = arith.addi %hBase, %h : index
                %rowBytes = arith.constant 2048 : index
                %bfOff = arith.muli %th, %rowBytes : index
                %fpOff = arith.muli %h, %blockWidth : index
                %blockBytes = arith.constant 16384 : index
                %blkOffA = arith.muli %blockA, %blockBytes : index
                %dwOffA = arith.addi %blkOffA, %fpOff : index
                %blkOffB = arith.muli %blockB, %blockBytes : index
                %dwOffB = arith.addi %blkOffB, %fpOff : index
                %dyPtrIndex = arith.addi %dyBase, %bfOff : index
                %dyPtr = arith.index_cast %dyPtrIndex : index to i64
                %xPtrIndex = arith.addi %xBase, %bfOff : index
                %xPtr = arith.index_cast %xPtrIndex : index to i64
                %kPtrIndex = arith.addi %kBase, %bfOff : index
                %kPtr = arith.index_cast %kPtrIndex : index to i64
                %dxPtrIndex = arith.addi %dxBase, %bfOff : index
                %dxPtr = arith.index_cast %dxPtrIndex : index to i64
                %dkPtrIndex = arith.addi %dkBase, %bfOff : index
                %dkPtr = arith.index_cast %dkPtrIndex : index to i64
                %wPtrIndex = arith.addi %wBase, %fpOff : index
                %wPtr = arith.index_cast %wPtrIndex : index to i64
                %dwPtrIndex = arith.addi %dwBase, %dwOffA : index
                %dwPtr = arith.index_cast %dwPtrIndex : index to i64
                %dwBPtrIndex = arith.addi %dwBase, %dwOffB : index
                %dwBPtr = arith.index_cast %dwBPtrIndex : index to i64
                %gA = memref.load %factorBuf[%zero, %h, %h0] : memref<2x4x3xi64>
                %cxA = memref.load %factorBuf[%zero, %h, %h1] : memref<2x4x3xi64>
                %ckA = memref.load %factorBuf[%zero, %h, %h2] : memref<2x4x3xi64>
              
                  %gB = memref.load %factorBuf[%one, %h, %h0] : memref<2x4x3xi64>
                  %cxB = memref.load %factorBuf[%one, %h, %h1] : memref<2x4x3xi64>
                  %ckB = memref.load %factorBuf[%one, %h, %h2] : memref<2x4x3xi64>
                llvm.call @pair_ww(%dyPtr, %xPtr, %kPtr, %wPtr, %dxPtr, %dkPtr, %dwPtr, %dwBPtr, %gA, %cxA, %ckA, %gB, %cxB, %ckB) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
              }
            } else {
              scf.for %h = %zero to %four step %one {
                %hBase = arith.muli %pairStart, %four : index
                %th = arith.addi %hBase, %h : index
                %rowBytes = arith.constant 2048 : index
                %bfOff = arith.muli %th, %rowBytes : index
                %fpOff = arith.muli %h, %blockWidth : index
                %blockBytes = arith.constant 16384 : index
                %blkOffA = arith.muli %blockA, %blockBytes : index
                %dwOffA = arith.addi %blkOffA, %fpOff : index
                %blkOffB = arith.muli %blockB, %blockBytes : index
                %dwOffB = arith.addi %blkOffB, %fpOff : index
                %dyPtrIndex = arith.addi %dyBase, %bfOff : index
                %dyPtr = arith.index_cast %dyPtrIndex : index to i64
                %xPtrIndex = arith.addi %xBase, %bfOff : index
                %xPtr = arith.index_cast %xPtrIndex : index to i64
                %kPtrIndex = arith.addi %kBase, %bfOff : index
                %kPtr = arith.index_cast %kPtrIndex : index to i64
                %dxPtrIndex = arith.addi %dxBase, %bfOff : index
                %dxPtr = arith.index_cast %dxPtrIndex : index to i64
                %dkPtrIndex = arith.addi %dkBase, %bfOff : index
                %dkPtr = arith.index_cast %dkPtrIndex : index to i64
                %wPtrIndex = arith.addi %wBase, %fpOff : index
                %wPtr = arith.index_cast %wPtrIndex : index to i64
                %dwPtrIndex = arith.addi %dwBase, %dwOffA : index
                %dwPtr = arith.index_cast %dwPtrIndex : index to i64
                %dwBPtrIndex = arith.addi %dwBase, %dwOffB : index
                %dwBPtr = arith.index_cast %dwBPtrIndex : index to i64
                %gA = memref.load %factorBuf[%zero, %h, %h0] : memref<2x4x3xi64>
                %cxA = memref.load %factorBuf[%zero, %h, %h1] : memref<2x4x3xi64>
                %ckA = memref.load %factorBuf[%zero, %h, %h2] : memref<2x4x3xi64>
              
                  %gB = memref.load %factorBuf[%one, %h, %h0] : memref<2x4x3xi64>
                  %cxB = memref.load %factorBuf[%one, %h, %h1] : memref<2x4x3xi64>
                  %ckB = memref.load %factorBuf[%one, %h, %h2] : memref<2x4x3xi64>
                llvm.call @pair_wa(%dyPtr, %xPtr, %kPtr, %wPtr, %dxPtr, %dkPtr, %dwPtr, %dwBPtr, %gA, %cxA, %ckA, %gB, %cxB, %ckB) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
              }
            }
          } else {
            scf.if %firstB {
              scf.for %h = %zero to %four step %one {
                %hBase = arith.muli %pairStart, %four : index
                %th = arith.addi %hBase, %h : index
                %rowBytes = arith.constant 2048 : index
                %bfOff = arith.muli %th, %rowBytes : index
                %fpOff = arith.muli %h, %blockWidth : index
                %blockBytes = arith.constant 16384 : index
                %blkOffA = arith.muli %blockA, %blockBytes : index
                %dwOffA = arith.addi %blkOffA, %fpOff : index
                %blkOffB = arith.muli %blockB, %blockBytes : index
                %dwOffB = arith.addi %blkOffB, %fpOff : index
                %dyPtrIndex = arith.addi %dyBase, %bfOff : index
                %dyPtr = arith.index_cast %dyPtrIndex : index to i64
                %xPtrIndex = arith.addi %xBase, %bfOff : index
                %xPtr = arith.index_cast %xPtrIndex : index to i64
                %kPtrIndex = arith.addi %kBase, %bfOff : index
                %kPtr = arith.index_cast %kPtrIndex : index to i64
                %dxPtrIndex = arith.addi %dxBase, %bfOff : index
                %dxPtr = arith.index_cast %dxPtrIndex : index to i64
                %dkPtrIndex = arith.addi %dkBase, %bfOff : index
                %dkPtr = arith.index_cast %dkPtrIndex : index to i64
                %wPtrIndex = arith.addi %wBase, %fpOff : index
                %wPtr = arith.index_cast %wPtrIndex : index to i64
                %dwPtrIndex = arith.addi %dwBase, %dwOffA : index
                %dwPtr = arith.index_cast %dwPtrIndex : index to i64
                %dwBPtrIndex = arith.addi %dwBase, %dwOffB : index
                %dwBPtr = arith.index_cast %dwBPtrIndex : index to i64
                %gA = memref.load %factorBuf[%zero, %h, %h0] : memref<2x4x3xi64>
                %cxA = memref.load %factorBuf[%zero, %h, %h1] : memref<2x4x3xi64>
                %ckA = memref.load %factorBuf[%zero, %h, %h2] : memref<2x4x3xi64>
              
                  %gB = memref.load %factorBuf[%one, %h, %h0] : memref<2x4x3xi64>
                  %cxB = memref.load %factorBuf[%one, %h, %h1] : memref<2x4x3xi64>
                  %ckB = memref.load %factorBuf[%one, %h, %h2] : memref<2x4x3xi64>
                llvm.call @pair_aw(%dyPtr, %xPtr, %kPtr, %wPtr, %dxPtr, %dkPtr, %dwPtr, %dwBPtr, %gA, %cxA, %ckA, %gB, %cxB, %ckB) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
              }
            } else {
              scf.for %h = %zero to %four step %one {
                %hBase = arith.muli %pairStart, %four : index
                %th = arith.addi %hBase, %h : index
                %rowBytes = arith.constant 2048 : index
                %bfOff = arith.muli %th, %rowBytes : index
                %fpOff = arith.muli %h, %blockWidth : index
                %blockBytes = arith.constant 16384 : index
                %blkOffA = arith.muli %blockA, %blockBytes : index
                %dwOffA = arith.addi %blkOffA, %fpOff : index
                %blkOffB = arith.muli %blockB, %blockBytes : index
                %dwOffB = arith.addi %blkOffB, %fpOff : index
                %dyPtrIndex = arith.addi %dyBase, %bfOff : index
                %dyPtr = arith.index_cast %dyPtrIndex : index to i64
                %xPtrIndex = arith.addi %xBase, %bfOff : index
                %xPtr = arith.index_cast %xPtrIndex : index to i64
                %kPtrIndex = arith.addi %kBase, %bfOff : index
                %kPtr = arith.index_cast %kPtrIndex : index to i64
                %dxPtrIndex = arith.addi %dxBase, %bfOff : index
                %dxPtr = arith.index_cast %dxPtrIndex : index to i64
                %dkPtrIndex = arith.addi %dkBase, %bfOff : index
                %dkPtr = arith.index_cast %dkPtrIndex : index to i64
                %wPtrIndex = arith.addi %wBase, %fpOff : index
                %wPtr = arith.index_cast %wPtrIndex : index to i64
                %dwPtrIndex = arith.addi %dwBase, %dwOffA : index
                %dwPtr = arith.index_cast %dwPtrIndex : index to i64
                %dwBPtrIndex = arith.addi %dwBase, %dwOffB : index
                %dwBPtr = arith.index_cast %dwBPtrIndex : index to i64
                %gA = memref.load %factorBuf[%zero, %h, %h0] : memref<2x4x3xi64>
                %cxA = memref.load %factorBuf[%zero, %h, %h1] : memref<2x4x3xi64>
                %ckA = memref.load %factorBuf[%zero, %h, %h2] : memref<2x4x3xi64>
              
                  %gB = memref.load %factorBuf[%one, %h, %h0] : memref<2x4x3xi64>
                  %cxB = memref.load %factorBuf[%one, %h, %h1] : memref<2x4x3xi64>
                  %ckB = memref.load %factorBuf[%one, %h, %h2] : memref<2x4x3xi64>
                llvm.call @pair_aa(%dyPtr, %xPtr, %kPtr, %wPtr, %dxPtr, %dkPtr, %dwPtr, %dwBPtr, %gA, %cxA, %ckA, %gB, %cxB, %ckB) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
              }
            }
          }
        } else {
          scf.if %firstA {
            scf.for %h = %zero to %four step %one {
              %hBase = arith.muli %pairStart, %four : index
              %th = arith.addi %hBase, %h : index
              %rowBytes = arith.constant 2048 : index
              %bfOff = arith.muli %th, %rowBytes : index
              %fpOff = arith.muli %h, %blockWidth : index
              %blockBytes = arith.constant 16384 : index
              %blkOffA = arith.muli %blockA, %blockBytes : index
              %dwOffA = arith.addi %blkOffA, %fpOff : index
              %blkOffB = arith.muli %blockB, %blockBytes : index
              %dwOffB = arith.addi %blkOffB, %fpOff : index
              %dyPtrIndex = arith.addi %dyBase, %bfOff : index
              %dyPtr = arith.index_cast %dyPtrIndex : index to i64
              %xPtrIndex = arith.addi %xBase, %bfOff : index
              %xPtr = arith.index_cast %xPtrIndex : index to i64
              %kPtrIndex = arith.addi %kBase, %bfOff : index
              %kPtr = arith.index_cast %kPtrIndex : index to i64
              %dxPtrIndex = arith.addi %dxBase, %bfOff : index
              %dxPtr = arith.index_cast %dxPtrIndex : index to i64
              %dkPtrIndex = arith.addi %dkBase, %bfOff : index
              %dkPtr = arith.index_cast %dkPtrIndex : index to i64
              %wPtrIndex = arith.addi %wBase, %fpOff : index
              %wPtr = arith.index_cast %wPtrIndex : index to i64
              %dwPtrIndex = arith.addi %dwBase, %dwOffA : index
              %dwPtr = arith.index_cast %dwPtrIndex : index to i64
              %dwBPtrIndex = arith.addi %dwBase, %dwOffB : index
              %dwBPtr = arith.index_cast %dwBPtrIndex : index to i64
              %gA = memref.load %factorBuf[%zero, %h, %h0] : memref<2x4x3xi64>
              %cxA = memref.load %factorBuf[%zero, %h, %h1] : memref<2x4x3xi64>
              %ckA = memref.load %factorBuf[%zero, %h, %h2] : memref<2x4x3xi64>
              llvm.call @write_head(%dyPtr, %xPtr, %kPtr, %wPtr, %dxPtr, %dkPtr, %dwPtr, %gA, %cxA, %ckA) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
            }
          } else {
            scf.for %h = %zero to %four step %one {
              %hBase = arith.muli %pairStart, %four : index
              %th = arith.addi %hBase, %h : index
              %rowBytes = arith.constant 2048 : index
              %bfOff = arith.muli %th, %rowBytes : index
              %fpOff = arith.muli %h, %blockWidth : index
              %blockBytes = arith.constant 16384 : index
              %blkOffA = arith.muli %blockA, %blockBytes : index
              %dwOffA = arith.addi %blkOffA, %fpOff : index
              %blkOffB = arith.muli %blockB, %blockBytes : index
              %dwOffB = arith.addi %blkOffB, %fpOff : index
              %dyPtrIndex = arith.addi %dyBase, %bfOff : index
              %dyPtr = arith.index_cast %dyPtrIndex : index to i64
              %xPtrIndex = arith.addi %xBase, %bfOff : index
              %xPtr = arith.index_cast %xPtrIndex : index to i64
              %kPtrIndex = arith.addi %kBase, %bfOff : index
              %kPtr = arith.index_cast %kPtrIndex : index to i64
              %dxPtrIndex = arith.addi %dxBase, %bfOff : index
              %dxPtr = arith.index_cast %dxPtrIndex : index to i64
              %dkPtrIndex = arith.addi %dkBase, %bfOff : index
              %dkPtr = arith.index_cast %dkPtrIndex : index to i64
              %wPtrIndex = arith.addi %wBase, %fpOff : index
              %wPtr = arith.index_cast %wPtrIndex : index to i64
              %dwPtrIndex = arith.addi %dwBase, %dwOffA : index
              %dwPtr = arith.index_cast %dwPtrIndex : index to i64
              %dwBPtrIndex = arith.addi %dwBase, %dwOffB : index
              %dwBPtr = arith.index_cast %dwBPtrIndex : index to i64
              %gA = memref.load %factorBuf[%zero, %h, %h0] : memref<2x4x3xi64>
              %cxA = memref.load %factorBuf[%zero, %h, %h1] : memref<2x4x3xi64>
              %ckA = memref.load %factorBuf[%zero, %h, %h2] : memref<2x4x3xi64>
              llvm.call @add_head(%dyPtr, %xPtr, %kPtr, %wPtr, %dxPtr, %dkPtr, %dwPtr, %gA, %cxA, %ckA) : (i64, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> ()
            }
          }
        }
        %nextPair = arith.cmpi ult, %pairEnd, %nt : index
        scf.if %nextPair {
    func.call @restore_dot_formats(%fp) : (i64) -> ()
        }
      }
    } else {
      %dvbuf = memref.alloca() : memref<1024xf32>
      scf.for %b = %zero to %two step %one {
        scf.for %h = %zero to %four step %one {
          scf.for %j = %zero to %width step %one {
            memref.store %z, %dw[%b, %h, %j] : memref<2x4x1024xf32>
          }
        }
      }
      scf.for %t = %zero to %nt step %one {
        %v3 = arith.divui %t, %v2 : index
        scf.for %j = %zero to %width step %one {
          memref.store %z, %dvbuf[%j] : memref<1024xf32>
        }
        scf.for %h = %zero to %four step %one {
          %sum = scf.for %j = %zero to %width step %one iter_args(%acc = %z) -> (f32) {
            %dy16 = memref.load %dy[%t, %h, %j] : memref<?x4x1024xbf16>
            %dy32 = arith.extf %dy16 : bf16 to f32
            %v16 = memref.load %v[%t, %j] : memref<?x1024xbf16>
            %v32 = arith.extf %v16 : bf16 to f32
            %prod = arith.mulf %dy32, %v32 : f32
            %sumNext = arith.addf %acc, %prod : f32
            scf.yield %sumNext : f32
          }
          %dotVal = memref.load %dot[%t, %h] : memref<?x4xf32>
          %gateVal = memref.load %gate[%t, %h] : memref<?x4xf32>
          %rxVal = memref.load %rx[%t, %h] : memref<?x4xf32>
          %rkVal = memref.load %rk[%t, %h] : memref<?x4xf32>
          %gradient, %xFactor, %kFactor = func.call @head_factors(%sum, %dotVal, %gateVal, %rxVal, %rkVal) : (f32, f32, f32, f32, f32) -> (f32, f32, f32)
          scf.for %j = %zero to %width step %one {
            %v43 = memref.load %x[%t,%h,%j] : memref<?x4x1024xbf16>
            %v44 = arith.extf %v43 : bf16 to f32
            %v45 = memref.load %k[%t,%h,%j] : memref<?x4x1024xbf16>
            %v46 = arith.extf %v45 : bf16 to f32
            %v47 = memref.load %w[%h,%j] : memref<4x1024xf32>
            %v48 = memref.load %dy[%t,%h,%j] : memref<?x4x1024xbf16>
            %v49 = arith.extf %v48 : bf16 to f32
            %v50 = arith.mulf %v46, %v47 : f32
            %v51 = arith.mulf %v44, %xFactor : f32
            %v52 = arith.subf %v50, %v51 : f32
            %v53 = arith.mulf %gradient, %v52 : f32
            %v54 = arith.addf %v49, %v53 : f32
            %v55 = arith.truncf %v54 : f32 to bf16
            memref.store %v55, %dx[%t,%h,%j] : memref<?x4x1024xbf16>
            %v56 = arith.mulf %v44, %v47 : f32
            %v57 = arith.mulf %v46, %kFactor : f32
            %v58 = arith.subf %v56, %v57 : f32
            %v59 = arith.mulf %gradient, %v58 : f32
            %v60 = arith.truncf %v59 : f32 to bf16
            memref.store %v60, %dk[%t,%h,%j] : memref<?x4x1024xbf16>
            %v61 = memref.load %dw[%v3,%h,%j] : memref<2x4x1024xf32>
            %v62 = arith.mulf %gradient, %v44 : f32
            %v63 = arith.mulf %v62, %v46 : f32
            %v64 = arith.addf %v61, %v63 : f32
            memref.store %v64, %dw[%v3,%h,%j] : memref<2x4x1024xf32>
            %v65 = memref.load %dvbuf[%j] : memref<1024xf32>
            %v66 = arith.mulf %v49, %gateVal : f32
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
    }
    return
  }
}
