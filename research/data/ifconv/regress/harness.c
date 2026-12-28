// formal/tools-A/ifconv/harness.c: calls K on T random inputs (seeded), one line per call: the result and a hash of
// a[] and c[] after it. a1 = c aliases a in a third of the calls. n in 0..15 (a[i ^ 1] stays in bounds).
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
unsigned K(int a[16], int b[16], int c[16], int n, int p, int q);
static uint64_t st;
static uint32_t rnd(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return (uint32_t)st; }
static int val(void) {
  switch (rnd() % 6) {
  case 0: return (int)(rnd() % 17) - 8;
  case 1: return (int)rnd();
  case 2: return (int)(rnd() % 200001) - 100000;
  case 3: return (rnd() & 1) ? 2147483647 - (int)(rnd() % 4) : -2147483647 - 1 + (int)(rnd() % 4);
  case 4: return (int)(rnd() % 64);
  default: return (int)(rnd() % 2001) - 1000;
  }
}
int main(int argc, char **argv) {
  st = strtoull(argv[1], 0, 10) * 2654435761ull + 88172645463325252ull;
  int T = atoi(argv[2]);
  for (int t = 0; t < T; t++) {
    int a[16], b[16], c[16];
    for (int k = 0; k < 16; k++) { a[k] = val(); b[k] = val(); c[k] = val(); }
    int n = (int)(rnd() % 16), p = val(), q = val(), alias = (rnd() % 3) == 0;
    unsigned r = alias ? K(a, b, a, n, p, q) : K(a, b, c, n, p, q);
    uint32_t h = 2166136261u;
    for (int k = 0; k < 16; k++) { h = (h ^ (uint32_t)a[k]) * 16777619u; h = (h ^ (uint32_t)c[k]) * 16777619u; }
    printf("%u %08x\n", r, h);
  }
  return 0;
}
