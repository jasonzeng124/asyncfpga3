#include "t_wmul.h"
#include "dynamatic/Integration.h"
int t_wmul(in_int_t x, in_int_t a[N]) {
  int i; for (i = 0; i * i < 4000; i++) if (a[i] == x) break; return i;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_wmul, x, a);
  return 0;
}
