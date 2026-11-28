#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
static inline uint64_t ticks(void){uint64_t n;asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
static _Alignas(64) unsigned char b0[288];
static struct {void *a,*p; long offset,sz[2],st[2];} d0={b0+64,b0+64,0,{5,16},{16,1}};
static const unsigned char input0[]={0,0,128,63,0,64,64,64,128,64,160,64,192,64,224,64,0,65,16,65,32,65,48,65,64,65,80,65,96,65,112,65,128,65,136,65,144,65,152,65,160,65,168,65,176,65,184,65,192,65,200,65,208,65,216,65,224,65,232,65,240,65,248,65,0,66,4,66,8,66,12,66,16,66,20,66,24,66,28,66,32,66,36,66,40,66,44,66,48,66,52,66,56,66,60,66,64,66,68,66,72,66,76,66,80,66,84,66,88,66,92,66,96,66,100,66,104,66,108,66,112,66,116,66,120,66,124,66,128,66,130,66,132,66,134,66,136,66,138,66,140,66,142,66,144,66,146,66,148,66,150,66,152,66,154,66,156,66,158,66};
static _Alignas(64) unsigned char b1[608];
static struct {void *a,*p; long offset,sz[3],st[3];} d1={b1+64,b1+64,0,{5,3,16},{48,16,1}};
extern void _mlir_ciface_tilelang_entry(void *,void *);
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,input0,160);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,480);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5 || b0[64+160+j]!=0xa5) ok=0;
if(memcmp(b0+64,input0,160)) ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5 || b1[64+480+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++) fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<480;++j) fputc(b1[64+j],f);
return fclose(f)!=0;}
