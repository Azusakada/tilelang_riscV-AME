#include <stdint.h>

volatile uint64_t tl_ame_tiles;
extern void tl_set_fp32(void);
extern void tl_tile_macc(float *, const float *, const float *);
#define POINTWISE(name)                                                         \
  extern void tl_tile_##name(float *, const float *, const float *);            \
  void tl_ame_##name(uintptr_t out, uintptr_t lhs, uintptr_t rhs, uint64_t n) {  \
    if (REUSE_FORMAT && n) tl_set_fp32();                                        \
    for (uint64_t i = 0; i < n; i += 16) {                                      \
      if (!REUSE_FORMAT) tl_set_fp32();                                          \
      tl_tile_##name((float *)out+i, (const float *)lhs+i, (const float *)rhs+i);\
    }                                                                            \
    tl_ame_tiles += n / 16;                                                      \
  }
POINTWISE(add)
POINTWISE(sub)
POINTWISE(mul)

void tl_ame_neg(uintptr_t out, uintptr_t src, uint64_t count) {
  static const _Alignas(64) float minus_one[16] = {
    -1,-1,-1,-1, -1,-1,-1,-1, -1,-1,-1,-1, -1,-1,-1,-1
  };
  if (REUSE_FORMAT && count) tl_set_fp32();
  for (uint64_t i=0; i<count; i+=16) {
    if (!REUSE_FORMAT) tl_set_fp32();
    tl_tile_mul((float *)out+i, (const float *)src+i, minus_one);
  }
  tl_ame_tiles += count / 16;
}

void tl_ame_matmul_f16(uintptr_t lhs, uintptr_t rhs, uintptr_t out,
                       uint64_t m, uint64_t n, uint64_t k) {
  const _Float16 *a = (const _Float16 *)lhs, *b = (const _Float16 *)rhs;
  float *c = (float *)out;
  if (REUSE_FORMAT && m && n && k) tl_set_fp32();
  for (uint64_t i=0; i<m; i+=4) {
    for (uint64_t j=0; j<n; j+=4) {
      _Alignas(64) float acc[16]={0};
      for (unsigned r=0; r<4 && i+r<m; ++r)
        for (unsigned s=0; s<4 && j+s<n; ++s) acc[4*r+s]=c[(i+r)*n+j+s];
      for (uint64_t t=0; t<k; t+=4) {
        _Alignas(64) float left[16]={0}, right[16]={0};
        for (unsigned r=0; r<4; ++r) {
          for (unsigned s=0; s<4; ++s) {
            if (i+r<m && t+s<k) left[4*r+s]=(float)a[(i+r)*k+t+s];
            if (t+r<k && j+s<n) right[4*r+s]=(float)b[(t+r)*n+j+s];
          }
        }
        if (!REUSE_FORMAT) tl_set_fp32();
        tl_tile_macc(acc,left,right);
        ++tl_ame_tiles;
      }
      for (unsigned r=0; r<4 && i+r<m; ++r)
        for (unsigned s=0; s<4 && j+s<n; ++s) c[(i+r)*n+j+s]=acc[4*r+s];
    }
  }
}
