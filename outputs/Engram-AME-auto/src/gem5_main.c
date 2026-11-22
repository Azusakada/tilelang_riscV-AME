/* Freestanding Linux test for the actual 4x256 object and its scalar control.
 * The generated MLIR function receives three flattened rank-two memrefs. */
typedef __INT64_TYPE__ I;
typedef unsigned short BF;
typedef union { float f; unsigned u; } Bits;
#define DESC(T) T *, T *, I, I, I, I, I
#define ARG(A) A, A, 0L, 4L, 256L, 256L, 1L
extern void engram_fused_weight_kernel(DESC(BF), DESC(BF), DESC(float));
static BF left[1024], right[1024];
static float out[1024];
static long sys_write(const char *s, long n) {
  register long a0 asm("a0") = 1, a1 asm("a1") = (long)s;
  register long a2 asm("a2") = n, a7 asm("a7") = 64;
  asm volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a7) : "memory");
  return a0;
}
int check_kernel(void) {
  for (unsigned i=0; i<1024; ++i) {
    left[i] = 0x3f81 + (i % 37);
    right[i] = (i % 3 ? 0x3f81 : 0xbf81) + (i % 11);
  }
  engram_fused_weight_kernel(ARG(left), ARG(right), ARG(out));
  for (unsigned i=0; i<1024; ++i) {
    Bits a = {.u=(unsigned)left[i] << 16}, b = {.u=(unsigned)right[i] << 16};
    Bits expected = {.f=a.f*b.f}, actual = {.f=out[i]};
    if (actual.u != expected.u) {
      sys_write("FAIL: differing FP32 bits\n",26);
      return 1;
    }
  }
  sys_write("PASS: 1024 products\n",20);
  return 0;
}
