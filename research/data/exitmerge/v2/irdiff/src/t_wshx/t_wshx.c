#include "t_wshx.h"
#include "dynamatic/Integration.h"
int t_wshx(in_int_t x, in_int_t a[N]) {
  unsigned s = 0x9e37u; int k; for (k = 0; k < 60; k++) { if (a[s & 63] == x) return k; s ^= s << 5; s ^= s >> 3; s = (s | 1) ^ (s >> 7); } return -1;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_wshx, x, a);
  return 0;
}
