#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern uint64_t tl_claim(void),tl_release(void);
extern void _mlir_ciface_tilelang_entry(void *,void *,void *,void *,void *,void *);
static uint64_t ticks(void){uint64_t t;asm volatile("rdcycle %0":"=r"(t)::"memory");return t;}
static _Alignas(64) unsigned char b0[114+128];
static struct {void *a,*p;long off,sz[2],st[2];} d0={b0+64,b0+64,0,{3,19},{19,1}};
static const unsigned char in0[]={57,173,128,175,241,49,169,48,143,54,68,172,177,51,21,57,45,47,173,169,55,47,106,176,195,159,179,183,32,56,34,174,162,170,91,171,28,32,169,179,3,181,77,179,254,173,31,171,4,183,252,49,8,174,36,172,27,58,31,58,177,56,109,181,0,53,51,35,76,175,61,53,165,173,109,49,205,170,74,50,92,54,215,174,206,180,137,183,206,175,202,43,98,48,21,182,162,52,92,179,80,44,136,181,140,177,146,181,219,182,97,174,58,33};
static _Alignas(64) unsigned char b1[114+128];
static struct {void *a,*p;long off,sz[2],st[2];} d1={b1+64,b1+64,0,{3,19},{19,1}};
static const unsigned char in1[]={197,60,160,60,26,61,96,60,96,58,115,60,152,60,196,58,29,60,6,60,14,59,57,60,216,58,178,59,211,59,225,59,26,60,236,57,238,59,75,60,7,59,185,59,235,59,96,60,23,60,110,60,112,59,200,58,98,60,60,60,217,59,102,60,228,59,150,60,12,59,87,60,76,60,90,60,223,58,70,60,11,60,178,59,163,58,195,59,51,60,154,60,95,60,156,59,16,60,38,60,100,60,79,60,244,59,173,59,214,59,149,59,136,59};
static _Alignas(64) unsigned char b2[114+128];
static struct {void *a,*p;long off,sz[2],st[2];} d2={b2+64,b2+64,0,{3,19},{19,1}};
static const unsigned char in2[]={189,28,246,43,188,177,191,178,98,179,80,43,234,25,160,158,172,42,240,37,146,173,87,172,41,41,238,40,210,40,91,39,68,173,147,45,255,175,11,48,56,48,109,170,142,43,125,169,139,170,30,49,154,44,68,173,61,46,151,169,128,49,39,172,215,174,236,158,49,169,2,40,142,165,31,44,32,174,130,173,54,32,174,171,169,44,181,52,240,173,43,173,43,43,233,46,186,41,219,175,63,172,228,44,193,173,176,43,153,173,137,177,192,47};
static _Alignas(64) unsigned char b3[114+128];
static struct {void *a,*p;long off,sz[2],st[2];} d3={b3+64,b3+64,0,{3,19},{19,1}};
static const unsigned char in3[]={243,178,238,183,222,43,48,56,144,175,41,40,244,176,26,175,117,176,9,156,187,172,149,181,202,45,133,162,141,172,209,43,155,170,142,175,32,176,49,181,192,54,124,41,121,55,201,41,115,51,249,51,152,181,92,178,202,47,102,170,125,167,223,52,254,50,160,176,153,180,121,177,248,173,148,172,255,165,209,45,52,184,190,48,49,37,187,180,156,171,43,40,253,48,45,171,102,48,70,48,180,43,155,176,148,54,60,173,132,181,75,181,168,48};
static _Alignas(64) unsigned char b4[2+128];
static struct {void *a,*p;long off,sz[1],st[1];} d4={b4+64,b4+64,0,{1},{1}};
static const unsigned char in4[]={0,0};
static _Alignas(64) unsigned char b5[114+128];
static struct {void *a,*p;long off,sz[2],st[2];} d5={b5+64,b5+64,0,{3,19},{19,1}};
int main(int argc,char **argv){if(argc!=2)return 1;
memset(b0,0xa5,sizeof(b0));
memcpy(b0+64,in0,114);
memset(b1,0xa5,sizeof(b1));
memcpy(b1+64,in1,114);
memset(b2,0xa5,sizeof(b2));
memcpy(b2+64,in2,114);
memset(b3,0xa5,sizeof(b3));
memcpy(b3+64,in3,114);
memset(b4,0xa5,sizeof(b4));
memcpy(b4+64,in4,2);
memset(b5,0xa5,sizeof(b5));
memset(b5+64,0xff,114);
if(!(tl_claim()&1))return 2;
uint64_t start=ticks();
_mlir_ciface_tilelang_entry(&d0,&d1,&d2,&d3,&d4,&d5);
uint64_t elapsed=ticks()-start,status=tl_release(),ok=1;
for(unsigned j=0;j<64;j++) if(b0[j]!=0xa5||b0[114+64+j]!=0xa5) ok=0;
if(memcmp(b0+64,in0,114))ok=0;
for(unsigned j=0;j<64;j++) if(b1[j]!=0xa5||b1[114+64+j]!=0xa5) ok=0;
if(memcmp(b1+64,in1,114))ok=0;
for(unsigned j=0;j<64;j++) if(b2[j]!=0xa5||b2[114+64+j]!=0xa5) ok=0;
if(memcmp(b2+64,in2,114))ok=0;
for(unsigned j=0;j<64;j++) if(b3[j]!=0xa5||b3[114+64+j]!=0xa5) ok=0;
if(memcmp(b3+64,in3,114))ok=0;
for(unsigned j=0;j<64;j++) if(b4[j]!=0xa5||b4[2+64+j]!=0xa5) ok=0;
if(memcmp(b4+64,in4,2))ok=0;
for(unsigned j=0;j<64;j++) if(b5[j]!=0xa5||b5[114+64+j]!=0xa5) ok=0;
FILE *f=fopen(argv[1],"wb");if(!f)return 3;uint64_t h[]={elapsed,status,ok};for(unsigned j=0;j<24;j++)fputc(((unsigned char*)h)[j],f);
for(unsigned j=0;j<114;j++)fputc(b5[64+j],f);return fclose(f)!=0;}