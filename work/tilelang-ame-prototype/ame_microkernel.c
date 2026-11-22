/* Reuse the upstream AME_gem5 inline-assembly helpers without modifying them.
 * This translation unit is compiled by ordinary Clang: no compiler-allocated
 * AME values are live across calls. The helper owns m0/m4/m8 and acc0.
 * A future intrinsic-based backend needs a proper matrix calling convention.
 */
#include "ztt_llm_case.h"

volatile uint64_t tilelang_ame_calls;

__attribute__((noinline)) void
tilelang_ame_macc_4x4_f32(uint64_t a_address, uint64_t b_address,
                         uint64_t c_address)
{
    const float *a = (const float *)(uintptr_t)a_address;
    const float *b = (const float *)(uintptr_t)b_address;
    float *c = (float *)(uintptr_t)c_address;
    ztt_llm_configure_fp32_gemm();
    ztt_llm_init_fp32_acc(c);
    ztt_llm_accumulate_fp32(a, b);
    ztt_llm_store_fp32_acc(c, 0);
    ++tilelang_ame_calls;
}
