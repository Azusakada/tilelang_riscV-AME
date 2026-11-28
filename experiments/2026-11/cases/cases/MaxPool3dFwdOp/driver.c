#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[216+128];
static struct {void *a,*p;long off,sz[4],st[4];} d0={b0+64,b0+64,0,{2,3,3,3},{27,9,3,1}};
static const unsigned char in0[]={103,77,116,190,14,246,139,191,248,150,31,62,217,49,51,62,189,218,115,191,46,82,11,191,27,105,153,63,109,218,117,63,128,191,141,191,3,31,87,191,200,57,3,187,41,99,101,62,211,105,96,63,85,181,9,191,178,78,153,190,65,129,122,63,12,120,202,63,91,4,135,190,165,52,81,191,28,188,182,63,160,63,225,63,184,100,150,63,240,91,135,62,174,48,47,191,26,149,166,63,229,34,49,188,121,210,23,191,4,55,52,63,91,167,243,190,193,10,201,189,140,203,87,62,153,18,125,190,136,20,15,191,164,151,6,63,13,240,73,191,151,79,178,61,148,67,129,190,81,81,105,63,130,106,61,63,106,220,39,191,160,52,52,191,150,237,14,62,204,209,92,191,183,229,165,63,174,116,50,62,101,3,87,191,221,133,31,192,107,84,215,191,2,162,94,63,46,104,48,191,120,162,161,191,82,62,55,191,181,38,217,191,180,165,18,62};
static _Alignas(64) unsigned char b1[64+128];
static struct {void *a,*p;long off,sz[4],st[4];} d1={b1+64,b1+64,0,{2,2,2,2},{8,4,2,1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,216);
memset(b1,0xa5,sizeof(b1));
memset(b1+64,0xff,64);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[216+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,216))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[64+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<64;j++)fputc(b1[64+j],f);return fclose(f)!=0;}