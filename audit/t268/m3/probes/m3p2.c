#include "dynamatic/Integration.h"
#define N 16
// RAW across trips through a doubling index (non-affine recurrence): store a[i] at trip k, load a[i/2] at trip k+1
void m3p2(int a[N], int n) {
  for (int i = 2; i < n; i = i * 2)
    a[i] = a[i / 2] + a[i - 1] + 5;
}
int main(void) { int a[N]; for (int j = 0; j < N; ++j) a[j] = j; CALL_KERNEL(m3p2, a, 16); return 0; }
