#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[320];
static struct {void *a,*p; long offset,sz[2],st[2];} d0={b0+64,b0+64,0,{2,24},{24,1}};
static const unsigned char input0[]={0,0,0,0,205,204,204,61,205,204,76,62,154,153,153,62,205,204,204,62,0,0,0,63,154,153,25,63,51,51,51,63,205,204,76,63,102,102,102,63,0,0,128,63,205,204,140,63,154,153,153,63,102,102,166,63,51,51,179,63,0,0,192,63,205,204,204,63,154,153,217,63,102,102,230,63,51,51,243,63,0,0,0,64,102,102,6,64,205,204,12,64,51,51,19,64,154,153,25,64,0,0,32,64,102,102,38,64,205,204,44,64,51,51,51,64,154,153,57,64,0,0,64,64,102,102,70,64,205,204,76,64,51,51,83,64,154,153,89,64,0,0,96,64,102,102,102,64,205,204,108,64,51,51,115,64,154,153,121,64,0,0,128,64,51,51,131,64,102,102,134,64,154,153,137,64,205,204,140,64,0,0,144,64,51,51,147,64,102,102,150,64};
static _Alignas(64) unsigned char b1[140];
static struct {void *a,*p; long offset,sz[1],st[1];} d1={b1+64,b1+64,0,{3},{1}};
static const unsigned char input1[]={0,0,0,63,0,0,192,63,0,0,0,64};
static _Alignas(64) unsigned char b2[224];
static struct {void *a,*p; long offset,sz[1],st[1];} d2={b2+64,b2+64,0,{24},{1}};
static const unsigned char input2[]={0,0,0,0,205,204,204,61,205,204,76,62,154,153,153,62,205,204,204,62,0,0,0,63,154,153,25,63,51,51,51,63,205,204,76,63,102,102,102,63,0,0,128,63,205,204,140,63,154,153,153,63,102,102,166,63,51,51,179,63,0,0,192,63,205,204,204,63,154,153,217,63,102,102,230,63,51,51,243,63,0,0,0,64,102,102,6,64,205,204,12,64,51,51,19,64};
static _Alignas(64) unsigned char b3[160];
static struct {void *a,*p; long offset,sz[2],st[2];} d3={b3+64,b3+64,0,{2,4},{4,1}};
static _Alignas(64) unsigned char b4[160];
static struct {void *a,*p; long offset,sz[2],st[2];} d4={b4+64,b4+64,0,{2,4},{4,1}};
static _Alignas(64) unsigned char b5[256];
static struct {void *a,*p; long offset,sz[2],st[2];} d5={b5+64,b5+64,0,{2,16},{16,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,192);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,input1,12);
memset(b2,0xa5,sizeof(b2));
memcpy(b2+64,input2,96);
memset(b3,0xa5,sizeof(b3));
memset(b3+64,0xff,32);
memset(b4,0xa5,sizeof(b4));
memset(b4+64,0xff,32);
memset(b5,0xa5,sizeof(b5));
memset(b5+64,0xff,128);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3,&d4,&d5);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+192+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,192)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+12+j]!=0xa5) ok=0;
if(memcmp(b1+64,input1,12)) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+96+j]!=0xa5) ok=0;
if(memcmp(b2+64,input2,96)) ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5 || b3[64+32+j]!=0xa5) ok=0;
for(unsigned j=0;j<64;j++) if(b4[j]!=0xa5 || b4[64+32+j]!=0xa5) ok=0;
for(unsigned j=0;j<64;j++) if(b5[j]!=0xa5 || b5[64+128+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<32;++j) fputc(b3[64+j],f);
for(unsigned j=0;j<32;++j) fputc(b4[64+j],f);
for(unsigned j=0;j<128;++j) fputc(b5[64+j],f);
return fclose(f)!=0;}
