#ifndef BIT_COUNT_BIT_COUNT_H
#define BIT_COUNT_BIT_COUNT_H
typedef long in_int_t;
#define CDECL   /* as the original's extkword.h defines it outside OS/2, Win32 and MS-DOS */
/// MiBench bit_count(): the number of bits set in x. Defined for 0 <= x <= LONG_MAX.
int CDECL bit_count(long x);
#endif
