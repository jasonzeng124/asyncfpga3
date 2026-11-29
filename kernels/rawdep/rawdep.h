#ifndef RAWDEP_RAWDEP_H
#define RAWDEP_RAWDEP_H
#define N 32
typedef int in_int_t;
typedef int inout_int_t;
/// a[i] = a[i - 1] * 3 + i for i = 1 .. n - 1 (n clamped to N by the loop bound), returns the sum of the values
/// written. Defined for every n and every array (int arithmetic wraps: the oracle compiles with -fwrapv).
int rawdep(inout_int_t a[N], in_int_t n);
#endif
