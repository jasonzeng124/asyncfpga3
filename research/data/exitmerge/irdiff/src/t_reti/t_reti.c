#include "t_reti.h"
#include "dynamatic/Integration.h"
int t_reti(in_int_t x, in_int_t a[N]) {
  unsigned i; for (i = 0; i < N; i += 2) if (a[i] == x) break; return (int)i;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_reti, x, a);
  return 0;
}
