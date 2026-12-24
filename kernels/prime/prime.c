//===- prime.c - Malardalen prime: prime() -------------------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 11; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Malardalen WCET benchmarks, prime.c, prime() with its helpers divides() and even()
// (www.mrtc.mdh.se/projects/wcet/wcet_bench, fetched 2026-12-21; $Id: prime.c 7801 2018-01-19 13:33:32Z lkg02 $).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. main() is Dynamatic's test form (CALL_KERNEL) on one of the original main's two numbers (513239); swap(),
//      which only that main used, is dropped.
//   2. The typedefs (bool, uint) and the prototypes moved to prime.h (the bench's oracle includes only the header).
// SHAPE: odd trial division, i = 3, 5, ... while i * i <= n, a data-dependent exit on an unsigned remainder
// (m % n: Dynamatic has no remui, so bdc/frontend.sh step 4c makes it x - (x / y) * y); bool (unsigned char) result.
// INPUT RANGE (the C is defined for any uint n; the trip count stays sane for): n <= 1000000 (<= 499 trips).
//
//===----------------------------------------------------------------------===//
#include "prime.h"
#include "dynamatic/Integration.h"

bool divides (uint n, uint m) {
  return (m % n == 0);
}

bool even (uint n) {
  return (divides (2, n));
}

bool prime (uint n) {
  uint i;
  if (even (n))
      return (n == 2);
  for (i = 3; i * i <= n; i += 2) { 
      if (divides (i, n)) /* ai: loop here min 0 max 357 end; */
          return 0; 
  }
  return (n > 1);
}

int main(void) {
  in_int_t y = 513239;
  CALL_KERNEL(prime, y);
  return 0;
}
