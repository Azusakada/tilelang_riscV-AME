#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[256+128];
static struct {void *a,*p;long off,sz[4],st[4];} d0={b0+64,b0+64,0,{2,4,4,2},{32,8,2,1}};
static const unsigned char in0[]={0,0,0,0,0,0,128,63,0,0,0,64,0,0,64,64,0,0,128,64,0,0,160,64,0,0,192,64,0,0,224,64,0,0,0,65,0,0,16,65,0,0,32,65,0,0,48,65,0,0,64,65,0,0,80,65,0,0,96,65,0,0,112,65,0,0,128,65,0,0,136,65,0,0,144,65,0,0,152,65,0,0,160,65,0,0,168,65,0,0,176,65,0,0,184,65,0,0,192,65,0,0,200,65,0,0,208,65,0,0,216,65,0,0,224,65,0,0,232,65,0,0,240,65,0,0,248,65,0,0,0,66,0,0,4,66,0,0,8,66,0,0,12,66,0,0,16,66,0,0,20,66,0,0,24,66,0,0,28,66,0,0,32,66,0,0,36,66,0,0,40,66,0,0,44,66,0,0,48,66,0,0,52,66,0,0,56,66,0,0,60,66,0,0,64,66,0,0,68,66,0,0,72,66,0,0,76,66,0,0,80,66,0,0,84,66,0,0,88,66,0,0,92,66,0,0,96,66,0,0,100,66,0,0,104,66,0,0,108,66,0,0,112,66,0,0,116,66,0,0,120,66,0,0,124,66};
static _Alignas(64) unsigned char b1[32+128];
static struct {void *a,*p;long off,sz[4],st[4];} d1={b1+64,b1+64,0,{2,2,2,1},{4,2,1,1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,256);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,32);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[256+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,256))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[32+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<32;j++)fputc(b1[64+j],f);return fclose(f)!=0;}