#include "dynamatic/Integration.h"
#define N 16
// RAW across trips, data-dependent exit in a do-while (store last; exit test on a register, not memory)
void m3p5(int a[N], int n) {
  int i = 2; int s = 0;
  do {
    int x = a[i - 1]; int y = a[i - 2];
    s += x;
    a[i] = x + y + 5;
    i++;
  } while (s < n && i < N);
}
int main(void) { int a[N]; for (int j = 0; j < N; ++j) a[j] = j; CALL_KERNEL(m3p5, a, 1000); return 0; }
