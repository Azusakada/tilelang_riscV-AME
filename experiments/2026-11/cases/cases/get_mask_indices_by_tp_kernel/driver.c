#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[192];
static struct {void *a,*p; long offset,sz[2],st[2];} d0={b0+64,b0+64,0,{2,4},{4,1}};
static const unsigned char input0[]={0,0,0,0,0,0,0,0,5,0,0,0,0,0,0,0,8,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,3,0,0,0,0,0,0,0,7,0,0,0,0,0,0,0,12,0,0,0,0,0,0,0,15,0,0,0,0,0,0,0};
static _Alignas(64) unsigned char b1[192];
static struct {void *a,*p; long offset,sz[2],st[2];} d1={b1+64,b1+64,0,{2,4},{4,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,int32_t,int32_t,int32_t,int32_t);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,64);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,64);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,(int32_t)(4),(int32_t)(8),(int32_t)(2),(int32_t)(1));
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,64)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<64;++j) fputc(b1[64+j],f);
return fclose(f)!=0;}
