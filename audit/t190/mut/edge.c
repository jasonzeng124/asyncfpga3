/* T190 6(b): C model of brhash's two edge-case graphs (accepted by the weakened checks a1 / a2, refused by check) and
   of their rewrites rs2p, 32-bit wraparound as in the token semantics (Ops.addi/shli mod 2^32, slt on the flipped
   sign bit = int32 compare). The body is research's kernels/brhash/brhash.c with unsigned i. Full-length runs. */
#include <stdio.h>
#include <stdint.h>
static uint32_t body(uint32_t h, uint32_t i) {
  if (h & 1u) { h = (h >> 1) ^ 0xEDB88320u; h = h + (h << 4) + i; h = h ^ (h >> 13); }
  else { h = h ^ (h << 9); h = (h >> 2) + (i << 1); h = h ^ (h << 5) ^ 0x2545F491u; }
  return h;
}
static int slt(uint32_t a, uint32_t b) { return (int32_t)a < (int32_t)b; }
/* guard: 0 = n > 0 (sgt), 1 = n != 0 ; i0 = counter start ; plain = 0 original test slt(i+1, n), 1 rewritten slt(i, n-1) */
static uint32_t run(uint32_t x, uint32_t n, int guard_ne, uint32_t i0, int plain, uint64_t *trips) {
  uint32_t h = x; *trips = 0;
  int in = guard_ne ? (n != 0) : ((int32_t)n > 0);
  if (!in) return h;
  uint32_t i = i0, m = n - 1u; int c;
  do { h = body(h, i); (*trips)++; if (plain) { c = slt(i, m); i = i + 1u; } else { i = i + 1u; c = slt(i, n); } } while (c);
  return h;
}
int main(void) {
  uint64_t t; uint32_t r;
  r = run(5, 2, 0, 0, 0, &t);           printf("ctl  brhash(5,2) orig : %u after %llu trips\n", r, (unsigned long long)t);
  r = run(5, 2, 0, 0, 1, &t);           printf("ctl  brhash(5,2) rs2p : %u after %llu trips\n", r, (unsigned long long)t);
  r = run(5, 0x80000000u, 1, 0, 0, &t); printf("E1 guard n!=0, n=INT_MIN, orig : %u after %llu trips\n", r, (unsigned long long)t);
  r = run(5, 0x80000000u, 1, 0, 1, &t); printf("E1 guard n!=0, n=INT_MIN, rs2p : %u after %llu trips\n", r, (unsigned long long)t);
  r = run(5, 1, 0, 0x7fffffffu, 0, &t); printf("E2 i0=INT_MAX, n=1, orig : %u after %llu trips\n", r, (unsigned long long)t);
  r = run(5, 1, 0, 0x7fffffffu, 1, &t); printf("E2 i0=INT_MAX, n=1, rs2p : %u after %llu trips\n", r, (unsigned long long)t);
  return 0;
}
