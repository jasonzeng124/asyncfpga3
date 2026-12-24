#include <stdio.h>
typedef int in_int_t;
int twoloops(in_int_t a, in_int_t n) {
  unsigned x = (unsigned)a;
  for (int i = 0; i < n; i++)
    x = (x ^ (x << 7)) + (unsigned)i;
  int m = (int)(x & 255u);
  unsigned y = x;
  for (int j = 0; j < m; j++)
    y = (y ^ (y >> 3)) + 0x9e37u;
  return (int)y;
}
int main(int c, char **v) { FILE *f = fopen(v[1], "r"); unsigned a, n;
  while (fscanf(f, "%x %x", &a, &n) == 2) printf("%08x\n", (unsigned)twoloops((int)a, (int)n)); return 0; }
