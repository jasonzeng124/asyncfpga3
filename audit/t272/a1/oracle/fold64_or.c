#include <stdio.h>
static int fold64(long long v) {
  unsigned long long x = (unsigned long long)v;
  unsigned long long acc = 0x0123456789ABCDEFull;
  int n = (int)(x & 255u);
  for (int i = 0; i < n; i++) {
    acc = acc + (x ^ (acc << 7));
    if (acc < x)
      acc = acc + (x >> 3);
    x = x ^ (x >> 11);
  }
  return (int)(acc ^ (acc >> 32));
}
int main(void) { unsigned lo, hi; while (scanf("%x %x", &lo, &hi) == 2) printf("%08x\n", (unsigned)fold64((long long)(((unsigned long long)hi << 32) | lo))); return 0; }
