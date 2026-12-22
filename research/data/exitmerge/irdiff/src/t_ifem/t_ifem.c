#include "t_ifem.h"
#include "dynamatic/Integration.h"
int t_ifem(in_int_t x, in_int_t a[N]) {
  int s = 0; int c = 0; int d = 0; int e = 0; int i;
  for (i = 0; i < N; i++) {
    if (a[i] > 0) { s = s + a[i] * 3; c++; d += 2; e ^= a[i]; } else { s = s - a[i] + 7; c += 2; d--; e += a[i]; }
    if (s == x) break;
  }
  return s * 5 + i + c * 7 + d * 11 + e;
}
int main(void) { in_int_t a[N]; in_int_t x = 3; for (int i = 0; i < N; i++) a[i] = i; CALL_KERNEL(t_ifem, x, a); return 0; }
