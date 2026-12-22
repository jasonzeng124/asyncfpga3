#include "dynamatic/Integration.h"
#define N 16
// RAW across trips with a data-dependent step (non-affine induction): store a[i], next trip loads a[i + s - 1] and s >= 1
void m3p9(int a[N], int b[N], int n) {
  int i = 1;
  while (i < n) {
    int s = b[i];
    a[i] = a[i - 1] + a[0] + 1;
    i = i + s;
  }
}
int main(void) { int a[N]; int b[N]; for (int j = 0; j < N; ++j) { a[j] = j; b[j] = 1; } CALL_KERNEL(m3p9, a, b, 14); return 0; }
