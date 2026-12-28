#include "t_wovf.h"
#include "dynamatic/Integration.h"
int t_wovf(in_int_t x, in_int_t n, in_int_t a[N]) {
  int i; for (i = 46340 - n; i * i <= 2147395600; i++) if ((a[i & 63] == x) | (i >= 46340)) break; return i;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_wovf, x, n, a);
  return 0;
}
