#include "dynamatic/Integration.h"
#define N 16
// RAW across trips (store a[i] -> load a[i-1] of trip i+1), loop bound non-affine (i*i < n)
void m3p1(int a[N], int n) {
  for (int i = 2; i * i < n; i++)
    a[i] = a[i - 1] + a[i - 2] + 5;
}
int main(void) { int a[N]; for (int j = 0; j < N; ++j) a[j] = j; CALL_KERNEL(m3p1, a, 100); return 0; }
