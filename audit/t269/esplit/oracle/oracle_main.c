/* T269 esplit oracle: reads "op0 op1" hex lines (bench v1 vector file), prints prime(op0) per line, from prime.c's own
   prime() compiled by gcc (unsigned 32-bit arithmetic as written). */
#include <stdio.h>
#include "prime.h"
int main(int argc, char **argv) {
  FILE *f = fopen(argv[1], "r"); unsigned a, b; int j = 0;
  while (fscanf(f, "%x %x", &a, &b) == 2) { printf("%d %08x %u\n", j++, a, (unsigned)prime(a)); }
  return 0;
}
