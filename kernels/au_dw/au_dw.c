// au_dw: the audit's T259 shape 1c (claude/audit audit/t259/kernels.py), kept as a coverage test for BDC_MEM_XBLOCK.
// A do-while's exit block has ONE predecessor, so the exit load's address (i + m) comes through the data cond_br alone:
// no control_merge index and no control-triggered constant on its path. Only the cross-block program-order token
// orders that load after the loop's last store; without it (BDC_MEM_XBLOCK_NEG=1) the load can read a stale word.
// Callers keep 0 <= n + m < n (m < 0).
#include "au_dw.h"
#include "dynamatic/Integration.h"
int au_dw(inout_int_t a[N], in_int_t n, in_int_t m) {
  int i = 0;
  do { a[i] = ((i * m + 3) * (i + m)) * (m - i) + 7; i++; } while (i < n);
  return a[i + m];
}

int main(void) {
  inout_int_t a[N];
  for (int j = 0; j < N; j++) a[j] = -1000 - j;
  CALL_KERNEL(au_dw, a, 8, -1);
  return 0;
}
