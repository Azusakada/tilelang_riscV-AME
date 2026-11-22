/* MLIR's unranked strided-memref ABI, used to write the partial weight gradient. */
#include <stdint.h>
#include <string.h>

struct ranked { void *allocated; char *aligned; int64_t offset; int64_t dims[]; };
struct unranked { int64_t rank; struct ranked *data; };

void memrefCopy(int64_t bytes, struct unranked *src, struct unranked *dst) {
    if (src->rank != dst->rank || src->rank < 0 || src->rank > 8) __builtin_trap();
    int64_t rank = src->rank;
    struct ranked *a = src->data, *b = dst->data;
    int64_t index[8] = {0};
    for (int64_t i = 0; i < rank; ++i) {
        if (a->dims[i] != b->dims[i]) __builtin_trap();
        if (a->dims[i] == 0) return;
    }
    for (;;) {
        int64_t x = a->offset, y = b->offset;
        for (int64_t i = 0; i < rank; ++i) {
            x += index[i] * a->dims[rank+i];
            y += index[i] * b->dims[rank+i];
        }
        memcpy(b->aligned+y*bytes, a->aligned+x*bytes, bytes);
        int64_t dim = rank;
        while (dim > 0) {
            --dim;
            if (++index[dim] < a->dims[dim]) break;
            index[dim] = 0;
        }
        if (rank == 0 || (dim == 0 && index[0] == 0)) break;
    }
}

/* glibc's original expf sets TLS errno on range errors. This single-hart
 * bare-metal image has one TLS variable. Set tp before entering the kernel. */
_Thread_local int errno;
static unsigned char tls_storage[64] __attribute__((aligned(64)));
void ztt_init_tls(void) {
    __asm__ volatile("mv tp, %0" :: "r"(tls_storage) : "memory");
}
