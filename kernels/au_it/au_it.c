// au_it: the audit's T259 shape 1d (claude/audit audit/t259/kernels.py), kept as a coverage test for BDC_MEM_XBLOCK.
// A then-block (one predecessor) loads a[t] right after its predecessor block stored a[i]; the address t comes through
// a data cond_br alone, so only the cross-block program-order token orders the load after the store (t == i reads the
// word just written). Callers keep b[i] < N. The arithmetic is the audit's in unsigned form (x and the products wrap,
// which is defined; the audit's int form overflows on its own calls, which UBSan refuses for a suite oracle).
#include "au_it.h"
#include "dynamatic/Integration.h"
int au_it(inout_int_t a[N], in_int_t b[N], in_int_t n) {
  unsigned x = 0;
  for (int i = 0; i < n; i++) {
    int t = b[i];
    unsigned u = (unsigned)t;
    a[i] = (int)(((u * x + 3u) * (u - x)) * (x + 5u) + 1u);
    if (t > 0) x = x + (unsigned)a[t];
  }
  return (int)x;
}

int main(void) {
  inout_int_t a[N];
  in_int_t b[N];
  for (int j = 0; j < N; j++) { a[j] = -1000 - j; b[j] = j; }
  CALL_KERNEL(au_it, a, b, 8);
  return 0;
}
