//===- expint.c - Malardalen expint: expint() ----------------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 17; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Malardalen WCET benchmarks, expint.c, expint() with its helper foo()
// (www.mrtc.mdh.se/projects/wcet/wcet_bench, fetched 2026-12-21; $Id: expint.c 7800 2018-01-19 12:43:12Z lkg02 $).
// CHANGES (only what bdc/frontend.sh or the bench needs; loops, constants, operators and types as written unless
// stated):
//   1. The three signed divides are 32-bit: `c=b+a/c;` -> `c=b+(int)a/(int)c;`, `fact *= -x/i;` ->
//      `fact *= (int)-x/i;`, `del = -fact/(i-nm1);` -> `del = (int)-fact/(i-nm1);`. As written (64-bit long
//      divides) Dynamatic's frontend refuses the kernel: lower-cf-to-handshake, "'handshake.divsi' op failed to
//      verify that lhs should be of ChannelType carrying IntegerType data of width 32" (its divsi is 32-bit only).
//      Every other value, multiply and add stays 64-bit. On every vector in vec.hex this C returns what the
//      as-written C (64-bit divides) returns (checked on the host, research/data/validation/port.md).
//   2. The result (long int, 64 bits here) is returned xor-folded to 32 bits as kernels/fold64 does, at both of the
//      original's returns: `return ans;` -> `return (int)(ans ^ (ans >> 32));`, and the return type long int -> int
//      (the bench's out0 is at most 32 bits).
//   3. The prototypes are in expint.h (the original declares expint's in the .c); main() is Dynamatic's test form
//      (CALL_KERNEL) on the original main's arguments (50, 1).
// SHAPE: two loops of 100 trips in an if / else (x > 1: a continued fraction with a data-dependent early return;
// else: a series with an inner loop on one trip), 64-bit multiplies and signed 64-bit divides.
// INPUT RANGE (the C is defined): no signed overflow (h *= del overflows long for most x > 1: the x > 1 leg is
// defined only for small n and x, where it returns on trip 1 or 2), no left shift of a negative value in foo()
// (x in -7 .. -1 when i reaches nm1), (int)c != 0, and the x > 1 leg must return from inside its loop (else `ans` is
// used unset). Every vector in vec.hex was checked on the host under -fsanitize=undefined (oracle_mem.sh
// ORACLE_UBCHECK=1) and for the unset `ans`. The original main's (50, 21) (its "short path") is NOT defined:
// h *= del overflows on the first trip.
//
//===----------------------------------------------------------------------===//
#include "expint.h"
#include "dynamatic/Integration.h"

long int foo(long int x)
{
  return x*x+(8*x)<<4-x;
}


/* Function with same flow, different data types,
   nonsensical calculations */
int expint(int n, long int x)
{
  int      i,ii,nm1;
  long int a,b,c,d,del,fact,h,psi,ans;

  nm1=n-1;                      /* arg=50 --> 49 */

  if(x>1)                       /* take this leg? */
    {
      b=x+n;
      c=2e6;
      d=3e7;
      h=d;

      for (i=1;i<=100;i++)      /* MAXIT is 100 */
        {
          a = -i*(nm1+i);
          b += 2;
          d=10*(a*d+b);
          c=b+(int)a/(int)c;
          del=c*d;
          h *= del;
          if (del < 10000)
            {
              ans=h*-x;
              return (int)(ans ^ (ans >> 32));
            }
        }
    }
  else                          /* or this leg? */
    {
      // For the current argument, will always take
      // '2' path here:
      ans = nm1 != 0 ? 2 : 1000;
      fact=1;
      for (i=1;i<=100;i++)      /* MAXIT */
        {
          fact *= (int)-x/i;
          if (i != nm1)         /* depends on parameter n */
            del = (int)-fact/(i-nm1);
          else                  /* this fat piece only runs ONCE */
            {                   /* runs on iter 49 */
              psi = 0x00FF;
              for (ii=1;ii<=nm1;ii++) /*  */
                psi += ii + nm1;
              del=psi+fact*foo(x);
            }
          ans += del;
          /* conditional leave removed */
        }

    }
  return (int)(ans ^ (ans >> 32));
}

int main(void) {
  in_int_t n = 50;
  long int x = 1;
  CALL_KERNEL(expint, n, x);
  return 0;
}
