// sl_tree: test_memory_4's shape on the ARBITER TREE (three accessors of one array in one block, the store first), with the
// first load's word going straight into the next trip's store (no operation between them, as in test_memory_4, whose 2-way
// port deadlocked in RTL before its store operands were linked: research/data/memorder/sl). A check that the tree's
// store-then-load chain does not deadlock the same way. Callers keep n <= N. Unsigned sum: wraps, which is defined.
#include "sl_tree.h"
#include "dynamatic/Integration.h"
int sl_tree(inout_int_t a[N], in_int_t n) {
  int x = 5;
  unsigned s = 1u;
  for (int i = 0; i < n - 2; i++) {
    a[i] = x;
    x = a[i + 1];
    s += 3u * (unsigned)a[i + 2];
  }
  return (int)s;
}

int main(void) {
  inout_int_t a[N];
  for (int j = 0; j < N; j++) a[j] = 3 * j - 7;
  CALL_KERNEL(sl_tree, a, N);
  return 0;
}
