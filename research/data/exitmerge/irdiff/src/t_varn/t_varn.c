#include "t_varn.h"
#include "dynamatic/Integration.h"
int t_varn(in_int_t x, in_int_t n, in_int_t a[N]) {
  int i; for (i = 0; i < n; i++) if (a[i] == x) return i * 2 + 1; return -5;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_varn, x, n, a);
  return 0;
}
