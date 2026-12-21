#ifndef XBINGCD_XBINGCD_H
#define XBINGCD_XBINGCD_H
#include <stdint.h>
/* the original mont64.c's typedef */
typedef uint64_t uint64;
typedef uint64 in_int_t;
/// Embench xbinGCD(): u, v with u*(2a) - v*b = 1, returned as (u ^ v) xor-folded to 32 bits.
/// Requires a = 0 or a power of 2 <= 2^63, b odd.
int xbingcd (uint64 a, uint64 b);
#endif
