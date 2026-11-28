#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[64+128];
static struct {void *a,*p;long off,sz[2],st[2];} d0={b0+64,b0+64,0,{2,8},{8,1}};
static const unsigned char in0[]={0,0,128,191,222,221,93,191,188,187,59,191,153,153,25,191,238,238,238,190,170,170,170,190,202,204,76,190,130,136,136,189,130,136,136,61,202,204,76,62,170,170,170,62,238,238,238,62,153,153,25,63,188,187,59,63,222,221,93,63,0,0,128,63};
static _Alignas(64) unsigned char b1[32+128];
static struct {void *a,*p;long off,sz[2],st[2];} d1={b1+64,b1+64,0,{2,4},{4,1}};
static const unsigned char in1[]={0,0,0,63,37,73,18,63,73,146,36,63,110,219,54,63,146,36,73,63,183,109,91,63,219,182,109,63,0,0,128,63};
static _Alignas(64) unsigned char b2[256+128];
static struct {void *a,*p;long off,sz[2],st[2];} d2={b2+64,b2+64,0,{2,32},{32,1}};
static const unsigned char in2[]={0,0,0,192,126,223,247,191,252,190,239,191,122,158,231,191,248,125,223,191,118,93,215,191,244,60,207,191,114,28,199,191,240,251,190,191,109,219,182,191,235,186,174,191,105,154,166,191,231,121,158,191,101,89,150,191,227,56,142,191,97,24,134,191,190,239,123,191,186,174,107,191,182,109,91,191,178,44,75,191,174,235,58,191,169,170,42,191,165,105,26,191,161,40,10,191,58,207,243,190,50,77,211,190,42,203,178,190,33,73,146,190,50,142,99,190,34,138,34,190,34,12,195,189,2,8,2,189,2,8,2,61,34,12,195,61,34,138,34,62,50,142,99,62,33,73,146,62,42,203,178,62,50,77,211,62,58,207,243,62,161,40,10,63,165,105,26,63,169,170,42,63,174,235,58,63,178,44,75,63,182,109,91,63,186,174,107,63,190,239,123,63,97,24,134,63,227,56,142,63,101,89,150,63,231,121,158,63,105,154,166,63,235,186,174,63,109,219,182,63,240,251,190,63,114,28,199,63,244,60,207,63,118,93,215,63,248,125,223,63,122,158,231,63,252,190,239,63,126,223,247,63,0,0,0,64};
static _Alignas(64) unsigned char b3[256+128];
static struct {void *a,*p;long off,sz[2],st[2];} d3={b3+64,b3+64,0,{2,32},{32,1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,64);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,in1,32);
memset(b2,0xa5,sizeof(b2));
memcpy(b2+64,in2,256);
memset(b3,0xa5,sizeof(b3));
memset(b3+64,0xff,256);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[64+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,64))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[32+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,in1,32))ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5||b2[256+64+j]!=0xa5) ok=0;
if(memcmp(b2+64,in2,256))ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5||b3[256+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<256;j++)fputc(b3[64+j],f);return fclose(f)!=0;}