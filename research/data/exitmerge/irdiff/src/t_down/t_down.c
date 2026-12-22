#include "t_down.h"
#include "dynamatic/Integration.h"
int t_down(in_int_t x, in_int_t a[N]) {
  int i; for (i = N - 1; i >= 0; i--) if (a[i] == x) break; return i;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_down, x, a);
  return 0;
}
