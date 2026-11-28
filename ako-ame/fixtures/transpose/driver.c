#include <stdint.h>
#include <stdio.h>
extern uint64_t tl_claim(void), tl_release(void);
extern void kernel(uint32_t *,uint32_t *);
#define N 8192
static _Alignas(64) uint32_t src[N+32], dst[N+32];
static uint32_t input(unsigned i){return i*40503u+32705u;}
static uint64_t ticks(void){uint64_t n; asm volatile("rdcycle %0":"=r"(n)::"memory");return n;}
int main(int argc,char **argv){
  if(argc!=2)return 1;
  for(unsigned i=0;i<N+32;i++)src[i]=dst[i]=0xa5a5a5a5u;
  for(unsigned i=0;i<N;i++)src[i+16]=input(i);
  if(!(tl_claim()&1))return 2;
  uint64_t start=ticks();
  kernel(src+16,dst+16);
  uint64_t elapsed=ticks()-start, status=tl_release();
  unsigned ok=1;
  for(unsigned i=0;i<N;i++)ok &= src[i+16]==input(i);
  for(unsigned i=0;i<16;i++)ok &= src[i]==0xa5a5a5a5u && dst[i]==0xa5a5a5a5u && src[N+16+i]==0xa5a5a5a5u && dst[N+16+i]==0xa5a5a5a5u;
  uint64_t hdr[]={elapsed,status,ok};
  FILE *f=fopen(argv[1],"wb");
  if(!f)return 3;
  for(unsigned i=0;i<sizeof hdr;i++)fputc(((unsigned char*)hdr)[i],f);
  for(unsigned i=0;i<N*4;i++)fputc(((unsigned char*)(dst+16))[i],f);
  return fclose(f)!=0;
}
