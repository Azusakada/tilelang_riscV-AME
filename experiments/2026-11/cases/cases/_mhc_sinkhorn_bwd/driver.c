#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[320];
static struct {void *a,*p; long offset,sz[3],st[3];} d0={b0+64,b0+64,0,{3,4,4},{16,4,1}};
static const unsigned char input0[]={165,38,59,190,89,201,6,190,43,171,127,60,11,95,215,61,164,225,199,189,15,254,115,62,114,181,38,190,57,187,22,190,77,177,143,190,101,244,235,59,152,0,80,188,174,93,10,62,47,63,160,188,237,226,188,62,224,151,114,190,235,172,141,62,80,251,147,62,175,100,47,62,135,33,227,62,226,73,214,61,138,252,141,61,103,167,33,189,226,250,87,190,224,221,130,62,8,15,13,189,51,139,214,61,211,137,57,60,100,156,174,61,167,133,235,61,212,108,3,190,103,239,225,190,188,195,25,190,113,115,14,59,189,191,138,189,31,73,137,190,141,196,239,189,104,159,219,61,171,226,214,61,213,183,105,62,214,57,41,60,131,92,24,62,198,65,197,189,59,238,86,190,98,91,247,61,239,92,176,190,238,134,41,190,111,172,136,62,196,14,198,61};
static _Alignas(64) unsigned char b1[320];
static struct {void *a,*p; long offset,sz[3],st[3];} d1={b1+64,b1+64,0,{3,4,4},{16,4,1}};
static const unsigned char input1[]={236,80,197,62,67,76,152,62,134,119,56,62,251,154,215,190,171,240,10,62,183,213,124,190,159,31,13,188,98,81,164,190,153,9,26,190,72,212,168,62,95,194,160,189,182,186,143,190,241,17,21,190,122,36,229,189,78,117,29,190,25,38,28,62,91,44,168,62,252,189,2,189,232,187,203,189,70,14,180,61,232,67,27,190,231,214,92,62,3,1,36,62,118,24,172,62,123,251,130,62,243,192,132,62,13,12,250,61,90,173,136,62,36,191,61,189,103,214,8,60,40,23,78,189,90,25,48,62,103,202,141,190,222,109,50,190,59,251,54,189,151,219,175,62,247,156,130,61,11,226,173,189,51,114,122,61,245,162,30,190,211,126,159,190,2,232,75,62,30,46,52,190,104,58,246,189,30,121,130,190,138,95,217,62,101,219,124,190,123,217,199,189};
static _Alignas(64) unsigned char b2[320];
static struct {void *a,*p; long offset,sz[3],st[3];} d2={b2+64,b2+64,0,{3,4,4},{16,4,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,192);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,input1,192);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,192);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+192+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,192)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+192+j]!=0xa5) ok=0;
if(memcmp(b1+64,input1,192)) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+192+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<192;++j) fputc(b2[64+j],f);
return fclose(f)!=0;}
