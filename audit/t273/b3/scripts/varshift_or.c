/* auditor b3's oracle: verbatim kernel body of kernels/varshift/varshift.c, reads "x n" hex pairs, prints result hex */
#include <stdio.h>
static int varshift(int x, int n) {
  unsigned v = (unsigned)x;
  unsigned acc = 0x5bd1e995u;
  for (int i = 0; i < n; i++) {
    unsigned k = acc >> 27;
    acc = (acc << (k & 7u)) ^ (v >> k) ^ (unsigned)((int)acc >> (31u - k)) ^ (unsigned)i;
  }
  return (int)acc;
}
int main(void) { unsigned a, n; while (scanf("%x %x", &a, &n) == 2) printf("%08x\n", (unsigned)varshift((int)a, (int)n)); return 0; }
