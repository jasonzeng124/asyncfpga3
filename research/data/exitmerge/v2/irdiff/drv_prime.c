/* IR differential for prime (exitwide helper 2026-12-22): the rewritten IR (prime) against the C (prime_ref, kernels/prime/prime.c
   compiled with -O1 -fwrapv); expected values from the C only. Inputs: every n < 2^20; 2M random 32-bit n; squares of every odd
   prime p < 65536 and p^2 +- 2, p^2 +- 4; products of adjacent odd primes; the wrap region n >= 65535^2 = 4294836225 (i * i wraps in
   the C's bound test: i = 65537 gives 131073) -- every n in [4294836225, 2^32) whose loop ends within CAP = 150000 trips (a
   pre-count: the C's own loop, capped), plus UINT_MAX, 4294967291 (the largest 32-bit prime: the C runs ~2^31 trips) when LONG=1. */
#include <stdio.h>
#include <stdlib.h>
#define CAP 150000
typedef unsigned char bool; typedef unsigned int uint;
bool prime(uint n); bool prime_ref(uint n);
static long bad, calls, wrapcalls;
static void one(uint n) { bool r = prime(n), e = prime_ref(n); calls++; if (r != e) { if (bad < 8) printf("MISMATCH n=%u got %d want %d\n", n, r, e); bad++; } }
static long trips(uint n) { /* the C's own loop, counting trips, capped at CAP */
  if (!(n & 1)) return 0; long t = 0; for (uint i = 3; i * i <= n; i += 2) { t++; if (n % i == 0) return t; if (t > CAP) return -1; } return t; }
int main(int argc, char **argv) {
  int LONG = argc > 1 && atoi(argv[1]);
  for (uint n = 0; n < (1u << 20); n++) one(n);
  printf("exhaustive n < 2^20: %ld calls, %ld mismatches\n", calls, bad);
  srand(13); for (long t = 0; t < 2000000; t++) { uint n = ((uint)rand() << 16) ^ (uint)rand() ^ ((uint)rand() << 31); one(n); }
  printf("+ 2M random: %ld calls, %ld mismatches\n", calls, bad);
  static unsigned char comp[65536]; uint pr[7000]; int np = 0;
  for (uint p = 3; p < 65536; p += 2) if (!comp[p]) { pr[np++] = p; for (uint q = p * 3; q < 65536; q += 2 * p) comp[q] = 1; }
  for (int k = 0; k < np; k++) { uint s = pr[k] * pr[k]; one(s); one(s - 2); one(s + 2); one(s - 4); one(s + 4);
    if (k + 1 < np) one(pr[k] * pr[k + 1]); }
  printf("+ prime squares / neighbours / adjacent products (%d odd primes < 65536): %ld calls, %ld mismatches\n", np, calls, bad);
  long skipped = 0;
  long minwrap = 1L << 40; uint nmin = 0;
  for (unsigned long m = 4294836225ul; m <= 4294967295ul; m++) { uint n = (uint)m; long t = trips(n); if (t < 0) { skipped++; continue; }
    if (t > 32767) { wrapcalls++; if (t < minwrap) { minwrap = t; nmin = n; } } one(n); }
  printf("+ wrap region [65535^2, 2^32): %ld calls (%ld of them past i = 65535, i.e. on trips where the C's i * i had wrapped; fewest trips %ld at n = %u), %ld skipped (> CAP trips); %ld mismatches\n", calls, wrapcalls, minwrap, nmin, skipped, bad);
  one(4294967295u); one(4294836225u); one(4293001441u); /* UINT_MAX, 65535^2, 65521^2 */
  if (LONG) { one(4294967291u); printf("+ 4294967291 (largest 32-bit prime, ~2^31 trips) done\n"); }
  printf("prime differential: %ld mismatches over %ld calls\n", bad, calls); return bad != 0; }
