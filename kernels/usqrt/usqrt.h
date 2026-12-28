#ifndef USQRT_USQRT_H
#define USQRT_USQRT_H
typedef unsigned long in_int_t;
/// MiBench usqrt(): floor(sqrt(x mod 2^32) * 2^16) (BITSPERLONG 32), xor-folded to 32 bits. Any x.
int usqrt(unsigned long x);
#endif
