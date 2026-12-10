// sl_raw: a store, then a load of the same array in the same block -- one 2-way arbitrated memory port with the STORE
// first (bdc's ss_fork for a store before a load, 2026-12-08; Dynamatic's test_memory_4 has this pair but its load never
// reads the word its store writes, so it cannot show the order). a[b[i]] = s + i; then s += 3 * a[c[i]].
// Callers keep 0 <= b[i], c[i] < N and c[i] in {b[0], ..., b[i]}: every word a call reads was written earlier in the same
// call, so the result does not depend on a's initial words (the bench's runs agree), and c[i] == b[i] reads the word the
// same iteration just stored. Only the program-order chain (the store's completion forked to the load's token) orders
// that load after that store; without it (BDC_MEM_SL_NEG=1, a negative control) the load can read a stale word.
// Unsigned arithmetic: s and the products wrap, which is defined (a suite oracle must be UB-clean).
#include "sl_raw.h"
#include "dynamatic/Integration.h"
int sl_raw(inout_int_t a[N], in_int_t b[N], in_int_t c[N], in_int_t n) {
  unsigned s = 1u;
  for (int i = 0; i < n; i++) {
    a[b[i]] = (int)(s + (unsigned)i);
    s += 3u * (unsigned)a[c[i]];
  }
  return (int)s;
}

int main(void) {
  inout_int_t a[N];
  in_int_t b[N];
  in_int_t c[N];
  for (int j = 0; j < N; j++) { a[j] = -1000 - j; b[j] = j; c[j] = j; }
  CALL_KERNEL(sl_raw, a, b, c, 16);
  return 0;
}
