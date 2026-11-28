#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[128+128];
static struct {void *a,*p;long off,sz[3],st[3];} d0={b0+64,b0+64,0,{1,4,8},{32,8,1}};
static const unsigned char in0[]={0,0,0,191,223,123,239,190,190,247,222,190,157,115,206,190,124,239,189,190,91,107,173,190,58,231,156,190,25,99,140,190,240,189,119,190,174,181,86,190,108,173,53,190,42,165,20,190,208,57,231,189,76,41,165,189,144,49,70,189,16,33,132,188,16,33,132,60,144,49,70,61,76,41,165,61,208,57,231,61,42,165,20,62,108,173,53,62,174,181,86,62,240,189,119,62,25,99,140,62,58,231,156,62,91,107,173,62,124,239,189,62,157,115,206,62,190,247,222,62,223,123,239,62,0,0,0,63};
static _Alignas(64) unsigned char b1[192+128];
static struct {void *a,*p;long off,sz[2],st[2];} d1={b1+64,b1+64,0,{4,12},{12,1}};
static const unsigned char in1[]={0,0,128,190,180,81,95,190,104,163,62,190,27,245,29,190,60,27,117,190,240,108,84,190,164,190,51,190,87,16,19,190,120,54,106,190,44,136,73,190,224,217,40,190,147,43,8,190,158,141,250,189,6,49,185,189,220,168,111,189,86,223,217,188,22,196,228,189,126,103,163,189,203,21,68,189,53,185,130,188,142,250,206,189,246,157,141,189,187,130,24,189,82,76,174,187,82,76,174,59,187,130,24,61,246,157,141,61,142,250,206,61,53,185,130,60,203,21,68,61,126,103,163,61,22,196,228,61,86,223,217,60,220,168,111,61,6,49,185,61,158,141,250,61,147,43,8,62,224,217,40,62,44,136,73,62,120,54,106,62,87,16,19,62,164,190,51,62,240,108,84,62,60,27,117,62,27,245,29,62,104,163,62,62,180,81,95,62,0,0,128,62};
static _Alignas(64) unsigned char b2[128+128];
static struct {void *a,*p;long off,sz[3],st[3];} d2={b2+64,b2+64,0,{1,4,8},{32,8,1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,128);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,in1,192);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,128);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[128+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,128))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[192+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,in1,192))ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5||b2[128+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<128;j++)fputc(b2[64+j],f);return fclose(f)!=0;}