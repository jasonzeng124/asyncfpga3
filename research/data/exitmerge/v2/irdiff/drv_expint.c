/* IR differential for expint (exitwide helper 2026-12-22): the rewritten IR (expint) against the C (expint_ref,
   kernels/expint/expint.c compiled with -O1 -fwrapv); expected values from the C only, on the inputs (stdin, "n x") on which the
   C is UB-free (ubf_expint.c's gcc -fsanitize=undefined filter). Counts the x > 1 leg's calls by the trip they return on
   (a copy of that leg's loop, run here only to count). */
#include <stdio.h>
int expint(int n, long x); int expint_ref(int n, long x);
static int leg_trip(int n, long x) { int nm1 = n - 1; long a, b = x + n, c = 2e6, d = 3e7, del;
  for (int i = 1; i <= 100; i++) { a = -i * (nm1 + i); b += 2; d = 10 * (a * d + b); c = b + (int)a / (int)c; del = c * d; if (del < 10000) return i; } return 101; }
int main(void) { int n; long x; long bad = 0, calls = 0, leg = 0, bytrip[102] = {0};
  while (scanf("%d %ld", &n, &x) == 2) { int r = expint(n, x), e = expint_ref(n, x); calls++;
    if (x > 1) { leg++; bytrip[leg_trip(n, x)]++; }
    if (r != e) { if (bad < 8) printf("MISMATCH n=%d x=%ld got %d want %d\n", n, x, r, e); bad++; } }
  printf("expint differential: %ld mismatches over %ld calls (%ld on the x > 1 leg, the rewritten loop: returned on trip", bad, calls, leg);
  for (int t = 1; t <= 101; t++) if (bytrip[t]) printf(" %d: %ld", t, bytrip[t]); printf(")\n"); return bad != 0; }
