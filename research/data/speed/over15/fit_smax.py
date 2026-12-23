#!/usr/bin/env python3
"""fit_smax.py: per-call SLOW_MAX kernel windows (kwin_smax.tsv, kwin_run1_ps) of the shipped routes ->
least-squares fit  t = c0 + a*main + b*rem  (trip counts from the C semantics on kernels/<k>/vec.hex's n), and the
same for Dynamatic's cycles x its dyn_sta SLOW_MAX period.  Usage: fit_smax.py RESULTS_ROOT"""
import sys, os
import numpy as np
R = sys.argv[1]
NS = {"quadrec": [0, 1, 4, 256, 5, 3, 64, 2, 0, 33], "varshift": [0, 1, 6, 256, 12, 40, 3, 77, 0, 2]}
DYNCYC = {"quadrec": [2, 5, 6, 69, 7, 7, 21, 6, 2, 14]}
# Dynamatic x4/front_u4 SLOW_MAX STA per seed (research/data/static/dyn_cols_a21.tsv / dyn_cols_cmp.tsv, sta_smax)
DYNP = {"quadrec": [20518, 21067, 20146, 20318], "varshift": [24469, 24365, 24316, 24703]}
TASKS = {("quadrec", "x4"): ["kwin_ship/104", "kwin_ship/105", "kwin_ship/106", "kwin_ship/107"],
         ("varshift", "x4"): ["kwin_ship/132", "kwin_ship/133", "kwin_ship/134", "kwin_ship/135"],
         ("varshift", "x8"): ["kwin_ship_x8/18", "kwin_ship_x8/19"]}
def trips(n, u):
    n = max(n, 0); return n // u, n % u
def fit(t, k, u):
    X = np.array([[1, *trips(n, u)] for n in NS[k]], float)
    c, *_ = np.linalg.lstsq(X, np.array(t, float), rcond=None)
    res = np.array(t) - X @ c
    return c, abs(res).max(), X
for (k, f), ts in TASKS.items():
    u = 4 if f == "x4" else 8
    print("== %s %s (unroll %d): per call windows at SLOW_MAX, ns" % (k, f, u))
    for t in ts:
        p = os.path.join(R, t, "kwin_smax.tsv")
        rows = [l.split("\t") for l in open(p) if not l.startswith("#")]
        w = [int(r[3]) / 1000.0 for r in rows]
        c, mr, X = fit(w, k, u)
        tm = sum(X[:, 1]) * c[1]
        print("  %-16s sum %7.1f  fit c0 %5.1f/call  main %6.2f/iter  rem %6.2f/trip  (max resid %.1f)  main-loop share %.0f %%"
              % (t, sum(w), c[0], c[1], c[2], mr, 100 * tm / sum(w)))
print("== Dynamatic quadrec x4/front_u4: cycles 139; per-call fit (cycles) and x its SLOW_MAX STA per seed")
X = np.array([[1, *trips(n, 4)] for n in NS["quadrec"]], float)
c, *_ = np.linalg.lstsq(X, np.array(DYNCYC["quadrec"], float), rcond=None)
print("  cycles = %.2f + %.3f x main + %.3f x rem" % tuple(c))
for s, P in enumerate(DYNP["quadrec"], 1):
    print("  s%d P %.3f ns: per main iteration %.2f ns, total %.1f ns" % (s, P / 1000, c[1] * P / 1000, 139 * P / 1000))
