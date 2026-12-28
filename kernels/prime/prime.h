#ifndef PRIME_PRIME_H
#define PRIME_PRIME_H
typedef unsigned int in_int_t;
/* the original prime.c's own typedefs and prototypes */
typedef  unsigned char  bool;
typedef  unsigned int   uint;

bool divides (uint n, uint m);
bool even (uint n);
/// Malardalen prime(): 1 if n is prime, else 0. Defined for any uint; trips sane for n <= 1000000.
bool prime (uint n);
#endif
