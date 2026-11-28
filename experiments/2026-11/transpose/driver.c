#include <stdint.h>
#include <stdio.h>
#include <string.h>

enum { side = 64, batch = 2, count = batch * side * side, guard = 32 };
#if ELEM_BITS == 32
typedef uint32_t Word;
#define store_transpose st32
#define load_transpose ld32
#elif ELEM_BITS == 16
typedef uint16_t Word;
#define store_transpose st16
#define load_transpose ld16
#else
#error "Unsupported precision"
#endif
typedef struct { void *allocated, *aligned; long offset, sizes[3], strides[3]; } Buffer;
extern uint64_t tl_claim(void), tl_release(void);
extern void original(Buffer *, Buffer *);
extern void store_transpose(const Word *, Word *), load_transpose(const Word *, Word *);
static _Alignas(64) Word input[count + 2 * guard], output[count + 2 * guard], reference[count];

static void compiled(const Word *src, Word *dst) {
    Buffer in = {(void *)src,(void *)src,0,{batch,side,side},{side*side,side,1}};
    Buffer out = {dst,dst,0,{batch,side,side},{side*side,side,1}};
    original(&in,&out);
}
static void scalar(const Word *restrict src, Word *restrict dst) {
    for (int b=0; b<batch; ++b)
        for (int r=0; r<side; ++r)
            for (int c=0; c<side; ++c)
                dst[(b*side+c)*side+r] = src[(b*side+r)*side+c];
}
#ifdef BLOCKED_CONTROL
// Same input tile shape as mls.st for this precision. Compiler may unroll
// the two constant inner loops. Both buffers remain in their original layout.
static void blocked(const Word *restrict src, Word *restrict dst) {
    enum { rows = 4, cols = ELEM_BITS == 16 ? 8 : 4 };
    for (unsigned b=0; b<batch; ++b)
        for (unsigned r=0; r<side; r+=rows)
            for (unsigned c=0; c<side; c+=cols)
                for (unsigned y=0; y<rows; ++y)
                    for (unsigned x=0; x<cols; ++x)
                        dst[(b*side+c+x)*side+r+y] = src[(b*side+r+y)*side+c+x];
}
#endif
static Word input_word(unsigned i, unsigned seed) {
    if (seed == 0) {
        float x = (float)i / 32;
        uint32_t bits;
        __builtin_memcpy(&bits,&x,4);
        if (ELEM_BITS == 16) bits = (bits + 0x7fff + ((bits >> 16) & 1)) >> 16;
        return (Word)bits;
    }
    // Odd-multiplier permutation gives every position a distinct bit pattern.
    return (Word)(i*40503u + 0x7fc1u);
}
static uint64_t cycles(void) {
    uint64_t value;
    asm volatile("rdcycle %0" : "=r"(value) :: "memory");
    return value;
}
int main(int argc, char **argv) {
    if (argc != 2) return 1;
    FILE *log = fopen(argv[1],"wb");
    if (!log) return 2;
#ifdef BLOCKED_CONTROL
    void (*const kernels[])(const Word *,Word *) = { blocked, scalar, store_transpose, load_transpose };
#else
    void (*const kernels[])(const Word *,Word *) = { compiled, scalar, store_transpose, load_transpose };
#endif
    for (unsigned seed=0; seed<2; ++seed) {
        for (unsigned j=0; j<guard; ++j) input[j] = input[count+guard+j] = (Word)0xa5a5a5a5u;
        for (unsigned i=0; i<count; ++i) input[i+guard] = input_word(i,seed);
        for (unsigned i=0; i<count; ++i) {
            unsigned start = i / (side*side) * (side*side);
            unsigned row = (i / side) % side, col = i % side;
            reference[i] = input_word(start+col*side+row,seed);
        }
        for (unsigned pos=0; pos<4; ++pos) {
#ifdef BLOCKED_CONTROL
            unsigned mode = seed == 0 ? pos : 3-pos;
#else
            unsigned mode = (pos+seed*2)%4;
#endif
            for (unsigned j=0; j<guard; ++j) output[j] = output[count+guard+j] = (Word)0xa5a5a5a5u;
            for (unsigned i=0; i<count; ++i) output[guard+i] = (Word)~reference[i];
            fprintf(stderr,"begin %u %u\n",seed,mode);
            if (!(tl_claim() & 1)) return 3;
            uint64_t start = cycles();
            kernels[mode](input+guard,output+guard);
            uint64_t elapsed = cycles()-start, status = tl_release();
            unsigned errors=0, overwritten=0;
            for (unsigned i=0; i<count; ++i) {
                errors += output[guard+i] != reference[i];
                overwritten += input[guard+i] != input_word(i,seed);
            }
            for (unsigned j=0; j<guard; ++j) {
                Word expected = (Word)0xa5a5a5a5u;
                overwritten += input[j] != expected || input[count+guard+j] != expected ||
                               output[j] != expected || output[count+guard+j] != expected;
            }
            fprintf(log,"%u %u %lu %lu %u %u\n",seed,mode,(unsigned long)elapsed,
                    (unsigned long)status,errors,overwritten);
        }
    }
    return fclose(log) != 0;
}
