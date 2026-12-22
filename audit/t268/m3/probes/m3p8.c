#include "dynamatic/Integration.h"
#define N 16
// RAW at a parametric distance d (a[i] written at trip i, read as a[i - d + d] ... at trip i + d)
void m3p8(int a[N], int n, int d) {
  for (int i = 8; i < n; i++)
    a[i] = a[i - d] + a[i - 8] + 5;
}
int main(void) { int a[N]; for (int j = 0; j < N; ++j) a[j] = j; CALL_KERNEL(m3p8, a, 16, 1); return 0; }
