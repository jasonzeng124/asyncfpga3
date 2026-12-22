#include "t_pol.h"
#include "dynamatic/Integration.h"
int t_pol(in_int_t x, in_int_t a[N]) {
  int i; for (i = 0; i < N; i += 3) { if (!(a[i] < x)) break; } return i;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_pol, x, a);
  return 0;
}
