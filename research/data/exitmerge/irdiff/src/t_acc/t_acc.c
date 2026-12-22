#include "t_acc.h"
#include "dynamatic/Integration.h"
int t_acc(in_int_t x, in_int_t a[N]) {
  int s = 0; int i; for (i = 0; i < N; i++) { s += a[i]; if (a[i] > x) break; } return s * 7 + i;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_acc, x, a);
  return 0;
}
