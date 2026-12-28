// C-level equivalence: the original fill against the x2 form, every n in [-3, 70] and the edge values, several x
#include <stdio.h>
#include <string.h>
#include <limits.h>
#define N 32
static int f0(int *a, int n, int x) { int s = 0, j = 3; for (int i = 0; i < n; i++) { x = (x ^ (x << 5)) + i; a[j] = x; s = s + (x >> 3); j = (j + 7) & (N - 1); } return s; }
static int f2(int *a, int n, int x) { int s = 0, j = 3; if (n > 0) { for (unsigned i = 0; i < (unsigned)n; i += 2) { int x1 = (x ^ (x << 5)) + (int)i; int j1 = (j + 7) & (N - 1); int go = i + 1 < (unsigned)n; int x2 = (x1 ^ (x1 << 5)) + (int)(i + 1); int m = -go; a[j] = x1; a[go ? j1 : j] = go ? x2 : x1; s = s + (x1 >> 3) + ((x2 >> 3) & m); j = (j1 + (7 & m)) & (N - 1); x = go ? x2 : x1; } } return s; }
int main(void) {
  int xs[] = {12345, 0x12345678, (int)0xdeadbeef, -5, 0, 1, INT_MAX, INT_MIN}, bad = 0, tot = 0;
  for (int n = -3; n <= 70; n++) for (unsigned k = 0; k < sizeof xs / sizeof *xs; k++) {
    int a[N], b[N]; for (int i = 0; i < N; i++) a[i] = b[i] = 5 * i - 11;
    int r0 = f0(a, n, xs[k]), r2 = f2(b, n, xs[k]); tot++;
    if (r0 != r2 || memcmp(a, b, sizeof a)) { bad++; if (bad < 5) printf("MISMATCH n=%d x=%d\n", n, xs[k]); }
  }
  // a negative control: the x2 form with the off-path store NOT held (writes x2 at j1 even when go = 0) must differ
  int nc = 0; for (int n = 1; n <= 9; n += 2) { int a[N], b[N]; for (int i = 0; i < N; i++) a[i] = b[i] = 5 * i - 11;
    f0(a, n, 7); int s = 0, j = 3, x = 7; for (unsigned i = 0; i < (unsigned)n; i += 2) { int x1 = (x ^ (x << 5)) + (int)i; int j1 = (j + 7) & (N - 1);
      int x2 = (x1 ^ (x1 << 5)) + (int)(i + 1); b[j] = x1; b[j1] = x2; s += (x1 >> 3) + (x2 >> 3); j = (j1 + 7) & (N - 1); x = x2; }
    nc += memcmp(a, b, sizeof a) != 0; }
  printf("equivalence: %d / %d cases equal; negative control (off-path store not held) differs on %d / 5 odd n\n", tot - bad, tot, nc);
  return bad != 0;
}
