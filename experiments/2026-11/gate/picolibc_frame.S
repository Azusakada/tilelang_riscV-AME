// RV64 stack frame used by this picolibc build of expf.
.text
.globl __riscv_save_0
__riscv_save_0:
    addi sp, sp, -16
    sd ra, 8(sp)
    sd s0, 0(sp)
    jr t0
.globl __riscv_restore_0
__riscv_restore_0:
    ld ra, 8(sp)
    ld s0, 0(sp)
    addi sp, sp, 16
    ret
