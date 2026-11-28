#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *,void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[256+128];
static struct {void *a,*p;long off,sz[1],st[1];} d0={b0+64,b0+64,0,{64},{1}};
static const unsigned char in0[]={0,0,128,191,126,223,119,191,252,190,111,191,122,158,103,191,248,125,95,191,118,93,87,191,244,60,79,191,114,28,71,191,240,251,62,191,109,219,54,191,235,186,46,191,105,154,38,191,231,121,30,191,101,89,22,191,227,56,14,191,97,24,6,191,190,239,251,190,186,174,235,190,182,109,219,190,178,44,203,190,174,235,186,190,169,170,170,190,165,105,154,190,161,40,138,190,58,207,115,190,50,77,83,190,42,203,50,190,33,73,18,190,50,142,227,189,34,138,162,189,34,12,67,189,2,8,130,188,2,8,130,60,34,12,67,61,34,138,162,61,50,142,227,61,33,73,18,62,42,203,50,62,50,77,83,62,58,207,115,62,161,40,138,62,165,105,154,62,169,170,170,62,174,235,186,62,178,44,203,62,182,109,219,62,186,174,235,62,190,239,251,62,97,24,6,63,227,56,14,63,101,89,22,63,231,121,30,63,105,154,38,63,235,186,46,63,109,219,54,63,240,251,62,63,114,28,71,63,244,60,79,63,118,93,87,63,248,125,95,63,122,158,103,63,252,190,111,63,126,223,119,63,0,0,128,63};
static _Alignas(64) unsigned char b1[64+128];
static struct {void *a,*p;long off,sz[2],st[2];} d1={b1+64,b1+64,0,{8,2},{2,1}};
static const unsigned char in1[]={152,184,126,63,237,186,124,63,106,212,121,63,187,7,118,63,95,88,113,63,167,202,107,63,178,99,101,63,102,41,94,63,107,34,86,63,38,86,77,63,179,204,67,63,218,142,57,63,13,166,46,63,86,28,35,63,89,252,22,63,65,81,10,63};
static _Alignas(64) unsigned char b2[64+128];
static struct {void *a,*p;long off,sz[2],st[2];} d2={b2+64,b2+64,0,{8,2},{2,1}};
static const unsigned char in2[]={119,117,204,61,80,36,35,62,150,119,95,62,125,126,141,62,210,190,170,62,216,97,199,62,42,77,227,62,18,103,254,62,76,75,12,63,205,225,24,63,115,235,36,63,40,93,48,63,95,44,59,63,37,79,69,63,33,188,78,63,164,106,87,63};
static _Alignas(64) unsigned char b3[16+128];
static struct {void *a,*p;long off,sz[1],st[1];} d3={b3+64,b3+64,0,{4},{1}};
static const unsigned char in3[]={0,0,0,0,3,0,0,0,1,0,0,0,6,0,0,0};
static _Alignas(64) unsigned char b4[4+128];
static struct {void *a,*p;long off,sz[1],st[1];} d4={b4+64,b4+64,0,{1},{1}};
static const unsigned char in4[]={0,0,0,0};
static _Alignas(64) unsigned char b5[256+128];
static struct {void *a,*p;long off,sz[1],st[1];} d5={b5+64,b5+64,0,{64},{1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,256);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,in1,64);
memset(b2,0xa5,sizeof(b2));
memcpy(b2+64,in2,64);
memset(b3,0xa5,sizeof(b3));
memcpy(b3+64,in3,16);
memset(b4,0xa5,sizeof(b4));
memcpy(b4+64,in4,4);
memset(b5,0xa5,sizeof(b5));
memset(b5+64,0xff,256);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3,&d4,&d5);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[256+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,256))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[64+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,in1,64))ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5||b2[64+64+j]!=0xa5) ok=0;
if(memcmp(b2+64,in2,64))ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5||b3[16+64+j]!=0xa5) ok=0;
if(memcmp(b3+64,in3,16))ok=0;
for(unsigned j=0;j<64;j++) if(b4[j]!=0xa5||b4[4+64+j]!=0xa5) ok=0;
if(memcmp(b4+64,in4,4))ok=0;
for(unsigned j=0;j<64;j++) if(b5[j]!=0xa5||b5[256+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<256;j++)fputc(b5[64+j],f);return fclose(f)!=0;}