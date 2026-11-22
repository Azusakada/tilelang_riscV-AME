/* Ztt v0.6 CUSTOM-1. The .insn directives give standard LLVM MC the exact
 * R-format fields from AME_gem5's decoder without requiring a patched MC.
 * m0/m4/m8 occupy fields normally printed as x0/x4/x8. */
.text
.p2align 2
.globl tl_set_fp32
tl_set_fp32:
  li a0, 0x20300120
  .insn r 0x2b, 0, 0x51, x0, a0, x3       /* msettyp m0, a0 */
  .insn r 0x2b, 0, 0x51, x4, a0, x3       /* msettyp m4, a0 */
  .insn r 0x2b, 0, 0x51, x8, a0, x3       /* msettyp m8, a0 */
  ret
.macro binary name, funct, first, second
.globl tl_tile_\name
tl_tile_\name:
  .insn r 0x2b, 0, 0x51, x0, a1, x24      /* mls.rm m0, a1 */
  .insn r 0x2b, 0, 0x51, x4, a2, x24      /* mls.rm m4, a2 */
  .insn r 0x2b, 0, \funct, x8, \first, \second
  .insn r 0x2b, 0, 0x51, x8, a0, x27      /* mss.rm m8, a0 */
  ret
.endm
/* msub.ew computes ms2 - ms1 in the v0.6 gem5 profile. */
binary add, 0x02, x0, x4
binary sub, 0x18, x4, x0
binary mul, 0x0c, x0, x4

.globl tl_tile_macc
tl_tile_macc:
  li a3, 0x20300120
  .insn r 0x2b, 0, 0x51, x0, a3, x1       /* asettyp acc0, a3 */
  .insn r 0x2b, 0, 0x51, x8, a0, x24      /* mls.rm m8, a0 */
  .insn r 0x2b, 0, 0x51, x0, x8, x29      /* mmov.a.m acc0, m8 */
  .insn r 0x2b, 0, 0x51, x0, a1, x24
  .insn r 0x2b, 0, 0x51, x4, a2, x24
  .insn r 0x2b, 0, 0x4a, x0, x0, x4       /* mmulacc.2d acc0, m0, m4 */
  .insn r 0x2b, 0, 0x51, x8, x0, x28      /* mmov.m.a m8, acc0 */
  .insn r 0x2b, 0, 0x51, x8, a0, x27
  ret

.globl tl_claim
tl_claim:
  li t0, 0x3c
  .insn r 0x2b, 0, 0x52, a0, t0, x9
  csrw 0x800, zero
  ret
.globl tl_release
tl_release:
  csrr a0, 0x800
  .insn r 0x2b, 0, 0x52, zero, zero, x10
  ret
