//===- xbingcd.c - Embench aha-mont64 mont64.c: xbinGCD() ----------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 15; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Embench-IoT (github.com/embench/embench-iot 09c2ed8c3b70) src/aha-mont64/mont64.c, xbinGCD() (the
// extended binary GCD of Hacker's Delight, simplified for a power-of-2 a).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. xbinGCD renamed xbingcd (kernel name = function name = directory).
//   2. Its two results, written through the pointers pu and pv (*pu = u; *pv = v;), are returned instead, xor-folded
//      to 32 bits as kernels/fold64 does: `return (int)((u ^ v) ^ ((u ^ v) >> 32));`; the signature
//      void xbinGCD (uint64 a, uint64 b, volatile uint64 * pu, volatile uint64 * pv) -> int xbingcd (uint64 a,
//      uint64 b), the return type on the name's line (research/tools/suite/oracle*.sh read a definition from one line).
//   3. #include "support.h" / <stdlib.h> / <stdio.h> dropped (the benchmark harness); the typedef uint64 and
//      <stdint.h> are in xbingcd.h.
//   4. main() is Dynamatic's test form (CALL_KERNEL), on the original's call xbinGCD(hr, m, ...) (hr = 2^63,
//      m = its initialise_benchmark() modulus).
// SHAPE: a loop of bit-length(a) trips (a >>= 1 while a > 0) with a two-way update of (u, v) on u's low bit; 64-bit.
// INPUT RANGE: the original's preconditions: a 0 or a power of 2 <= 2^63, b odd ("alpha is even and beta is odd").
// Unsigned arithmetic: no UB for any input.
//
//===----------------------------------------------------------------------===//
#include "xbingcd.h"
#include "dynamatic/Integration.h"

int xbingcd (uint64 a, uint64 b)
{
  uint64 alpha, beta, u, v;

  u = 1;
  v = 0;
  alpha = a;
  beta = b;			// Note that alpha is
  // even and beta is odd.

  /* The invariant maintained from here on is:
     a = u*2*alpha - v*beta. */

// printf("Before, a u v = %016llx %016llx %016llx\n", a, u, v);
  while (a > 0)
    {
      a = a >> 1;
      if ((u & 1) == 0)
	{			// Delete a common
	  u = u >> 1;
	  v = v >> 1;		// factor of 2 in
	}			// u and v.
      else
	{
	  /* We want to set u = (u + beta) >> 1, but
	     that can overflow, so we use Dietz's method. */
	  u = ((u ^ beta) >> 1) + (u & beta);
	  v = (v >> 1) + alpha;
	}
//    printf("After,  a u v = %016llx %016llx %016llx\n", a, u, v);
    }

// printf("At end,    a u v = %016llx %016llx %016llx\n", a, u, v);
  return (int)((u ^ v) ^ ((u ^ v) >> 32));
}

int main(void) {
  uint64 hr = 0x8000000000000000LL;
  uint64 m = 0xfae849273928f89fLL;	// Must be odd.
  CALL_KERNEL(xbingcd, hr, m);
  return 0;
}
