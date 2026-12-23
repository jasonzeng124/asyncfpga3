/* auditor's oracle: verbatim kernel body of kernels/twoloops/twoloops.c, reads "a n" hex pairs, prints result hex */
#include <stdio.h>
static int twoloops(int a, int n) {
  unsigned x = (unsigned)a;
  for (int i = 0; i < n; i++)
    x = (x ^ (x << 7)) + (unsigned)i;
  int m = (int)(x & 255u);
  unsigned y = x;
  for (int j = 0; j < m; j++)
    y = (y ^ (y >> 3)) + 0x9e37u;
  return (int)y;
}
int main(void) { unsigned a, n; while (scanf("%x %x", &a, &n) == 2) printf("%08x\n", (unsigned)twoloops((int)a, (int)n)); return 0; }
