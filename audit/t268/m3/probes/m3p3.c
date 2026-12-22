#include "dynamatic/Integration.h"
#define N 16
// RAW across trips with a parametric stride s (i*s is not affine in Polly's sense when s is a parameter)
void m3p3(int a[N], int n, int s) {
  for (int i = 2; i < n; i++)
    a[i * s] = a[i * s - s] + a[i * s - 2 * s] + 5;
}
int main(void) { int a[N]; for (int j = 0; j < N; ++j) a[j] = j; CALL_KERNEL(m3p3, a, 16, 1); return 0; }
