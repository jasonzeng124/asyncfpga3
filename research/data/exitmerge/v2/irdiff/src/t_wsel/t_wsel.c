#include "t_wsel.h"
#include "dynamatic/Integration.h"
int t_wsel(in_int_t x, in_int_t a[N]) {
  short j = 3; int k; for (k = 0; k < 70; k++) { if (a[j & 63] == x) return k * 3 + j; j = (short)((j > 20 ? j - 17 : j * 3 + 1) ^ ((int)j >> 2)); } return -2;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_wsel, x, a);
  return 0;
}
