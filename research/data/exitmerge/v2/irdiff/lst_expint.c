#include <stdio.h>
int expint_ref(int n, long x);
static int leg_trip(int n, long x) { int nm1 = n - 1; long a, b = x + n, c = 2e6, d = 3e7, del;
  for (int i = 1; i <= 100; i++) { a = -i * (nm1 + i); b += 2; d = 10 * (a * d + b); c = b + (int)a / (int)c; del = c * d; if (del < 10000) return i; } return 101; }
int main(void) { int n; long x; while (scanf("%d %ld", &n, &x) == 2) if (x > 1) printf("%d %ld trip=%d exp=%d\n", n, x, leg_trip(n, x), expint_ref(n, x)); return 0; }
