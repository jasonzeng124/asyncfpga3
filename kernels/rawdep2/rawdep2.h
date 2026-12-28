#ifndef RAWDEP2_RAWDEP2_H
#define RAWDEP2_RAWDEP2_H
#define N 32
typedef int in_int_t;
typedef int inout_int_t;
/// a[i] = a[i - 1] * 3 + i for i = 1 .. n - 1 (n clamped to N by the loop bound). Unlike rawdep, the value written feeds
/// nothing else in the loop (no accumulator), so only the memory order carries the read-after-write: the negative
/// control for decoupled in-place stores (BDC_MEM_TOKLINK / BDC_MEM_2PORT with the deps list stripped). Not a suite
/// kernel. Defined for every n and every array (int arithmetic wraps: the oracle compiles with -fwrapv).
void rawdep2(inout_int_t a[N], in_int_t n);
#endif
