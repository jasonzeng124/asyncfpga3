//===- usqrt.c - MiBench basicmath isqrt.c: usqrt() ----------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 12; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: MiBench (github.com/embecosm/mibench 0f3cbcf6b3d5) automotive/basicmath/isqrt.c, usqrt()
// (+++Date last modified: 05-Jul-1997).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. The result written through the pointer (memcpy(q, &a, sizeof(long)) into struct int_sqrt {sqrt, frac}) is the
//      return value instead, xor-folded to 32 bits as kernels/fold64 does: `return (int)(a ^ (a >> 32));`; the
//      signature void usqrt(unsigned long x, struct int_sqrt *q) -> int usqrt(unsigned long x). (The two 32-bit
//      halves memcpy wrote, xor-ed: a < 2^32 here, so it is a itself.)
//   2. #include <string.h> / "snipmath.h" dropped (they declared memcpy and struct int_sqrt, no longer used).
//   3. main() is Dynamatic's test form (CALL_KERNEL), with the original TEST main's l = 0x3fed0169.
// NOTE: unsigned long is 64 bits on this target (and in the oracle), as in any LP64 build of the original; with
// BITSPERLONG fixed at 32 the loop reads x's low 32 bits (TOP2BITS takes bits 31:30, x shifts left) and returns
// floor(sqrt(x mod 2^32) * 2^16); r is 64 bits wide. Kept: "long stays long".
// SHAPE: a counted loop of 32 trips: shifts, an add, a compare and a conditional subtract / increment.
// INPUT RANGE (the C is defined): any x (unsigned arithmetic).
//
//===----------------------------------------------------------------------===//
#include "usqrt.h"
#include "dynamatic/Integration.h"

#define BITSPERLONG 32

#define TOP2BITS(x) ((x & (3L << (BITSPERLONG-2))) >> (BITSPERLONG-2))

int usqrt(unsigned long x)
{
      unsigned long a = 0L;                   /* accumulator      */
      unsigned long r = 0L;                   /* remainder        */
      unsigned long e = 0L;                   /* trial product    */

      int i;

      for (i = 0; i < BITSPERLONG; i++)   /* NOTE 1 */
      {
            r = (r << 2) + TOP2BITS(x); x <<= 2; /* NOTE 2 */
            a <<= 1;
            e = (a << 1) + 1;
            if (r >= e)
            {
                  r -= e;
                  a++;
            }
      }
      return (int)(a ^ (a >> 32));
}

int main(void) {
  unsigned long l = 0x3fed0169L;
  CALL_KERNEL(usqrt, l);
  return 0;
}
