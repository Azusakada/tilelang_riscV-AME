// Each iteration moves a whole rectangle from [row,col] to [col,row].
// Workload: two contiguous 64 x 64 matrices, nonoverlapping input/output.
.text
.macro transpose name, dtype, bytes, rows, cols, load, store
.p2align 6
.globl \name
\name:
    li t0, \dtype
    .insn r 0x2b,0,0x51,x0,t0,x3     // msettyp m0
    li t0, 64 * \bytes               // row stride in bytes
    li a2, 2
.Lbatch\@:
    mv a3, a0                         // source base for current block row
    mv a4, a1                         // destination column at row zero
    li a5, 64 / \rows
.Lrow\@:
    mv t1, a3
    mv t2, a4
    li a6, 64 / \cols
.Lcol\@:
    .insn r 0x2b,0,\load,x0,t1,t0
    .insn r 0x2b,0,\store,x0,t2,t0
    addi t1, t1, \cols * \bytes
    addi t2, t2, \cols * 64 * \bytes
    addi a6, a6, -1
    bnez a6, .Lcol\@
    addi a3, a3, \rows * 64 * \bytes
    addi a4, a4, \rows * \bytes
    addi a5, a5, -1
    bnez a5, .Lrow\@
    li a7, 4096 * \bytes
    add a0, a0, a7
    add a1, a1, a7
    addi a2, a2, -1
    bnez a2, .Lbatch\@
    ret
.endm
// mls.st + mss.tst (transpose on store), or mls.tst + mss.st (on load).
transpose st32, 0x20300120, 4, 4, 4, 0x54, 0x57
transpose ld32, 0x20300120, 4, 4, 4, 0x55, 0x56
transpose st16, 0x20300110, 2, 4, 8, 0x54, 0x57
transpose ld16, 0x20300110, 2, 8, 4, 0x55, 0x56
