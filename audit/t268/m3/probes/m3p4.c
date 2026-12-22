#include "dynamatic/Integration.h"
#define N 16
// RAW across trips through an index read from another array (indirect)
void m3p4(int a[N], int b[N], int n) {
  for (int i = 0; i < n; i++)
    a[b[i] + 1] = a[b[i]] + a[b[i] + 2] + 5;
}
int main(void) { int a[N]; int b[N]; for (int j = 0; j < N; ++j) { a[j] = j; b[j] = j; } CALL_KERNEL(m3p4, a, b, 12); return 0; }
