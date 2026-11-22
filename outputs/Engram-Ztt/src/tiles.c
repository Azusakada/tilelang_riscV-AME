#include "ztt_llm_case.h"

uint64_t ztt_products;
void ztt_load8(float *tile, const float *source) {
    for (unsigned i = 0; i < 8; ++i) tile[i] = source[i];
    for (unsigned i = 8; i < 16; ++i) tile[i] = 0;
}
void ztt_store8(float *destination, const float *tile) {
    for (unsigned i = 0; i < 8; ++i) destination[i] = tile[i];
}
void ztt_load16(float *tile, const float *source) {
    for (unsigned i = 0; i < 16; ++i) tile[i] = source[i];
}
void ztt_store16(float *destination, const float *tile) {
    for (unsigned i = 0; i < 16; ++i) destination[i] = tile[i];
}

void ztt_mul(float *product, const float *left, const float *right) {
    const uint64_t format = ZTT_DTYPE_FP32_RNE;
    __asm__ volatile(
        "msettyp m0, %[fmt]\n\t"
        "msettyp m1, %[fmt]\n\t"
        "msettyp m3, %[fmt]\n\t"
        "mls.rm m0, %[left]\n\t"
        "mls.rm m3, %[right]\n\t"
#ifdef WRONG_ADD
        "madd.ew m1, m0, m3\n\t"
#else
        "mmul.ew m1, m0, m3\n\t"
#endif
        "mss.rm m1, %[out]"
        :: [fmt] "r"(format), [left] "r"(left), [right] "r"(right),
           [out] "r"(product) : "memory");
    ++ztt_products;
}

/* Keep (left * right) in m1 until the second multiply has consumed it.
 * The two FP32 instructions preserve the rounding and operand order. */
void ztt_mul3(float *product, const float *left, const float *right, const float *last) {
    const uint64_t format = ZTT_DTYPE_FP32_RNE;
    __asm__ volatile(
        "msettyp m0, %[fmt]\n\t"
        "msettyp m1, %[fmt]\n\t"
        "msettyp m2, %[fmt]\n\t"
        "msettyp m3, %[fmt]\n\t"
        "mls.rm m0, %[left]\n\t"
        "mls.rm m3, %[right]\n\t"
        "mmul.ew m1, m0, m3\n\t"
        "mls.rm m0, %[last]\n\t"
        "mmul.ew m2, m1, m0\n\t"
        "mss.rm m2, %[out]"
        :: [fmt] "r"(format), [left] "r"(left), [right] "r"(right),
           [last] "r"(last), [out] "r"(product) : "memory");
    ztt_products += 2;
}
