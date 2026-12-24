#include <stdio.h>
int expint_ref(int n, long x); int expint(int n, long x);
int main(void) { int n; long x; long z = 0, leg = 0, miss0 = 0, miss = 0;
  while (scanf("%d %ld", &n, &x) == 2) { if (x <= 1) continue; leg++; int r = expint(n, x), e = expint_ref(n, x); if (e == 0) z++; if (r == e) { miss++; if (e == 0) miss0++; } }
  printf("x > 1 leg: %ld calls, %ld with expected 0; the mutant agrees with the C on %ld (%ld of them expected 0)\n", leg, z, miss, miss0); return 0; }
