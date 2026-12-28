// ifneg: NEGATIVE CONTROL for bdc/fe_ifconv.py (ifconv helper, 2026-12-22; scratch only, not a suite kernel).
// A counted loop whose if-arm holds a store: fe_ifconv.py must refuse it (a store on a discarded path has an effect).
// FE_IFCONV_NEG=1 converts it anyway (the store runs on every trip): b[i] = x where x <= th must then be caught.
#include "ifneg.h"
#include "dynamatic/Integration.h"

int ifneg(in_int_t a[N], out_int_t b[N], in_int_t th) {
  int cnt = 0;
  for (unsigned i = 0; i < N; i++) {
    int x = a[i];
    if (x > th) {
      b[i] = x;
      cnt++;
    }
  }
  return cnt;
}

int main(void) {
  in_int_t a[N];
  out_int_t b[N];
  for (unsigned i = 0; i < N; i++) { a[i] = (int)(i * 37 % 101) - 50; b[i] = -7; }
  CALL_KERNEL(ifneg, a, b, 3);
  return 0;
}
