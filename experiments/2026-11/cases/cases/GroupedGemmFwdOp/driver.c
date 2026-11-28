#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[160];
static struct {void *a,*p; long offset,sz[2],st[2];} d0={b0+64,b0+64,0,{2,4},{4,1}};
static const unsigned char input0[]={0,0,0,191,110,219,182,190,182,109,91,190,34,73,146,189,34,73,146,61,182,109,91,62,110,219,182,62,0,0,0,63};
static _Alignas(64) unsigned char b1[256];
static struct {void *a,*p; long offset,sz[3],st[3];} d1={b1+64,b1+64,0,{2,4,4},{16,4,1}};
static const unsigned char input1[]={205,204,204,190,76,150,191,190,203,95,178,190,75,41,165,190,202,242,151,190,73,188,138,190,144,11,123,190,143,158,96,190,141,49,70,190,139,196,43,190,138,87,17,190,16,213,237,189,13,251,184,189,10,33,132,189,13,142,30,189,26,104,83,188,26,104,83,60,13,142,30,61,10,33,132,61,13,251,184,61,16,213,237,61,138,87,17,62,139,196,43,62,141,49,70,62,143,158,96,62,144,11,123,62,73,188,138,62,202,242,151,62,75,41,165,62,203,95,178,62,76,150,191,62,205,204,204,62};
static _Alignas(64) unsigned char b2[160];
static struct {void *a,*p; long offset,sz[2],st[2];} d2={b2+64,b2+64,0,{2,4},{4,1}};
static _Alignas(64) unsigned char b3[136];
static struct {void *a,*p; long offset,sz[1],st[1];} d3={b3+64,b3+64,0,{2},{1}};
static const unsigned char input3[]={1,0,0,0,1,0,0,0};
static _Alignas(64) unsigned char b4[136];
static struct {void *a,*p; long offset,sz[1],st[1];} d4={b4+64,b4+64,0,{2},{1}};
static const unsigned char input4[]={0,0,0,0,1,0,0,0};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,32);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,input1,128);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,32);
memset(b3,0xa5,sizeof(b3));
memcpy(b3+64,input3,8);
memset(b4,0xa5,sizeof(b4));
memcpy(b4+64,input4,8);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3,&d4);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+32+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,32)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+128+j]!=0xa5) ok=0;
if(memcmp(b1+64,input1,128)) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+32+j]!=0xa5) ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5 || b3[64+8+j]!=0xa5) ok=0;
if(memcmp(b3+64,input3,8)) ok=0;
for(unsigned j=0;j<64;j++) if(b4[j]!=0xa5 || b4[64+8+j]!=0xa5) ok=0;
if(memcmp(b4+64,input4,8)) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<32;++j) fputc(b2[64+j],f);
return fclose(f)!=0;}
