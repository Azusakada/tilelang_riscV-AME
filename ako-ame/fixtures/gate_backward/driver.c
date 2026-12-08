#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void), tl_release(void);
extern void tl_set_fp32(void);

static void emit(FILE *f, const void *p, int n){const unsigned char *s=p; while(n--) fputc(*s++,f);}
static inline uint64_t cycles(void){uint64_t t; asm volatile("rdcycle %0":"=r"(t)::"memory"); return t;}
extern void _mlir_ciface_gate_backward(void *,void *,void *,void *,void *,void *,void *,void *,void *,void *,void *,void *,void *);
extern const unsigned char buf0[], buf1[], buf2[], buf3[], buf4[], buf5[], buf6[], buf7[], buf8[];
// Strided memref descriptors: allocated, aligned, offset, sizes, strides.
typedef struct { const void *a,*p; long off,sz[3],st[3]; } R3;
typedef struct { const void *a,*p; long off,sz[2],st[2]; } R2;
#define IN3(n) {n,n,0,{2,4,1024},{4096,1024,1}}
#define IN2(n,a,b) {n,n,0,{a,b},{b,1}}
// 9 read-only inputs: dy, x, k, v, w, dot, gate, rx, rk.
static const R3 d0=IN3(buf0), d1=IN3(buf1), d2=IN3(buf2);
static const R2 d3=IN2(buf3,2,1024), d4=IN2(buf4,4,1024);
static const R2 d5=IN2(buf5,2,4), d6=IN2(buf6,2,4), d7=IN2(buf7,2,4), d8=IN2(buf8,2,4);
// 4 outputs: dx, dk, dv, dw_by_block, each bracketed by 64-byte 0xa5 canaries.
static _Alignas(64) unsigned char raw9[16384+128];
static const R3 d9={raw9+64,raw9+64,0,{2,4,1024},{4096,1024,1}};
static _Alignas(64) unsigned char raw10[16384+128];
static const R3 d10={raw10+64,raw10+64,0,{2,4,1024},{4096,1024,1}};
static _Alignas(64) unsigned char raw11[4096+128];
static const R2 d11={raw11+64,raw11+64,0,{2,1024},{1024,1}};
static _Alignas(64) unsigned char raw12[32768+128];
static const R3 d12={raw12+64,raw12+64,0,{2,4,1024},{4096,1024,1}};

static int intact(const unsigned char *raw,int bytes){for(int j=0;j<64;j++)if(raw[j]!=0xa5||raw[64+bytes+j]!=0xa5)return 0; return 1;}
int main(int argc,char **argv){ if(argc!=2)return 1;
// Copy the descriptors to the stack, as the SG2044 harness does, so the
// kernel sees stack-resident arguments at the same depth.
R3 s0=d0,s1=d1,s2=d2,s9=d9,s10=d10,s12=d12; R2 s3=d3,s4=d4,s5=d5,s6=d6,s7=d7,s8=d8,s11=d11;
memset(raw9,0xa5,sizeof(raw9)); memset(raw9+64,0xff,16384);
memset(raw10,0xa5,sizeof(raw10)); memset(raw10+64,0xff,16384);
memset(raw11,0xa5,sizeof(raw11)); memset(raw11+64,0xff,4096);
memset(raw12,0xa5,sizeof(raw12)); memset(raw12+64,0xff,32768);
if(!(tl_claim()&1))return 3;
tl_set_fp32();

uint64_t start=cycles();
_mlir_ciface_gate_backward(&s0,&s1,&s2,&s3,&s4,&s5,&s6,&s7,&s8,&s9,&s10,&s11,&s12);
uint64_t meta[3]={cycles()-start,0,1};
meta[1]=tl_release();
meta[2]=intact(raw9,16384)&&intact(raw10,16384)&&intact(raw11,4096)&&intact(raw12,32768);
FILE *f=fopen(argv[1],"wb"); if(!f)return 2;
emit(f,meta,sizeof(meta));
emit(f,raw9+64,16384); emit(f,raw10+64,16384); emit(f,raw11+64,4096); emit(f,raw12+64,32768);
return fclose(f)!=0;}
