//===- collatz_x4.c - Collatz stopping time, predicated x4 -------*- C -*-===//
//
// kernels/collatz/collatz.c in the owner's predicated form, four steps per
// trip with three guards (research/PROGRAM.md, 2026-12-04 16:00 UTC, item 2;
// item 3 builds Dynamatic from this source):
//     n1 = step(n);            d1 = (n1 == 1);
//     n2 = d1 ? n1 : step(n1); d2 = (n2 == 1);
//     n3 = d2 ? n2 : step(n2); d3 = (n3 == 1);
//     n4 = d3 ? n3 : step(n3);
//     steps += d1 ? 1 : d2 ? 2 : d3 ? 3 : 4;   loop while n4 != 1
// One exit test per trip (n != 1 at the head, as collatz.c's while), so an
// entry with n == 1 returns 0. step() is collatz.c's loop body, unchanged.
//
//===----------------------------------------------------------------------===//

#include "collatz_x4.h"
#include "dynamatic/Integration.h"

static int step(int n) {
  if ((n & 1) == 0)
    n = n >> 1;
  else
    n = 3 * n + 1;
  return n;
}

int collatz_x4(in_int_t n) {
  int steps = 0;

  while (n != 1) {
    int n1 = step(n);
    int d1 = (n1 == 1);
    int n2 = d1 ? n1 : step(n1);
    int d2 = (n2 == 1);
    int n3 = d2 ? n2 : step(n2);
    int d3 = (n3 == 1);
    int n4 = d3 ? n3 : step(n3);
    steps += d1 ? 1 : d2 ? 2 : d3 ? 3 : 4;
    n = n4;
  }

  return steps;
}

int main(void) {
  in_int_t n = 27;
  CALL_KERNEL(collatz_x4, n);
  return 0;
}
