#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[72+128];
static struct {void *a,*p;long off,sz[2],st[2];} d0={b0+64,b0+64,0,{2,9},{9,1}};
static const unsigned char in0[]={103,77,116,190,14,246,139,191,165,52,81,191,28,188,182,63,160,63,225,63,184,100,150,63,240,91,135,62,174,48,47,191,53,28,243,189,190,71,178,62,121,210,23,191,4,55,52,63,91,167,243,190,193,10,201,189,140,203,87,62,153,18,125,190,81,16,239,62,34,116,145,63};
static _Alignas(64) unsigned char b1[40+128];
static struct {void *a,*p;long off,sz[2],st[2];} d1={b1+64,b1+64,0,{2,5},{5,1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,72);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,40);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[72+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,72))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[40+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<40;j++)fputc(b1[64+j],f);return fclose(f)!=0;}
#include <stdint.h>
#include <string.h>

/* MLIR's RV64 unranked memref ABI; offsets and strides count elements. */
struct ako_ranked_memref {
    void *allocated;
    unsigned char *aligned;
    int64_t offset;
    int64_t dimensions_and_strides[];
};
struct ako_unranked_memref {
    int64_t rank;
    struct ako_ranked_memref *descriptor;
};

void memrefCopy(int64_t width, struct ako_unranked_memref *src, struct ako_unranked_memref *dst) {
    const int64_t rank = src->rank;
    struct ako_ranked_memref *s = src->descriptor, *d = dst->descriptor;
    const int64_t *sizes = s->dimensions_and_strides;
    const int64_t *ss = sizes + rank, *ds = d->dimensions_and_strides + rank;
    int64_t elements = 1;
    for (int64_t axis = 0; axis < rank; ++axis)
        elements *= sizes[axis];
    for (int64_t linear = 0; linear < elements; ++linear) {
        int64_t position = linear, so = s->offset, dest = d->offset;
        for (int64_t axis = rank; axis-- > 0;) {
            int64_t coord = position % sizes[axis];
            position /= sizes[axis];
            so += coord * ss[axis];
            dest += coord * ds[axis];
        }
        memcpy(d->aligned + dest * width, s->aligned + so * width, (size_t)width);
    }
}
