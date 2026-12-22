#include "dynamatic/Integration.h"
#define N 16
// RAW across trips (store a[i] -> load a[i-1] next trip), the second load chosen by a select (if-converted by LLVM)
void m3p6(int a[N], int n) {
  for (int i = 2; i < n; i++) {
    int x = a[i - 1];
    int y = x > 0 ? a[i + 1] : a[i - 2];
    a[i] = x + y;
  }
}
int main(void) { int a[N]; for (int j = 0; j < N; ++j) a[j] = j - 5; CALL_KERNEL(m3p6, a, 14); return 0; }
