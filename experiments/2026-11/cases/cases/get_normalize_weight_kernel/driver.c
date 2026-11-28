#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[208];
static struct {void *a,*p; long offset,sz[2],st[2];} d0={b0+64,b0+64,0,{5,4},{4,1}};
static const unsigned char input0[]={205,204,76,62,154,153,153,62,205,204,204,62,0,0,0,63,51,51,51,63,205,204,204,61,205,204,76,62,154,153,153,62,205,204,76,63,154,153,25,63,205,204,204,62,205,204,76,62,0,0,128,63,0,0,0,63,0,0,128,62,0,0,0,62,102,102,102,63,205,204,76,63,51,51,51,63,154,153,25,63};
static _Alignas(64) unsigned char b1[148];
static struct {void *a,*p; long offset,sz[1],st[1];} d1={b1+64,b1+64,0,{5},{1}};
static _Alignas(64) unsigned char b2[208];
static struct {void *a,*p; long offset,sz[2],st[2];} d2={b2+64,b2+64,0,{5,4},{4,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,80);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,20);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,80);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+80+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,80)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+20+j]!=0xa5) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+80+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<20;++j) fputc(b1[64+j],f);
for(unsigned j=0;j<80;++j) fputc(b2[64+j],f);
return fclose(f)!=0;}
