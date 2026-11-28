#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[257+128];
static struct {void *a,*p;long off,sz[1],st[1];} d0={b0+64,b0+64,0,{257},{1}};
static const unsigned char in0[]={128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,127};
static _Alignas(64) unsigned char b1[4+128];
static struct {void *a,*p;long off,sz[1],st[1];} d1={b1+64,b1+64,0,{1},{1}};
static const unsigned char in1[]={0,0,0,61};
static _Alignas(64) unsigned char b2[514+128];
static struct {void *a,*p;long off,sz[1],st[1];} d2={b2+64,b2+64,0,{257},{1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,257);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,in1,4);
memset(b2,0xa5,sizeof(b2));
memset(b2+64,0xff,514);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[257+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,257))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[4+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,in1,4))ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5||b2[514+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<514;j++)fputc(b2[64+j],f);return fclose(f)!=0;}