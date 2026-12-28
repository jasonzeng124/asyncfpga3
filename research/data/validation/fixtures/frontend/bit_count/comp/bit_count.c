//===- bit_count.c - MiBench bitcount bitcnt_1.c: bit_count() ------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 13; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: MiBench (github.com/embecosm/mibench 0f3cbcf6b3d5) automotive/bitcount/bitcnt_1.c, bit_count()
// (Ratko Tomic; +++Date last modified: 05-Jul-1997).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. #include "bitops.h" -> bit_count.h, which defines CDECL empty, as the original's extkword.h does on this
//      compiler (neither OS/2, Win32 nor MS-DOS).
//   2. main() is Dynamatic's test form (CALL_KERNEL) (the original's TEST main read argv).
// SHAPE: a data-dependent loop, one trip per set bit: x &= x - 1 and n++ (do-while under an if), on a 64-bit long.
// INPUT RANGE (the C is defined): 0 <= x <= LONG_MAX. A negative x is UB: its loop reaches x = LONG_MIN and then
// computes LONG_MIN - 1 (signed overflow).
//
//===----------------------------------------------------------------------===//
#include "bit_count.h"
#include "dynamatic/Integration.h"

int CDECL bit_count(long x)
{
        int n = 0;
/*
** The loop will execute once for each bit of x set, this is in average
** twice as fast as the shift/test method.
*/
        if (x) do
              n++;
        while (0 != (x = x&(x-1))) ;
        return(n);
}

int main(void) {
  in_int_t x = 0x123456789abcdefL;
  CALL_KERNEL(bit_count, x);
  return 0;
}
