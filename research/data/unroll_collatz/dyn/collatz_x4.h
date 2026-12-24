//===- collatz_x4.h - Collatz stopping time, predicated x4 -------*- C -*-===//
//
// Declares collatz_x4: collatz.c's kernel (kernels/collatz) written in the owner's predicated
// unrolled form (research/PROGRAM.md, 2026-12-04 16:00 UTC, item 2), x4 steps per loop trip with one exit test per
// trip. The result equals collatz(n) on every call (research/data/unroll_collatz/README.md).
//
//===----------------------------------------------------------------------===//

#ifndef COLLATZ_X4_COLLATZ_X4_H
#define COLLATZ_X4_COLLATZ_X4_H

typedef int in_int_t;

/// Number of Collatz steps needed to bring n down to 1.
int collatz_x4(in_int_t n);

#endif // COLLATZ_X4_COLLATZ_X4_H
