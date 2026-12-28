#!/usr/bin/env python3
"""mkdrv.py K KIND N TRIALS > drv.c -- an IR-level differential driver: K (the rewritten IR, compiled) against K_ref (the
C, compiled) on random arrays with planted matches (first / last / middle / none), every trial compared."""
import sys
K, KIND, N, TR = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
p = []
p.append('#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>')
if KIND == "ns":
    p.append('int %s(int, int k[5][5][5][5], int a[5][5][5][5]);\nint %s_ref(int, int k[5][5][5][5], int a[5][5][5][5]);' % (K, K))
    p.append('''int main(void) { long bad = 0, found = 0; srand(11);
 static int k[5][5][5][5], a[5][5][5][5];
 for (long t = 0; t < %d; t++) { int R = 1 + rand() %% 700; int *kp = &k[0][0][0][0], *ap = &a[0][0][0][0];
   for (int i = 0; i < 625; i++) { kp[i] = rand() %% R; ap[i] = rand() %% 2001 - 1000; }
   int x = rand() %% (R + 2); int m = t %% 5; if (m == 0) kp[0] = x; else if (m == 1) kp[624] = x; else if (m == 2) kp[4] = x;
   else if (m == 3) kp[5] = x;
   int r = %s(x, k, a), e = %s_ref(x, k, a); if (e != -1) found++; if (r != e) { if (bad < 5) printf("MISMATCH t=%%ld x=%%d got %%d want %%d\\n", t, x, r, e); bad++; } }
 printf("%s differential: %%ld mismatches over %%d calls (%%ld found)\\n", bad, %d, found); return bad != 0; }''' % (TR, K, K, K, TR))
else:
    xn = KIND == "xna"
    p.append('int %s(int, %sint *);\nint %s_ref(int, %sint *);' % (K, "int, " if xn else "", K, "int, " if xn else ""))
    p.append('''int main(void) { long bad = 0; srand(7); int a[%d];
 for (long t = 0; t < %d; t++) { int R = 1 + rand() %% (3 * %d); for (int i = 0; i < %d; i++) a[i] = rand() %% R - R / 3;
   int x = rand() %% R - R / 3; int m = t %% 8; int n = %s;
   if (m == 0) a[0] = x; else if (m == 1) a[%d - 1] = x; else if (m == 2) a[%d - 2] = x; else if (m == 3) a[1] = x;
   else if (m == 4) { for (int i = 0; i < %d; i++) if (a[i] == x) a[i] = x + 1; }
   int r = %s(x, %sa), e = %s_ref(x, %sa); if (r != e) { if (bad < 5) printf("MISMATCH t=%%ld x=%%d n=%%d got %%d want %%d\\n", t, x, n, r, e); bad++; } }
 printf("%s differential: %%ld mismatches over %%d calls\\n", bad, %d); return bad != 0; }''' % (
        N, TR, N, N, "rand() %% (%d + 1)" % N if xn else str(N), N, N, N, K, "n, " if xn else "", K, "n, " if xn else "", K, TR))
print("\n".join(p))
