#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[268];
static struct {void *a,*p; long offset,sz[3],st[3];} d0={b0+64,b0+64,0,{2,5,7},{35,7,1}};
static const unsigned char input0[]={70,54,178,44,149,156,217,170,139,171,205,56,22,64,79,61,246,186,57,190,229,186,33,176,218,61,81,52,111,189,14,186,144,182,180,52,228,170,163,187,65,189,228,54,88,189,173,60,187,59,14,191,236,191,194,157,113,58,88,58,51,185,130,40,131,188,130,58,96,52,34,182,135,60,240,175,9,185,153,184,27,187,227,57,245,56,65,54,50,60,171,53,103,39,0,188,125,185,48,64,234,57,212,169,19,191,230,177,13,62,109,183,248,176,245,191,213,185,164,56,66,65,89,63,229,53,233,185,159,181,6,55,71,191,119,60,74,58,94,65};
static _Alignas(64) unsigned char b1[152];
static struct {void *a,*p; long offset,sz[3],st[3];} d1={b1+64,b1+64,0,{2,3,2},{6,2,1}};
static _Alignas(64) unsigned char b2[224];
static struct {void *a,*p; long offset,sz[3],st[3];} d2={b2+64,b2+64,0,{2,3,2},{6,2,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,140);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,24);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,96);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+140+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,140)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+24+j]!=0xa5) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+96+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<24;++j) fputc(b1[64+j],f);
for(unsigned j=0;j<96;++j) fputc(b2[64+j],f);
return fclose(f)!=0;}
