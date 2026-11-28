#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void), tl_release(void);

static void emit(FILE *f, const void *p, int n){const unsigned char *s=p; while(n--) fputc(*s++,f);}
static inline uint64_t cycles(void){uint64_t t; asm volatile("rdcycle %0":"=r"(t)::"memory"); return t;}
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
static _Alignas(64) unsigned char raw0[2056+128];
static struct { void *a,*p; long off,sz[2],st[2]; } d0={raw0+64,raw0+64,0,{2,257},{257,1}};
extern const unsigned char input0[];
static _Alignas(64) unsigned char raw1[1028+128];
static struct { void *a,*p; long off,sz[1],st[1]; } d1={raw1+64,raw1+64,0,{257},{1}};
extern const unsigned char input1[];
static _Alignas(64) unsigned char raw2[2056+128];
static struct { void *a,*p; long off,sz[2],st[2]; } d2={raw2+64,raw2+64,0,{2,257},{257,1}};
int main(int argc,char **argv){ if(argc!=2)return 1; FILE *f=fopen(argv[1],"wb"); if(!f)return 2;
for(unsigned seed=0; seed<3; ++seed) {
memset(raw0,0xa5,sizeof(raw0));
memcpy(raw0+64,input0+seed*2056,2056);
memset(raw1,0xa5,sizeof(raw1));
memcpy(raw1+64,input1+seed*1028,1028);
memset(raw2,0xa5,sizeof(raw2));
memset(raw2+64,0xff,2056);
if(!(tl_claim()&1))return 3;

uint64_t start=cycles();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t meta[3]={cycles()-start,0,1};
meta[1]=tl_release();
for(int j=0;j<64;j++)if(raw0[j]!=0xa5||raw0[64+2056+j]!=0xa5)meta[2]=0;
if(memcmp(raw0+64,input0+seed*2056,2056))meta[2]=0;
for(int j=0;j<64;j++)if(raw1[j]!=0xa5||raw1[64+1028+j]!=0xa5)meta[2]=0;
if(memcmp(raw1+64,input1+seed*1028,1028))meta[2]=0;
for(int j=0;j<64;j++)if(raw2[j]!=0xa5||raw2[64+2056+j]!=0xa5)meta[2]=0;
emit(f,meta,sizeof(meta));
emit(f,raw2+64,2056);
} return fclose(f)!=0;}
