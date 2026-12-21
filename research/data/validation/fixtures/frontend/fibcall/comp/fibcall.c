//===- fibcall.c - Malardalen fibcall: fib() -----------------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 10; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Malardalen WCET benchmarks, fibcall.c, fib() (www.mrtc.mdh.se/projects/wcet/wcet_bench, fetched
// 2026-12-21; file version $Id: fibcall.c 7800 2018-01-19 12:43:12Z lkg02 $).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. fib renamed fibcall (kernel name = function name = directory).
//   2. main() is Dynamatic's test form (CALL_KERNEL), with the original main's argument (a = 30).
// SHAPE: a counted loop (i = 2 .. n) carrying a 2-value recurrence (Fnew, Fold); adds only.
// INPUT RANGE (the C is defined): n <= 46 (fib(46) = 1836311903; fib(47) overflows int). n <= 1: no trip, 1.
//
//===----------------------------------------------------------------------===//
#include "fibcall.h"
#include "dynamatic/Integration.h"

int fibcall(int n)
{
  int  i, Fnew, Fold, temp,ans;

    Fnew = 1;  Fold = 0;
    for ( i = 2; i <= n; i++ )
    {
      temp = Fnew;
      Fnew = Fnew + Fold;
      Fold = temp;
    }
    ans = Fnew;
  return ans;
}

int main(void) {
  in_int_t a = 30;
  CALL_KERNEL(fibcall, a);
  return 0;
}
