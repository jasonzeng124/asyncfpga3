#include "t_wlcg.h"
#include "dynamatic/Integration.h"
int t_wlcg(in_int_t x, in_int_t a[N]) {
  unsigned s = 1; int k; for (k = 0; k < 40; k++) { if (a[s & 63] == x) return k * 7 + (int)(s & 7); s = s * 5 + 3; } return -1;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_wlcg, x, a);
  return 0;
}
