//===- edn_fir.c - Embench edn libedn.c: fir() ---------------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 19; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: Embench-IoT (github.com/embench/embench-iot 09c2ed8c3b70) src/edn/libedn.c, fir() with N 100 and
// ORDER 50 from the same file (BEEBS edn; originally the MDH WCET benchmarks' edn.c).
// CHANGES (only what bdc/frontend.sh or the bench needs; loops, constants, operators and types as written unless
// stated):
//   1. fir renamed edn_fir (kernel name = function name = directory).
//   2. The array parameters get sizes from fir's own loops: array1[N] (it reads 0 .. N - 2), coeff[ORDER],
//      output[N - ORDER]. As written (unsized `[]`) the frontend's translate-llvm-to-std segfaults. (The original's
//      caller passes 200-element arrays.)
//   3. output's element type long int -> int: the bench refuses a memory of 64-bit elements (cells/hw/gen_bench.py:
//      "elements wider than 32 bits are not supported"). Every value stored, sum >> 15 with |sum| <= 50 * 2^30,
//      fits int, so the stored values are unchanged; sum stays long.
//   4. const dropped from array1 and coeff: research/tools/suite/oracle_mem.sh's driver fills the C's arrays through
//      their declared type and does not compile with const ("assignment of read-only location").
//   5. The return type void written on the name's line (the original puts it on the line above; oracle_mem.sh reads
//      a definition from one line).
//   6. #include <string.h> / "support.h" dropped (the benchmark harness); N and ORDER are in edn_fir.h; main() is
//      Dynamatic's test form (CALL_KERNEL).
// SHAPE: a 2-deep nest (50 x 50): a 16 x 16-bit multiply-accumulate into a 64-bit sum, one store per outer trip.
// INPUT RANGE (the C is defined): any short elements (each product fits int; the sum of 50 fits long).
//
//===----------------------------------------------------------------------===//
#include "edn_fir.h"
#include "dynamatic/Integration.h"

/*****************************************************
*		FIR Filter		     *
*****************************************************/
void edn_fir (short array1[N], short coeff[ORDER], int output[N - ORDER])
{
  long int i, j, sum;

  for (i = 0; i < N - ORDER; i++)
    {
      sum = 0;
      for (j = 0; j < ORDER; j++)
	{
	  sum += array1[i + j] * coeff[j];
	}
      output[i] = sum >> 15;
    }
}

int main(void) {
  short a[N];
  short b[ORDER];
  int output[N - ORDER];
  for (int i = 0; i < N; i++)
    a[i] = (short)(37 * i - 1500);
  for (int j = 0; j < ORDER; j++)
    b[j] = (short)(3100 - 129 * j);
  CALL_KERNEL(edn_fir, a, b, output);
  return 0;
}
