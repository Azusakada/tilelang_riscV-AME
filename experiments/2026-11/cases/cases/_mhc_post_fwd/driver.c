#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[192];
static struct {void *a,*p; long offset,sz[3],st[3];} d0={b0+64,b0+64,0,{1,4,4},{16,4,1}};
static const unsigned char input0[]={0,0,0,0,0,0,128,61,0,0,0,62,0,0,64,62,0,0,128,62,0,0,160,62,0,0,192,62,0,0,224,62,0,0,0,63,0,0,16,63,0,0,32,63,0,0,48,63,0,0,64,63,0,0,80,63,0,0,96,63,0,0,112,63};
static _Alignas(64) unsigned char b1[192];
static struct {void *a,*p; long offset,sz[3],st[3];} d1={b1+64,b1+64,0,{1,4,8},{32,8,1}};
static const unsigned char input1[]={0,0,0,62,128,62,192,62,0,63,32,63,64,63,96,63,128,63,144,63,160,63,176,63,192,63,208,63,224,63,240,63,0,64,8,64,16,64,24,64,32,64,40,64,48,64,56,64,64,64,72,64,80,64,88,64,96,64,104,64,112,64,120,64};
static _Alignas(64) unsigned char b2[144];
static struct {void *a,*p; long offset,sz[2],st[2];} d2={b2+64,b2+64,0,{1,4},{4,1}};
static const unsigned char input2[]={205,204,204,61,205,204,76,62,154,153,153,62,205,204,204,62};
static _Alignas(64) unsigned char b3[144];
static struct {void *a,*p; long offset,sz[2],st[2];} d3={b3+64,b3+64,0,{1,8},{8,1}};
static const unsigned char input3[]={0,0,128,63,0,64,64,64,128,64,160,64,192,64,224,64};
static _Alignas(64) unsigned char b4[192];
static struct {void *a,*p; long offset,sz[3],st[3];} d4={b4+64,b4+64,0,{1,4,8},{32,8,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,64);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,input1,64);
memset(b2,0xa5,sizeof(b2));
memcpy(b2+64,input2,16);
memset(b3,0xa5,sizeof(b3));
memcpy(b3+64,input3,16);
memset(b4,0xa5,sizeof(b4));
memset(b4+64,0xff,64);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3,&d4);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,64)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,input1,64)) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+16+j]!=0xa5) ok=0;
if(memcmp(b2+64,input2,16)) ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5 || b3[64+16+j]!=0xa5) ok=0;
if(memcmp(b3+64,input3,16)) ok=0;
for(unsigned j=0;j<64;j++) if(b4[j]!=0xa5 || b4[64+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<64;++j) fputc(b4[64+j],f);
return fclose(f)!=0;}
