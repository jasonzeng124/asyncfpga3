//===- ns_search.c - Malardalen ns.c: foo() ------------------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 20; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Malardalen WCET benchmarks, ns.c, foo() with the global arrays keys and answer it reads
// (www.mrtc.mdh.se/projects/wcet/wcet_bench, fetched 2026-12-21; $Id: ns.c 7800 2018-01-19 12:43:12Z lkg02 $).
// CHANGES (only what bdc/frontend.sh or the bench needs; loops, constants, operators and types as written):
//   1. foo renamed ns_search (kernel name = function name = directory).
//   2. The globals foo reads, keys[5][5][5][5] and answer[5][5][5][5], are its array arguments, after x:
//      int foo(int x) -> int ns_search(int x, int keys[5][5][5][5], int answer[5][5][5][5]).
//   3. main() is Dynamatic's test form (CALL_KERNEL) on the original main's x = 400 and the original's arrays, filled
//      by loops (the frontend's translate-llvm-to-std translates every global of the file and aborts on the 4-D
//      initializers: "Unhandled constant element type"); vec.hex carries the original initializers verbatim.
// SHAPE: a 4-deep nest (5 x 5 x 5 x 5) of loads and compares with an early return from the innermost loop (two
// loads on the found path), else -1 after 625 trips.
// INPUT RANGE (the C is defined): any x; answer[...] + keys[...] at the first match must not overflow int.
//
//===----------------------------------------------------------------------===//
#include "ns_search.h"
#include "dynamatic/Integration.h"

int ns_search(int x, int keys[5][5][5][5], int answer[5][5][5][5])
{
#ifdef TEST
  int c = 0;                    /* counter for innerloop */
#endif
  int i,j,k,l;

  for(i=0; i<5; i++)
    for(j=0 ; j<5 ; j++)
      for(k=0 ; k<5 ; k++)
        for(l=0 ; l<5 ; l++)
        {
#ifdef TEST
          c++;
#endif
          if( keys[i][j][k][l] == x )
            {
#ifdef TEST
              printf("   %d\n",c);
#endif
              return answer[i][j][k][l] + keys[i][j][k][l];
            }
        }
  return -1;
}

int main(void) {
  /* the original's keys[][][][] and answer[][][][] (ns.c, FIND_TARGET undefined): keys[i][..] = i but
     keys[4][4][4][4] = 401; answer[i][..] = 123, 234, 345, 456, 567 by i, but answer[2][j][k][4] = 0 (those rows
     have four initializers) and answer[4][4][4][4] = 1111 */
  int keys[5][5][5][5], answer[5][5][5][5];
  in_int_t x = 400;
  for (int i = 0; i < 5; i++)
    for (int j = 0; j < 5; j++)
      for (int k = 0; k < 5; k++)
        for (int l = 0; l < 5; l++) {
          keys[i][j][k][l] = i;
          answer[i][j][k][l] = ((((i == 2) != 0) & ((l == 4) != 0))) ? 0 : 123 + 111 * i;
        }
  keys[4][4][4][4] = 401;
  answer[4][4][4][4] = 1111;
  CALL_KERNEL(ns_search, x, keys, answer);
  return 0;
}
