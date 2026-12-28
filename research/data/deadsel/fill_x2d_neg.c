#include "fill.h"
#include "dynamatic/Integration.h"

// fill by hand in the predicated x2 form (research/data/storepred): one exit test per two iterations. When the second
// iteration is off the path (go = 0), its store writes the first one's address and value again (an idempotent repeat),
// and every carried value is held at the first. The counter is unsigned behind n > 0, so i += 2 cannot overflow into a
// value below n (the original is defined for every n).
int fill(inout_int_t a[N], in_int_t n, in_int_t x) {
  int s = 0;
  int j = 3;
  if (n > 0) {
    for (unsigned i = 0; i < (unsigned)n; i += 2) {
      int x1 = (x ^ (x << 5)) + (int)i;
      int j1 = (j + 7) & (N - 1);
      int go = i + 1 < (unsigned)n;
      int x2 = (x1 ^ (x1 << 5)) + (int)(i + 1);
      int m = -1;                                // NEGATIVE CONTROL: s takes x2 even off the path (s is returned)
      a[j] = x1;
      a[go ? j1 : j] = go ? x2 : x1;
      s = s + (x1 >> 3) + ((x2 >> 3) & m);       // masks, not ?:, so the body stays one block (no branch)
      j = (j1 + 7) & (N - 1);                    // dead on exit: when go = 0 the loop ends and j is not read again
      x = x2;                                    // dead on exit, as j
    }
  }
  return s;
}

int main(void) {
  inout_int_t a[N];
  for (int i = 0; i < N; i++) a[i] = 5 * i - 11;
  in_int_t n = 20;
  in_int_t x = 12345;
  CALL_KERNEL(fill, a, n, x);
  return 0;
}
