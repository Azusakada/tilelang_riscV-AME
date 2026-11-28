#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[256];
static struct {void *a,*p; long offset,sz[3],st[3];} d0={b0+64,b0+64,0,{2,4,4},{16,4,1}};
static const unsigned char input0[]={0,0,0,0,0,0,128,63,0,0,0,64,0,0,64,64,0,0,128,64,0,0,160,64,0,0,192,64,0,0,224,64,0,0,0,65,0,0,16,65,0,0,32,65,0,0,48,65,0,0,64,65,0,0,80,65,0,0,96,65,0,0,112,65,0,0,128,65,0,0,136,65,0,0,144,65,0,0,152,65,0,0,160,65,0,0,168,65,0,0,176,65,0,0,184,65,0,0,192,65,0,0,200,65,0,0,208,65,0,0,216,65,0,0,224,65,0,0,232,65,0,0,240,65,0,0,248,65};
static _Alignas(64) unsigned char b1[160];
static struct {void *a,*p; long offset,sz[3],st[3];} d1={b1+64,b1+64,0,{2,2,2},{4,2,1}};
static _Alignas(64) unsigned char b2[192];
static struct {void *a,*p; long offset,sz[3],st[3];} d2={b2+64,b2+64,0,{2,2,2},{4,2,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,128);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,32);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,64);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+128+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,128)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+32+j]!=0xa5) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<32;++j) fputc(b1[64+j],f);
for(unsigned j=0;j<64;++j) fputc(b2[64+j],f);
return fclose(f)!=0;}
