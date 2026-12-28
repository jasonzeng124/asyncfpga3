//===- modul64.c - Embench aha-mont64 mont64.c: modul64() ----------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 14; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Embench-IoT (github.com/embench/embench-iot 09c2ed8c3b70) src/aha-mont64/mont64.c, modul64() (from
// Hacker's Delight; BEEBS aha-mont64).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. The result (uint64) is returned xor-folded to 32 bits as kernels/fold64 does: `return x;` ->
//      `return (int)(x ^ (x >> 32));`, and the return type uint64 -> int, written on the name's line (the original
//      puts it on the line above; research/tools/suite/oracle*.sh read a definition from one line).
//   2. #include "support.h" / <stdlib.h> / <stdio.h> dropped (the benchmark harness); the typedefs uint64 / int64
//      and <stdint.h> are in modul64.h.
//   3. main() is Dynamatic's test form (CALL_KERNEL), on the original's abar = modul64(a, 0, m) of its
//      initialise_benchmark() values.
// SHAPE: a counted loop of 64 trips on 64-bit values: shift (x || y) left, compare with z, conditional subtract.
// INPUT RANGE: x < z (the original's own precondition, "Must have x < z"); y any. Unsigned arithmetic; the
// (int64) x >> 63 is implementation-defined (arithmetic on gcc and clang), not undefined.
//
//===----------------------------------------------------------------------===//
#include "modul64.h"
#include "dynamatic/Integration.h"

/* ---------------------------- modul64 ----------------------------- */

int modul64 (uint64 x, uint64 y, uint64 z)
{

  /* Divides (x || y) by z, for 64-bit integers x, y,
     and z, giving the remainder (modulus) as the result.
     Must have x < z (to get a 64-bit result). This is
     checked for. */

  int64 i, t;

  for (i = 1; i <= 64; i++)
    {				// Do 64 times.
      t = (int64) x >> 63;	// All 1's if x(63) = 1.
      x = (x << 1) | (y >> 63);	// Shift x || y left
      y = y << 1;		// one bit.
      if ((x | t) >= z)
	{
	  x = x - z;
	  y = y + 1;
	}
    }
  return (int)(x ^ (x >> 32));			// Quotient is y.
}

int main(void) {
  uint64 m = 0xfae849273928f89fLL;	// Must be odd.
  uint64 a = 0x0549372187237fefLL;	// Must be smaller than m.
  uint64 zero = 0;
  CALL_KERNEL(modul64, a, zero, m);
  return 0;
}
