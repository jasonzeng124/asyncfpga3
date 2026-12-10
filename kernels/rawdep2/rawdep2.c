#include "rawdep2.h"
#include "dynamatic/Integration.h"

void rawdep2(inout_int_t a[N], in_int_t n) {
  for (int i = 1; i < n && i < N; i++)
    a[i] = a[i - 1] * 3 + i;
}

int main(void) {
  inout_int_t a[N];
  for (int i = 0; i < N; i++) a[i] = 7 * i - 40;
  in_int_t n = 20;
  CALL_KERNEL(rawdep2, a, n);
  return 0;
}
