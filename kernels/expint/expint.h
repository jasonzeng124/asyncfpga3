#ifndef EXPINT_EXPINT_H
#define EXPINT_EXPINT_H
typedef int in_int_t;
long int foo(long int x);
/// Malardalen expint() (integer, "same flow, nonsensical calculations"); its 64-bit result xor-folded to 32 bits.
int expint(int n, long int x);
#endif
