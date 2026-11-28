#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[25+128];
static struct {void *a,*p;long off,sz[1],st[1];} d0={b0+64,b0+64,0,{25},{1}};
static const unsigned char in0[]={230,239,74,129,3,208,68,205,73,182,81,248,162,218,91,10,185,70,144,246,210,42,176,246,131};
static _Alignas(64) unsigned char b1[20+128];
static struct {void *a,*p;long off,sz[1],st[1];} d1={b1+64,b1+64,0,{5},{1}};
static const unsigned char in1[]={248,30,130,60,212,234,44,60,90,180,72,61,253,238,177,60,89,162,214,60};
static _Alignas(64) unsigned char b2[50+128];
static struct {void *a,*p;long off,sz[1],st[1];} d2={b2+64,b2+64,0,{25},{1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,25);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,in1,20);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,50);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[25+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,25))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[20+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,in1,20))ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5||b2[50+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<50;j++)fputc(b2[64+j],f);return fclose(f)!=0;}