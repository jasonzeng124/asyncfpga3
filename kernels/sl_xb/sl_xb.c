// sl_xb: test_memory_4's shape across BLOCKS (BDC_MEM_XBLOCK's threaded token): the store in the loop body, the load in a
// then-block, its word straight into the next trip's store. A check that the cross-block token's store-then-load does not
// deadlock the way the 2-way port and the tree did before their store operands were linked (research/data/memorder/sl).
// Callers keep n <= N. Unsigned sum: wraps, which is defined.
#include "sl_xb.h"
#include "dynamatic/Integration.h"
int sl_xb(inout_int_t a[N], in_int_t b[N], in_int_t n) {
  int x = 5;
  unsigned s = 1u;
  for (int i = 0; i < n - 1; i++) {
    a[i] = x;
    if (b[i] > 0) {
      x = a[i + 1];
      s += (unsigned)x;
    }
  }
  return (int)s;
}

int main(void) {
  inout_int_t a[N];
  in_int_t b[N];
  for (int j = 0; j < N; j++) { a[j] = 3 * j - 7; b[j] = j % 3 - 1; }
  CALL_KERNEL(sl_xb, a, b, N);
  return 0;
}
