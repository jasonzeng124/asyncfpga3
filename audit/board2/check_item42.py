#!/usr/bin/env python3
"""Audit's own check of board item 42 (collatz v10 s1) from the board's raw logs. No research code imported.
oracle: kernels/collatz/collatz.c (steps until n == 1; even: n >> 1, odd: 3n + 1; int32).
sig per batch: fold over the batch's runs of s = rotl1(s) ^ result, from 0 (the bench's signature).
usage: check_item42.py VEC_LOG LC_STEP.tsv LC_BASE.tsv"""
import re, sys
import numpy as np
M = 0xFFFFFFFF
def steps(n):
    n = n - (1 << 32) if n & 0x80000000 else n
    s = 0
    while n != 1:
        n = (n >> 1) if (n & 1) == 0 else 3 * n + 1
        s += 1
        if s > 10**6: return None
    return s
def sig(r, k):
    s = 0
    for _ in range(k): s = (((s << 1) & M) | (s >> 31)) ^ r
    return s
rows = []
ok = 0
for ln in open(sys.argv[1]):
    m = re.search(r"BENCHRES batch=(\d+) fclk_ps=(\d+) .*op0=([0-9a-f]+) .* n=(\d+) completed=(\d+) .* latmin=(\d+) latmax=(\d+) sig=([0-9a-f]+) odata=([0-9a-f]+) .* ill=([0-9a-f]+) .* (DONE|HANG)", ln)
    if not m: continue
    b, fclk, op0, n, comp, lmin, lmax, sg, od, ill, st = m.groups()
    e = steps(int(op0, 16)); good = (int(od, 16) == e and int(sg, 16) == sig(e, int(n)) and comp == n and st == "DONE" and int(ill, 16) == 0)
    ok += good
    rows.append((e, int(lmin), int(lmax), int(fclk)))
    print("batch %2s op0 %8s steps %4d odata %4d sig %s %s lat %s-%s" % (b, op0, e, int(od, 16), sg, "OK" if good else "MISMATCH", lmin, lmax))
print("own oracle: %d / %d calls right" % (ok, len(rows)))
x = np.array([r[0] for r in rows], float); y = np.array([(r[1] + r[2]) / 2 for r in rows], float); fclk = rows[0][3] / 1000.0
b1, b0 = np.polyfit(x, y, 1)
res = y - (b1 * x + b0)
print("vector run, latency (mean of min/max, cycles) vs steps over %d calls: slope %.4f cycles = %.3f ns / iteration (fclk %.1f ns), intercept %.2f, max |resid| %.2f cycles" % (len(x), b1, b1 * fclk, fclk, b0, max(abs(res))))
xs = x[x >= 20]; ys = y[x >= 20]
c1, c0 = np.polyfit(xs, ys, 1)
print("  calls with >= 20 steps only (%d): %.3f ns / iteration" % (len(xs), c1 * fclk))
for nm, f in (("step (item 42)", sys.argv[2]), ("base (item 39)", sys.argv[3])):
    t = [l.split() for l in open(f) if l[0].isdigit()]
    it = np.array([float(r[0]) for r in t]); lmn = np.array([float(r[1]) for r in t]); lmx = np.array([float(r[2]) for r in t])
    bad = [r for r in t if steps(int(r[3])) is None] 
    for lab, yy in (("latmin", lmn), ("latmax", lmx), ("mean", (lmn + lmx) / 2)):
        s1, s0 = np.polyfit(it, yy, 1)
        print("loop cost %s %s: slope %.4f cycles = %.3f ns / iteration" % (nm, lab, s1, s1 * fclk))
    print("  results = iters: %s" % all(int(r[3]) == int(r[0]) for r in t))
