#include <stdio.h>
static int xorshift(int seed, int rounds) {
  unsigned x = (unsigned)seed; int i = 0;
  while (i < rounds) { x = x ^ (x << 13); x = x ^ (x >> 17); x = x ^ (x << 5); i = i + 1; }
  return (int)x;
}
int main(void) { unsigned a, n; while (scanf("%x %x", &a, &n) == 2) printf("%08x\n", (unsigned)xorshift((int)a, (int)n)); return 0; }
