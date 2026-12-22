// formal/tools-A/exitmerge/harness.c: calls K on T random inputs (seeded), one line per call: the result and a hash
// of a[] and c[] after it. n in 0..16; x is a value planted in a[] or b[] in 3 calls of 5 (so the early exit fires
// at a random trip), otherwise random; p / q are extreme words in a third of the calls. c aliases a in a fifth.
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
int K(int a[16], int b[16], int c[16], int n, int p, int q, int x);
static uint64_t st;
static uint32_t rnd(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return (uint32_t)st; }
static int val(void) {
  switch (rnd() % 7) {
  case 0: return (int)(rnd() % 17) - 8;
  case 1: return (int)rnd();
  case 2: return (int)(rnd() % 41) - 20;
  case 3: return (rnd() & 1) ? 2147483647 - (int)(rnd() % 8) : -2147483647 - 1 + (int)(rnd() % 8);
  case 4: return (int)(rnd() % 64);
  case 5: return (int)(rnd() % 17);
  default: return (int)(rnd() % 2001) - 1000;
  }
}
#ifdef COUNT
unsigned long gk_guard_hits;
#endif
int main(int argc, char **argv) {
  st = strtoull(argv[1], 0, 10) * 2654435761ull + 88172645463325252ull;
  int T = atoi(argv[2]);
#ifdef COUNT
  int calls_hit = 0;
#endif
  for (int t = 0; t < T; t++) {
    int a[16], b[16], c[16];
    for (int k = 0; k < 16; k++) { a[k] = (int)(rnd() % 9) - 4; b[k] = val(); c[k] = val(); }
    if (rnd() % 2) for (int k = 0; k < 16; k++) a[k] = val();
    int n = (int)(rnd() % 17), p = (rnd() % 3) ? (int)(rnd() % 40) - 8 : val(), q = (rnd() % 3) ? (int)(rnd() % 40) - 8 : val();
    int x = (rnd() % 5 < 3) ? ((rnd() & 1) ? a[rnd() % 16] : b[rnd() % 16]) : val();
#ifdef COUNT
    unsigned long h0 = gk_guard_hits;
#endif
    int r = (rnd() % 5 == 0) ? K(a, b, a, n, p, q, x) : K(a, b, c, n, p, q, x);
    uint32_t h = 2166136261u;
    for (int k = 0; k < 16; k++) { h = (h ^ (uint32_t)a[k]) * 16777619u; h = (h ^ (uint32_t)c[k]) * 16777619u; }
#ifdef COUNT
    calls_hit += gk_guard_hits != h0;
    (void)r; (void)h;
  }
  printf("%d\n", calls_hit);
#else
    printf("%d %08x\n", r, h);
  }
#endif
  return 0;
}
