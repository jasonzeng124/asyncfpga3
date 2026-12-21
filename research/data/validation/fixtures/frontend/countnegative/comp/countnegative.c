//===- countnegative.c - TACLeBench countnegative: countnegative_sum() -*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 21; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: TACLeBench (github.com/tacle/tacle-bench c6a0d73e47bb) bench/kernel/countnegative/countnegative.c,
// countnegative_sum() (V 2.0; source: MRTC cnt.c).
// CHANGES (only what bdc/frontend.sh or the bench needs; loops, constants, operators and types as written unless
// stated):
//   1. countnegative_sum renamed countnegative (kernel name = function name = directory).
//   2. Its four results, written to the globals countnegative_postotal, _poscnt, _negtotal, _negcnt, go to one output
//      array, its second argument int result[4], in that order.
//   3. The parameter `matrix Array` is written `int Array[ MAXSIZE ][ MAXSIZE ]` (the typedef expanded): as written
//      the frontend's translate-llvm-to-std segfaults.
//   4. MAXSIZE and the matrix typedef are in countnegative.h; the other functions and globals (the seed, the
//      generator, init, return, main) are dropped: main() is Dynamatic's test form (CALL_KERNEL), filling Array with
//      the original's generator (seed 0; its checksum 0x1778de holds on that call's result).
// SHAPE: a 20 x 20 nest reading a matrix, a branch per element (>= 0) updating one of two (total, count) pairs.
// INPUT RANGE (the C is defined): the sum of the non-negative elements <= INT_MAX and of the negative ones >= INT_MIN.
//
//===----------------------------------------------------------------------===//
#include "countnegative.h"
#include "dynamatic/Integration.h"

void countnegative( int Array[ MAXSIZE ][ MAXSIZE ], int result[4] )
{
  register int Outer, Inner;

  int Ptotal = 0; /* changed these to locals in order to drive worst case */
  int Ntotal = 0;
  int Pcnt = 0;
  int Ncnt = 0;

  _Pragma( "loopbound min 20 max 20" )
  for ( Outer = 0; Outer < MAXSIZE; Outer++ )
    _Pragma( "loopbound min 20 max 20" )
    for ( Inner = 0; Inner < MAXSIZE; Inner++ )
      if ( Array[ Outer ][ Inner ] >= 0 ) {
        Ptotal += Array[ Outer ][ Inner ];
        Pcnt++;
      } else {
        Ntotal += Array[ Outer ][ Inner ];
        Ncnt++;
      }

  result[0] = Ptotal;   /* was countnegative_postotal = Ptotal; */
  result[1] = Pcnt;     /* was countnegative_poscnt = Pcnt; */
  result[2] = Ntotal;   /* was countnegative_negtotal = Ntotal; */
  result[3] = Ncnt;     /* was countnegative_negcnt = Ncnt; */
}

int main(void) {
  /* the original's input: countnegative_init()'s generator, seed 0 */
  matrix Array;
  int result[4];
  int seed = 0;
  for (int o = 0; o < MAXSIZE; o++)
    for (int i = 0; i < MAXSIZE; i++) {
      seed = ((seed * 133) + 81) % 8095;
      Array[o][i] = seed;
    }
  CALL_KERNEL(countnegative, Array, result);
  return 0;
}
