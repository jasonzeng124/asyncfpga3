//===- collatz_x2sel.c - Collatz stopping time, predicated x2, select variant -*- C -*-===//
//
// kernels/collatz/collatz.c in the owner's predicated form, two steps per trip
// (research/PROGRAM.md, 2026-12-04 16:00 UTC, item 2; item 3 builds Dynamatic
// from this source):
//     n1 = step(n); d1 = (n1 == 1); n2 = d1 ? n1 : step(n1);
//     steps += d1 ? 1 : 2;   loop while n2 != 1
// One exit test per trip (n != 1 at the head, as collatz.c's while), so an
// entry with n == 1 returns 0. step() is collatz.c's loop body, unchanged.
//
// VARIANT (not the owner's literal text): each step(n_i) is computed
// unconditionally and then selected, so LLVM keeps one basic block per trip
// (the literal `d ? n : step(n)` stays a branch in Dynamatic's frontend).
// Same function, same result on every n.
//===----------------------------------------------------------------------===//

#include "collatz_x2sel.h"
#include "dynamatic/Integration.h"

static int step(int n) {
  if ((n & 1) == 0)
    n = n >> 1;
  else
    n = 3 * n + 1;
  return n;
}

int collatz_x2sel(in_int_t n) {
  int steps = 0;

  while (n != 1) {
    int n1 = step(n);
    int d1 = (n1 == 1);
    int s2 = step(n1);
    int n2 = d1 ? n1 : s2;
    steps += d1 ? 1 : 2;
    n = n2;
  }

  return steps;
}

int main(void) {
  in_int_t n = 27;
  CALL_KERNEL(collatz_x2sel, n);
  return 0;
}
