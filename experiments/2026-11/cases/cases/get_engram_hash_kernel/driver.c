#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[212];
static struct {void *a,*p; long offset,sz[2],st[2];} d0={b0+64,b0+64,0,{7,3},{3,1}};
static const unsigned char input0[]={80,3,0,0,231,1,0,0,45,1,0,0,32,2,0,0,102,1,0,0,211,3,0,0,186,1,0,0,3,2,0,0,192,3,0,0,255,1,0,0,250,0,0,0,9,2,0,0,199,0,0,0,139,1,0,0,53,2,0,0,151,2,0,0,39,0,0,0,175,2,0,0,170,1,0,0,92,3,0,0,244,1,0,0};
static _Alignas(64) unsigned char b1[176];
static struct {void *a,*p; long offset,sz[2],st[2];} d1={b1+64,b1+64,0,{2,3},{3,1}};
static const unsigned char input1[]={19,3,0,0,0,0,0,0,128,3,0,0,0,0,0,0,54,3,0,0,0,0,0,0,47,0,0,0,0,0,0,0,102,1,0,0,0,0,0,0,230,0,0,0,0,0,0,0};
static _Alignas(64) unsigned char b2[256];
static struct {void *a,*p; long offset,sz[3],st[3];} d2={b2+64,b2+64,0,{2,2,8},{16,8,1}};
static const unsigned char input2[]={134,0,0,0,179,0,0,0,183,0,0,0,175,0,0,0,106,0,0,0,146,0,0,0,161,0,0,0,166,0,0,0,120,0,0,0,119,0,0,0,171,0,0,0,193,0,0,0,180,0,0,0,128,0,0,0,142,0,0,0,198,0,0,0,167,0,0,0,111,0,0,0,121,0,0,0,151,0,0,0,182,0,0,0,120,0,0,0,188,0,0,0,182,0,0,0,132,0,0,0,162,0,0,0,188,0,0,0,118,0,0,0,103,0,0,0,151,0,0,0,181,0,0,0,155,0,0,0};
static _Alignas(64) unsigned char b3[256];
static struct {void *a,*p; long offset,sz[2],st[2];} d3={b3+64,b3+64,0,{2,16},{16,1}};
static const unsigned char input3[]={0,0,0,0,134,0,0,0,57,1,0,0,240,1,0,0,159,2,0,0,9,3,0,0,155,3,0,0,60,4,0,0,226,4,0,0,90,5,0,0,209,5,0,0,124,6,0,0,61,7,0,0,241,7,0,0,113,8,0,0,255,8,0,0,0,0,0,0,167,0,0,0,22,1,0,0,143,1,0,0,38,2,0,0,220,2,0,0,84,3,0,0,16,4,0,0,198,4,0,0,74,5,0,0,236,5,0,0,168,6,0,0,30,7,0,0,133,7,0,0,28,8,0,0,209,8,0,0};
static _Alignas(64) unsigned char b4[1024];
static struct {void *a,*p; long offset,sz[3],st[3];} d4={b4+64,b4+64,0,{2,7,16},{112,16,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,84);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,input1,48);
memset(b2,0xa5,sizeof(b2));
memcpy(b2+64,input2,128);
memset(b3,0xa5,sizeof(b3));
memcpy(b3+64,input3,128);
memset(b4,0xa5,sizeof(b4));
memset(b4+64,0xff,896);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3,&d4);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+84+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,84)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+48+j]!=0xa5) ok=0;
if(memcmp(b1+64,input1,48)) ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5 || b2[64+128+j]!=0xa5) ok=0;
if(memcmp(b2+64,input2,128)) ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5 || b3[64+128+j]!=0xa5) ok=0;
if(memcmp(b3+64,input3,128)) ok=0;
for(unsigned j=0;j<64;j++) if(b4[j]!=0xa5 || b4[64+896+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<896;++j) fputc(b4[64+j],f);
return fclose(f)!=0;}
