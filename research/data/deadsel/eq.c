// C-level equivalence for the dead-on-exit form: the original fill against fill_x2d (x and j advanced without the guard:
// when go = 0 the loop exits and neither is read again -- not returned, not in the exit test), every n in [-3, 70] and
// edge x. Negative control: the same unmasking applied to s, which IS returned, must differ.
#include <stdio.h>
#include <string.h>
#include <limits.h>
#define N 32
static int f0(int *a, int n, int x) { int s = 0, j = 3; for (int i = 0; i < n; i++) { x = (x ^ (x << 5)) + i; a[j] = x; s = s + (x >> 3); j = (j + 7) & (N - 1); } return s; }
static int fd(int *a, int n, int x, int neg) { int s = 0, j = 3; if (n > 0) { for (unsigned i = 0; i < (unsigned)n; i += 2) {
  int x1 = (x ^ (x << 5)) + (int)i; int j1 = (j + 7) & (N - 1); int go = i + 1 < (unsigned)n; int x2 = (x1 ^ (x1 << 5)) + (int)(i + 1);
  int m = neg ? -1 : -go; a[j] = x1; a[go ? j1 : j] = go ? x2 : x1; s = s + (x1 >> 3) + ((x2 >> 3) & m);
  j = (j1 + 7) & (N - 1); x = x2; } } return s; }
int main(void) {
  int xs[] = {12345, 0x12345678, (int)0xdeadbeef, -5, 0, 1, INT_MAX, INT_MIN}, bad = 0, tot = 0, nbad = 0;
  for (int n = -3; n <= 70; n++) for (unsigned k = 0; k < sizeof xs / sizeof *xs; k++) {
    int a[N], b[N], c[N]; for (int i = 0; i < N; i++) a[i] = b[i] = c[i] = 5 * i - 11;
    int r0 = f0(a, n, xs[k]), rd = fd(b, n, xs[k], 0), rn = fd(c, n, xs[k], 1); tot++;
    if (r0 != rd || memcmp(a, b, sizeof a)) { bad++; if (bad < 5) printf("MISMATCH n=%d x=%d\n", n, xs[k]); }
    if (r0 != rn || memcmp(a, c, sizeof a)) nbad++;
  }
  printf("dead-on-exit form: %d / %d cases equal; negative control (s unmasked too) differs on %d / %d\n", tot - bad, tot, nbad, tot);
  return bad != 0;
}
