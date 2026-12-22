#include <stdio.h>
#include <stdlib.h>
int t_ifem(int, int *); int t_ifem_ref(int, int *);
int main(void) { long bad = 0, brk = 0; srand(5); int a[64];
  for (long t = 0; t < 200000; t++) { for (int i = 0; i < 64; i++) a[i] = rand() % 21 - 10;
    /* x = the running s at a random trip p (or never reached: p = 64), so the break fires at p or earlier */
    int p = rand() % 65, s = 0, x = 123456789;
    for (int i = 0; i < 64; i++) { s = a[i] > 0 ? s + a[i] * 3 : s - a[i] + 7; if (i == p) { x = s; break; } }
    int r = t_ifem(x, a), e = t_ifem_ref(x, a); if (p < 64) brk++;
    if (r != e) { if (bad < 5) printf("MISMATCH t=%ld p=%d got %d want %d\n", t, p, r, e); bad++; } }
  printf("t_ifem differential (x = s at a random trip): %ld mismatches over 200000 calls (%ld with a break)\n", bad, brk); return bad != 0; }
