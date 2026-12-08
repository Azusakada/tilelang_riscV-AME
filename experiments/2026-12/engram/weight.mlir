!m = !llvm.target<"riscv.ztt.matrix", i32, 4, 4>
!b = !llvm.target<"riscv.ztt.matrix", bf16, 4, 4>
!f = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
!acc = !llvm.target<"riscv.ztt.acc", f32, 4, 4>
module {
  // U=32: each 256-byte UInt128 load fills four 64-byte registers.
  // Read each input backwards in ten windows. The end windows use all four
  // registers. In the eight interior windows, register 0 overlaps a neighbor.
  // It keeps its UInt128 type; registers 1, 2 and 3 contain BF16 operands.
  // At each end, broadcast row 0 only after the other three have been consumed.
  // A widening product writes two adjacent FP32 registers. Store four at a
  // time from m4, m8 or m12. Keep square 63 in m16 until the final stores.
  func.func private @begin_windows(%a: i64, %b: i64, %bf: i64, %fp: i64, %u128: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %group4 = llvm.mlir.undef : !m
    %group8 = llvm.mlir.undef : !m
    %group12 = llvm.mlir.undef : !m
    %group16 = llvm.mlir.undef : !m
    %group20 = llvm.mlir.undef : !m
    %group24 = llvm.mlir.undef : !m
    %r24_1 = "ame.msettyp"(%group24, %u128) : (!m, i64) -> !m
    %lane25_2 = "ame.subreg"(%r24_1) {offset = 1 : i64} : (!m) -> !m
    %r25_2 = "ame.msettyp"(%lane25_2, %bf) : (!m, i64) -> !m
    %lane26_3 = "ame.subreg"(%r24_1) {offset = 2 : i64} : (!m) -> !m
    %r26_3 = "ame.msettyp"(%lane26_3, %bf) : (!m, i64) -> !m
    %lane27_4 = "ame.subreg"(%r24_1) {offset = 3 : i64} : (!m) -> !m
    %r27_4 = "ame.msettyp"(%lane27_4, %bf) : (!m, i64) -> !m
    %r24_5 = "ame.mls.rm"(%r24_1, %a) : (!m, i64) -> !m
    %r20_6 = "ame.msettyp"(%group20, %u128) : (!m, i64) -> !m
    %lane21_7 = "ame.subreg"(%r20_6) {offset = 1 : i64} : (!m) -> !m
    %r21_7 = "ame.msettyp"(%lane21_7, %bf) : (!m, i64) -> !m
    %lane22_8 = "ame.subreg"(%r20_6) {offset = 2 : i64} : (!m) -> !m
    %r22_8 = "ame.msettyp"(%lane22_8, %bf) : (!m, i64) -> !m
    %lane23_9 = "ame.subreg"(%r20_6) {offset = 3 : i64} : (!m) -> !m
    %r23_9 = "ame.msettyp"(%lane23_9, %bf) : (!m, i64) -> !m
    %r20_10 = "ame.mls.rm"(%r20_6, %b) : (!m, i64) -> !m
    %lane3_11 = "ame.subreg"(%group0) {offset = 3 : i64} : (!m) -> !m
    %r3_11 = "ame.msettyp"(%lane3_11, %fp) : (!m, i64) -> !m
    %r4_12 = "ame.msettyp"(%group4, %u128) : (!m, i64) -> !m
    %lane5_13 = "ame.subreg"(%r4_12) {offset = 1 : i64} : (!m) -> !m
    %r5_13 = "ame.msettyp"(%lane5_13, %fp) : (!m, i64) -> !m
    %lane7_14 = "ame.subreg"(%r4_12) {offset = 3 : i64} : (!m) -> !m
    %r7_14 = "ame.msettyp"(%lane7_14, %fp) : (!m, i64) -> !m
    %r8_15 = "ame.msettyp"(%group8, %u128) : (!m, i64) -> !m
    %lane9_16 = "ame.subreg"(%r8_15) {offset = 1 : i64} : (!m) -> !m
    %r9_16 = "ame.msettyp"(%lane9_16, %fp) : (!m, i64) -> !m
    %lane11_17 = "ame.subreg"(%r8_15) {offset = 3 : i64} : (!m) -> !m
    %r11_17 = "ame.msettyp"(%lane11_17, %fp) : (!m, i64) -> !m
    %r12_18 = "ame.msettyp"(%group12, %u128) : (!m, i64) -> !m
    %lane13_19 = "ame.subreg"(%r12_18) {offset = 1 : i64} : (!m) -> !m
    %r13_19 = "ame.msettyp"(%lane13_19, %fp) : (!m, i64) -> !m
    %lane15_20 = "ame.subreg"(%r12_18) {offset = 3 : i64} : (!m) -> !m
    %r15_20 = "ame.msettyp"(%lane15_20, %fp) : (!m, i64) -> !m
    return
  }
  func.func private @multiply_last_four(%first_row: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %group4 = llvm.mlir.undef : !m
    %group8 = llvm.mlir.undef : !m
    %group12 = llvm.mlir.undef : !m
    %group16 = llvm.mlir.undef : !m
    %group20 = llvm.mlir.undef : !m
    %group24 = llvm.mlir.undef : !m
    %lane15_3 = "ame.subreg"(%group12) {offset = 3 : i64} : (!m) -> !m
    %lane27_3 = "ame.subreg"(%group24) {offset = 3 : i64} : (!m) -> !m
    %lane23_3 = "ame.subreg"(%group20) {offset = 3 : i64} : (!m) -> !m
    %r15_3 = "ame.mmul.ew"(%lane15_3, %lane27_3, %lane23_3) : (!m, !m, !m) -> !m
    %lane13_4 = "ame.subreg"(%group12) {offset = 1 : i64} : (!m) -> !m
    %lane26_4 = "ame.subreg"(%group24) {offset = 2 : i64} : (!m) -> !m
    %lane22_4 = "ame.subreg"(%group20) {offset = 2 : i64} : (!m) -> !m
    %r13_4 = "ame.mmul.ew"(%lane13_4, %lane26_4, %lane22_4) : (!m, !m, !m) -> !m
    %lane11_5 = "ame.subreg"(%group8) {offset = 3 : i64} : (!m) -> !m
    %lane25_5 = "ame.subreg"(%group24) {offset = 1 : i64} : (!m) -> !m
    %lane21_5 = "ame.subreg"(%group20) {offset = 1 : i64} : (!m) -> !m
    %r11_5 = "ame.mmul.ew"(%lane11_5, %lane25_5, %lane21_5) : (!m, !m, !m) -> !m
    %r24_6 = "ame.mrowbcast.ew.x"(%group24, %first_row, %group24) : (!m, i64, !m) -> !m
    %r20_7 = "ame.mrowbcast.ew.x"(%group20, %first_row, %group20) : (!m, i64, !m) -> !m
    %lane9_8 = "ame.subreg"(%group8) {offset = 1 : i64} : (!m) -> !m
    %lane25_8 = "ame.subreg"(%r24_6) {offset = 1 : i64} : (!m) -> !m
    %lane21_8 = "ame.subreg"(%r20_7) {offset = 1 : i64} : (!m) -> !m
    %r9_8 = "ame.mmul.ew"(%lane9_8, %lane25_8, %lane21_8) : (!m, !m, !m) -> !m
    return
  }
  func.func private @multiply_and_store_two_groups(%a: i64, %b: i64, %out12: i64, %out8: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %group4 = llvm.mlir.undef : !m
    %group8 = llvm.mlir.undef : !m
    %group12 = llvm.mlir.undef : !m
    %group16 = llvm.mlir.undef : !m
    %group20 = llvm.mlir.undef : !m
    %group24 = llvm.mlir.undef : !m
    %r24_1 = "ame.mls.rm"(%group24, %a) : (!m, i64) -> !m
    %r20_2 = "ame.mls.rm"(%group20, %b) : (!m, i64) -> !m
    %lane7_3 = "ame.subreg"(%group4) {offset = 3 : i64} : (!m) -> !m
    %lane27_3 = "ame.subreg"(%r24_1) {offset = 3 : i64} : (!m) -> !m
    %lane23_3 = "ame.subreg"(%r20_2) {offset = 3 : i64} : (!m) -> !m
    %r7_3 = "ame.mmul.ew"(%lane7_3, %lane27_3, %lane23_3) : (!m, !m, !m) -> !m
    %lane5_4 = "ame.subreg"(%group4) {offset = 1 : i64} : (!m) -> !m
    %lane26_4 = "ame.subreg"(%r24_1) {offset = 2 : i64} : (!m) -> !m
    %lane22_4 = "ame.subreg"(%r20_2) {offset = 2 : i64} : (!m) -> !m
    %r5_4 = "ame.mmul.ew"(%lane5_4, %lane26_4, %lane22_4) : (!m, !m, !m) -> !m
    "ame.mss.rm"(%group12, %out12) : (!m, i64) -> ()
    "ame.mss.rm"(%group8, %out8) : (!m, i64) -> ()
    %lane3_7 = "ame.subreg"(%group0) {offset = 3 : i64} : (!m) -> !m
    %lane25_7 = "ame.subreg"(%r24_1) {offset = 1 : i64} : (!m) -> !m
    %lane21_7 = "ame.subreg"(%r20_2) {offset = 1 : i64} : (!m) -> !m
    %r3_7 = "ame.mmul.ew"(%lane3_7, %lane25_7, %lane21_7) : (!m, !m, !m) -> !m
    return
  }
  func.func private @carry_and_multiply_three(%a: i64, %b: i64, %out4: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %group4 = llvm.mlir.undef : !m
    %group8 = llvm.mlir.undef : !m
    %group12 = llvm.mlir.undef : !m
    %group16 = llvm.mlir.undef : !m
    %group20 = llvm.mlir.undef : !m
    %group24 = llvm.mlir.undef : !m
    %r24_1 = "ame.mls.rm"(%group24, %a) : (!m, i64) -> !m
    %r20_2 = "ame.mls.rm"(%group20, %b) : (!m, i64) -> !m
    "ame.mss.rm"(%group4, %out4) : (!m, i64) -> ()
    %lane15_4 = "ame.subreg"(%group12) {offset = 3 : i64} : (!m) -> !m
    %lane3_4 = "ame.subreg"(%group0) {offset = 3 : i64} : (!m) -> !m
    %r15_4 = "ame.mmov.m.m"(%lane15_4, %lane3_4) : (!m, !m) -> !m
    %lane13_5 = "ame.subreg"(%group12) {offset = 1 : i64} : (!m) -> !m
    %lane27_5 = "ame.subreg"(%r24_1) {offset = 3 : i64} : (!m) -> !m
    %lane23_5 = "ame.subreg"(%r20_2) {offset = 3 : i64} : (!m) -> !m
    %r13_5 = "ame.mmul.ew"(%lane13_5, %lane27_5, %lane23_5) : (!m, !m, !m) -> !m
    %lane11_6 = "ame.subreg"(%group8) {offset = 3 : i64} : (!m) -> !m
    %lane26_6 = "ame.subreg"(%r24_1) {offset = 2 : i64} : (!m) -> !m
    %lane22_6 = "ame.subreg"(%r20_2) {offset = 2 : i64} : (!m) -> !m
    %r11_6 = "ame.mmul.ew"(%lane11_6, %lane26_6, %lane22_6) : (!m, !m, !m) -> !m
    %lane9_7 = "ame.subreg"(%group8) {offset = 1 : i64} : (!m) -> !m
    %lane25_7 = "ame.subreg"(%r24_1) {offset = 1 : i64} : (!m) -> !m
    %lane21_7 = "ame.subreg"(%r20_2) {offset = 1 : i64} : (!m) -> !m
    %r9_7 = "ame.mmul.ew"(%lane9_7, %lane25_7, %lane21_7) : (!m, !m, !m) -> !m
    return
  }
  func.func private @finish_first_four(%first_row: i64, %out4: i64, %out0: i64, %out64: i64, %out128: i64, %out4032: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %group4 = llvm.mlir.undef : !m
    %group8 = llvm.mlir.undef : !m
    %group12 = llvm.mlir.undef : !m
    %group16 = llvm.mlir.undef : !m
    %group20 = llvm.mlir.undef : !m
    %group24 = llvm.mlir.undef : !m
    %r24_1 = "ame.mrowbcast.ew.x"(%group24, %first_row, %group24) : (!m, i64, !m) -> !m
    %r20_2 = "ame.mrowbcast.ew.x"(%group20, %first_row, %group20) : (!m, i64, !m) -> !m
    "ame.mss.rm"(%group4, %out4) : (!m, i64) -> ()
    %lane13_4 = "ame.subreg"(%group12) {offset = 1 : i64} : (!m) -> !m
    %lane25_4 = "ame.subreg"(%r24_1) {offset = 1 : i64} : (!m) -> !m
    %lane21_4 = "ame.subreg"(%r20_2) {offset = 1 : i64} : (!m) -> !m
    %r13_4 = "ame.mmul.ew"(%lane13_4, %lane25_4, %lane21_4) : (!m, !m, !m) -> !m
    "ame.mss.1r"(%r13_4, %out0) : (!m, i64) -> ()
    %lane14_6 = "ame.subreg"(%group12) {offset = 2 : i64} : (!m) -> !m
    "ame.mss.1r"(%lane14_6, %out64) : (!m, i64) -> ()
    %lane3_7 = "ame.subreg"(%group0) {offset = 3 : i64} : (!m) -> !m
    "ame.mss.1r"(%lane3_7, %out128) : (!m, i64) -> ()
    "ame.mss.1r"(%group16, %out4032) : (!m, i64) -> ()
    return
  }
  func.func @fused_weight(%a: memref<4x256xbf16>, %b: memref<4x256xbf16>, %o: memref<4x256xf32>) attributes {llvm.emit_c_interface} {
    %ai = memref.extract_aligned_pointer_as_index %a : memref<4x256xbf16> -> index
    %bi = memref.extract_aligned_pointer_as_index %b : memref<4x256xbf16> -> index
    %oi = memref.extract_aligned_pointer_as_index %o : memref<4x256xf32> -> index
    %a0 = arith.index_cast %ai : index to i64
    %b0 = arith.index_cast %bi : index to i64
    %out = arith.index_cast %oi : index to i64
    %bf = arith.constant 0x20300110 : i64
    %fp = arith.constant 0x20300120 : i64
    %u128 = arith.constant 128 : i64
    %unit = llvm.inline_asm "csrr $0, 0xcc1", "=r" : () -> i64
    %u32 = arith.constant 32 : i64
    %packed = arith.cmpi eq, %unit, %u32 : i64
    cf.cond_br %packed, ^packed, ^other

  ^packed:
    %imm1792 = arith.constant 1792 : i64
    %a0_1792 = arith.addi %a0, %imm1792 : i64
    %b0_1792 = arith.addi %b0, %imm1792 : i64
    %imm0 = arith.constant 0 : i64
    func.call @begin_windows(%a0_1792, %b0_1792, %bf, %fp, %u128) : (i64, i64, i64, i64, i64) -> ()
    func.call @multiply_last_four(%imm0) : (i64) -> ()
    %imm1536 = arith.constant 1536 : i64
    %a0_1536 = arith.addi %a0, %imm1536 : i64
    %b0_1536 = arith.addi %b0, %imm1536 : i64
    %imm3776 = arith.constant 3776 : i64
    %out_3776 = arith.addi %out, %imm3776 : i64
    %imm3520 = arith.constant 3520 : i64
    %out_3520 = arith.addi %out, %imm3520 : i64
    func.call @multiply_and_store_two_groups(%a0_1536, %b0_1536, %out_3776, %out_3520) : (i64, i64, i64, i64) -> ()
    %imm1344 = arith.constant 1344 : i64
    %a0_1344 = arith.addi %a0, %imm1344 : i64
    %b0_1344 = arith.addi %b0, %imm1344 : i64
    %imm3264 = arith.constant 3264 : i64
    %out_3264 = arith.addi %out, %imm3264 : i64
    func.call @carry_and_multiply_three(%a0_1344, %b0_1344, %out_3264) : (i64, i64, i64) -> ()
    %imm1152 = arith.constant 1152 : i64
    %a0_1152 = arith.addi %a0, %imm1152 : i64
    %b0_1152 = arith.addi %b0, %imm1152 : i64
    %imm3008 = arith.constant 3008 : i64
    %out_3008 = arith.addi %out, %imm3008 : i64
    %imm2752 = arith.constant 2752 : i64
    %out_2752 = arith.addi %out, %imm2752 : i64
    func.call @multiply_and_store_two_groups(%a0_1152, %b0_1152, %out_3008, %out_2752) : (i64, i64, i64, i64) -> ()
    %imm960 = arith.constant 960 : i64
    %a0_960 = arith.addi %a0, %imm960 : i64
    %b0_960 = arith.addi %b0, %imm960 : i64
    %imm2496 = arith.constant 2496 : i64
    %out_2496 = arith.addi %out, %imm2496 : i64
    func.call @carry_and_multiply_three(%a0_960, %b0_960, %out_2496) : (i64, i64, i64) -> ()
    %imm768 = arith.constant 768 : i64
    %a0_768 = arith.addi %a0, %imm768 : i64
    %b0_768 = arith.addi %b0, %imm768 : i64
    %imm2240 = arith.constant 2240 : i64
    %out_2240 = arith.addi %out, %imm2240 : i64
    %imm1984 = arith.constant 1984 : i64
    %out_1984 = arith.addi %out, %imm1984 : i64
    func.call @multiply_and_store_two_groups(%a0_768, %b0_768, %out_2240, %out_1984) : (i64, i64, i64, i64) -> ()
    %imm576 = arith.constant 576 : i64
    %a0_576 = arith.addi %a0, %imm576 : i64
    %b0_576 = arith.addi %b0, %imm576 : i64
    %imm1728 = arith.constant 1728 : i64
    %out_1728 = arith.addi %out, %imm1728 : i64
    func.call @carry_and_multiply_three(%a0_576, %b0_576, %out_1728) : (i64, i64, i64) -> ()
    %imm384 = arith.constant 384 : i64
    %a0_384 = arith.addi %a0, %imm384 : i64
    %b0_384 = arith.addi %b0, %imm384 : i64
    %imm1472 = arith.constant 1472 : i64
    %out_1472 = arith.addi %out, %imm1472 : i64
    %imm1216 = arith.constant 1216 : i64
    %out_1216 = arith.addi %out, %imm1216 : i64
    func.call @multiply_and_store_two_groups(%a0_384, %b0_384, %out_1472, %out_1216) : (i64, i64, i64, i64) -> ()
    %imm192 = arith.constant 192 : i64
    %a0_192 = arith.addi %a0, %imm192 : i64
    %b0_192 = arith.addi %b0, %imm192 : i64
    %out_960 = arith.addi %out, %imm960 : i64
    func.call @carry_and_multiply_three(%a0_192, %b0_192, %out_960) : (i64, i64, i64) -> ()
    %imm704 = arith.constant 704 : i64
    %out_704 = arith.addi %out, %imm704 : i64
    %imm448 = arith.constant 448 : i64
    %out_448 = arith.addi %out, %imm448 : i64
    func.call @multiply_and_store_two_groups(%a0, %b0, %out_704, %out_448) : (i64, i64, i64, i64) -> ()
    %out_192 = arith.addi %out, %imm192 : i64
    %imm64 = arith.constant 64 : i64
    %out_64 = arith.addi %out, %imm64 : i64
    %out_128 = arith.addi %out, %u128 : i64
    %imm4032 = arith.constant 4032 : i64
    %out_4032 = arith.addi %out, %imm4032 : i64
    func.call @finish_first_four(%imm0, %out_192, %out, %out_64, %out_128, %out_4032) : (i64, i64, i64, i64, i64, i64) -> ()
    return

  ^other:
    llvm.call tail @other_unit(%a0, %b0, %out, %unit, %bf, %fp) : (i64, i64, i64, i64, i64, i64) -> ()
    return
  }

  // Both BF16 groups may overlap the FP32 destination. Ztt snapshots its sources
  // before writeback. At U >= 2, m8 and m16 are aligned BF16 group bases.
  func.func private @fallback_setup(%bf: i64, %fp: i64) attributes {ame.inline} {
    %d = llvm.mlir.undef : !f
    %skip4 = llvm.mlir.undef : !b
    %a = llvm.mlir.undef : !b
    %skip12 = llvm.mlir.undef : !b
    %b = llvm.mlir.undef : !b
    %cd = "ame.msettyp"(%d, %fp) : (!f, i64) -> !f
    %ca = "ame.msettyp"(%a, %bf) : (!b, i64) -> !b
    %cb = "ame.msettyp"(%b, %bf) : (!b, i64) -> !b
    return
  }
  func.func private @fallback_tile(%pa: i64, %pb: i64, %po: i64) attributes {ame.inline} {
    %d = llvm.mlir.undef : !f
    %skip4 = llvm.mlir.undef : !b
    %a = llvm.mlir.undef : !b
    %skip12 = llvm.mlir.undef : !b
    %b = llvm.mlir.undef : !b
    %lhs = "ame.mls.rm"(%a, %pa) : (!b, i64) -> !b
    %rhs = "ame.mls.rm"(%b, %pb) : (!b, i64) -> !b
    %p = "ame.mmul.ew"(%d, %lhs, %rhs) : (!f, !b, !b) -> !f
    "ame.mss.rm"(%p, %po) : (!f, i64) -> ()
    return
  }
  // Above 32 bits, each natural input block widens to two natural FP32 blocks.
  func.func private @set_upper_fp32(%fp: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %lane1 = "ame.subreg"(%group0) {offset = 1 : i64} : (!m) -> !m
    %updated1_1 = "ame.msettyp"(%lane1, %fp) : (!m, i64) -> !m
    return
  }
  func.func private @multiply_wide_block(%a: i64, %b: i64, %out: i64, %upper: i64) attributes {ame.inline} {
    %group0 = llvm.mlir.undef : !m
    %group4 = llvm.mlir.undef : !m
    %group8 = llvm.mlir.undef : !m
    %group12 = llvm.mlir.undef : !m
    %group16 = llvm.mlir.undef : !m
    %updated8_1 = "ame.mls.rm"(%group8, %a) : (!m, i64) -> !m
    %updated16_2 = "ame.mls.rm"(%group16, %b) : (!m, i64) -> !m
    %updated0_3 = "ame.mmul.ew"(%group0, %updated8_1, %updated16_2) : (!m, !m, !m) -> !m
    "ame.mss.rm"(%updated0_3, %out) : (!m, i64) -> ()
    %lane1 = "ame.subreg"(%updated0_3) {offset = 1 : i64} : (!m) -> !m
    "ame.mss.rm"(%lane1, %upper) : (!m, i64) -> ()
    return
  }
  // With 1-bit units the two BF16 squares occupy all 32 M registers.
  // Put the product in acc0 until both inputs have been consumed.
  func.func private @fallback_dot(%pa: i64, %pb: i64, %po: i64, %bf: i64, %fp: i64) attributes {ame.inline} {
    %a = llvm.mlir.undef : !b
    %skip4 = llvm.mlir.undef : !b
    %skip8 = llvm.mlir.undef : !b
    %skip12 = llvm.mlir.undef : !b
    %b = llvm.mlir.undef : !b
    %acc = llvm.mlir.undef : !acc
    %ca = "ame.msettyp"(%a, %bf) : (!b, i64) -> !b
    %cb = "ame.msettyp"(%b, %bf) : (!b, i64) -> !b
    %ct = "ame.asettyp"(%acc, %fp) : (!acc, i64) -> !acc
    %zero = "ame.mzero.2d.acc"(%ct) : (!acc) -> !acc
    %lhs = "ame.mls.rm"(%ca, %pa) : (!b, i64) -> !b
    %rhs = "ame.mls.rm"(%cb, %pb) : (!b, i64) -> !b
    %p = "ame.mmulacc.2d"(%zero, %lhs, %rhs) : (!acc, !b, !b) -> !acc
    %dest = "ame.msettyp"(%lhs, %fp) : (!b, i64) -> !b
    %out = "ame.mmov.m.a"(%dest, %p) : (!b, !acc) -> !b
    "ame.mss.rm"(%out, %po) : (!b, i64) -> ()
    return
  }
  llvm.func internal @other_unit(%a: i64, %b: i64, %out: i64, %unit: i64, %bf: i64, %fp: i64) {
    %one = arith.constant 1 : i64
    %two = arith.constant 2 : i64
    %sixteen = arith.constant 16 : i64
    %four = arith.constant 4 : i64
    %bytes = arith.constant 4096 : i64
    %end = arith.addi %out, %bytes : i64
    %tiny = arith.cmpi eq, %unit, %one : i64
    cf.cond_br %tiny, ^staging, ^setup
  ^setup:
    func.call @fallback_setup(%bf, %fp) : (i64, i64) -> ()
    %unpacked = arith.cmpi ule, %unit, %sixteen : i64
    cf.cond_br %unpacked, ^tiles(%a, %b, %out : i64, i64, i64), ^packed_sizes
  ^tiles(%ta: i64, %tb: i64, %to: i64):
    func.call @fallback_tile(%ta, %tb, %to) : (i64, i64, i64) -> ()
    %ib = arith.constant 32 : i64
    %ob = arith.constant 64 : i64
    %na = arith.addi %ta, %ib : i64
    %nb = arith.addi %tb, %ib : i64
    %no = arith.addi %to, %ob : i64
    %more = arith.cmpi ne, %no, %end : i64
    cf.cond_br %more, ^tiles(%na, %nb, %no : i64, i64, i64), ^done
  ^packed_sizes:
    %elements = arith.constant 1024 : i64
    %fits = arith.cmpi ule, %unit, %elements : i64
    %block_bytes = arith.muli %unit, %two : i64
    cf.cond_br %fits, ^wide_setup, ^padded
  ^wide_setup:
    func.call @set_upper_fp32(%fp) : (i64) -> ()
    cf.br ^wide(%a, %b, %out : i64, i64, i64)
  ^wide(%wa: i64, %wb: i64, %wo: i64):
    %wu = arith.addi %wo, %block_bytes : i64
    func.call @multiply_wide_block(%wa, %wb, %wo, %wu) : (i64, i64, i64, i64) -> ()
    %wan = arith.addi %wa, %block_bytes : i64
    %wbn = arith.addi %wb, %block_bytes : i64
    %won = arith.addi %wu, %block_bytes : i64
    %wmore = arith.cmpi ne, %won, %end : i64
    cf.cond_br %wmore, ^wide(%wan, %wbn, %won : i64, i64, i64), ^done
  ^padded:
    // U is a power of two. At U >= 2048 the first FP32 block holds the entire output.
    %raw_a = llvm.alloca %block_bytes x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %raw_b = llvm.alloca %block_bytes x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %raw_o = llvm.alloca %block_bytes x i8 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %pzero = arith.constant 0 : i8
    "llvm.intr.memset"(%raw_a, %pzero, %block_bytes) <{isVolatile = false}> : (!llvm.ptr, i8, i64) -> ()
    "llvm.intr.memset"(%raw_b, %pzero, %block_bytes) <{isVolatile = false}> : (!llvm.ptr, i8, i64) -> ()
    %a_src = llvm.inttoptr %a : i64 to !llvm.ptr
    %b_src = llvm.inttoptr %b : i64 to !llvm.ptr
    %o_dst = llvm.inttoptr %out : i64 to !llvm.ptr
    %input_bytes = arith.constant 2048 : i64
    "llvm.intr.memcpy"(%raw_a, %a_src, %input_bytes) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    "llvm.intr.memcpy"(%raw_b, %b_src, %input_bytes) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    %aa = llvm.ptrtoint %raw_a : !llvm.ptr to i64
    %bb = llvm.ptrtoint %raw_b : !llvm.ptr to i64
    %oo = llvm.ptrtoint %raw_o : !llvm.ptr to i64
    func.call @fallback_tile(%aa, %bb, %oo) : (i64, i64, i64) -> ()
    "llvm.intr.memcpy"(%o_dst, %raw_o, %bytes) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()
    cf.br ^done
  ^staging:
    // Only [0,0] can be nonzero in each input to the one-bit-unit dot product.
    %sa = llvm.alloca %sixteen x i16 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %sb = llvm.alloca %sixteen x i16 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %so = llvm.alloca %sixteen x i32 {alignment = 64 : i64} : (i64) -> !llvm.ptr
    %count = arith.constant 32 : i64
    %z = arith.constant 0 : i8
    "llvm.intr.memset"(%sa, %z, %count) <{isVolatile = false}> : (!llvm.ptr, i8, i64) -> ()
    "llvm.intr.memset"(%sb, %z, %count) <{isVolatile = false}> : (!llvm.ptr, i8, i64) -> ()
    %ia = llvm.ptrtoint %sa : !llvm.ptr to i64
    %ibuf = llvm.ptrtoint %sb : !llvm.ptr to i64
    %io = llvm.ptrtoint %so : !llvm.ptr to i64
    cf.br ^element(%a, %b, %out : i64, i64, i64)
  ^element(%pa: i64, %pb: i64, %po: i64):
    %la = llvm.inttoptr %pa : i64 to !llvm.ptr
    %lb = llvm.inttoptr %pb : i64 to !llvm.ptr
    %lo = llvm.inttoptr %po : i64 to !llvm.ptr
    %av = llvm.load %la : !llvm.ptr -> i16
    %bv = llvm.load %lb : !llvm.ptr -> i16
    llvm.store %av, %sa : i16, !llvm.ptr
    llvm.store %bv, %sb : i16, !llvm.ptr
    func.call @fallback_dot(%ia, %ibuf, %io, %bf, %fp) : (i64, i64, i64, i64, i64) -> ()
    %bits = llvm.load %so : !llvm.ptr -> i32
    // The dot adds zeros. Restore the product sign if its magnitude is zero.
    %mask = arith.constant 2147483647 : i32
    %abs = arith.andi %bits, %mask : i32
    %zero = arith.constant 0 : i32
    %iszero = arith.cmpi eq, %abs, %zero : i32
    %sign_mask = arith.constant -32768 : i16
    %xor = arith.xori %av, %bv : i16
    %sign = arith.andi %xor, %sign_mask : i16
    %sign32 = arith.extui %sign : i16 to i32
    %shift = arith.constant 16 : i32
    %signed_zero = arith.shli %sign32, %shift : i32
    %fixed = arith.select %iszero, %signed_zero, %bits : i32
    llvm.store %fixed, %lo : i32, !llvm.ptr
    %ea = arith.addi %pa, %two : i64
    %eb = arith.addi %pb, %two : i64
    %eo = arith.addi %po, %four : i64
    %again = arith.cmpi ne, %eo, %end : i64
    cf.cond_br %again, ^element(%ea, %eb, %eo : i64, i64, i64), ^done
  ^done:
    llvm.return
  }
}
