#include <stdint.h>
/* Same public entry and test driver as the MLIR candidates. */
void kernel(const uint32_t *src, uint32_t *dst) {
    for (unsigned b = 0; b < 2; ++b)
        for (unsigned i = 0; i < 64; i += 4)
            for (unsigned j = 0; j < 64; j += 4)
                for (unsigned r = 0; r < 4; ++r)
                    for (unsigned c = 0; c < 4; ++c)
                        dst[b * 4096 + (j + c) * 64 + i + r] =
                            src[b * 4096 + (i + r) * 64 + j + c];
}
