#ifndef MODUL64_MODUL64_H
#define MODUL64_MODUL64_H
#include <stdint.h>
/* the original mont64.c's typedefs */
typedef uint64_t uint64;
typedef int64_t int64;
typedef uint64 in_int_t;
/// Embench modul64(): (x || y) mod z, xor-folded to 32 bits. Requires x < z.
int modul64 (uint64 x, uint64 y, uint64 z);
#endif
