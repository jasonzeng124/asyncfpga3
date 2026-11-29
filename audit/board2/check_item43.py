#!/usr/bin/env python3
"""Audit's own check of board item 43 (xorshift v10 s1) from the board's raw logs. No research code imported.
oracle: kernels/xorshift/xorshift.c (x = seed; rounds times (signed; <= 0: none): x ^= x << 13; x ^= x >> 17; x ^= x << 5).
usage: check_item43.py VEC_LOG LC_STEP.tsv LC_BASE.tsv"""
import re, sys
import numpy as np
M = 0xFFFFFFFF
def xs(seed, rounds):
    r = rounds - (1 << 32) if rounds & 0x80000000 else rounds
    x = seed & M
    for _ in range(max(r, 0)):
        x ^= (x << 13) & M; x ^= x >> 17; x ^= (x << 5) & M
    return x, max(r, 0)
def sig(r, k):
    s = 0
    for _ in range(k): s = (((s << 1) & M) | (s >> 31)) ^ r
    return s
ok = 0; X = []; Y = []
for ln in open(sys.argv[1]):
    m = re.search(r"BENCHRES batch=(\d+) fclk_ps=(\d+) .*op0=([0-9a-f]+) op1=([0-9a-f]+) n=(\d+) completed=(\d+) .* latmin=(\d+) latmax=(\d+) sig=([0-9a-f]+) odata=([0-9a-f]+) .* ill=([0-9a-f]+) .* (DONE|HANG)", ln)
    if not m: continue
    b, fclk, a, r, n, comp, lmin, lmax, sg, od, ill, st = m.groups()
    e, trips = xs(int(a, 16), int(r, 16))
    good = int(od, 16) == e and int(sg, 16) == sig(e, int(n)) and comp == n and st == "DONE" and int(ill, 16) == 0
    ok += good; X.append(trips); Y.append((int(lmin) + int(lmax)) / 2)
    print("batch %2s seed %s rounds %s trips %4d expect %08x got %s %s lat %s-%s" % (b, a, r, trips, e, od, "OK" if good else "MISMATCH", lmin, lmax))
print("own oracle: %d / %d calls right" % (ok, len(X)))
X = np.array(X, float); Y = np.array(Y)
b1, b0 = np.polyfit(X, Y, 1)
print("vector run: latency vs trips over %d calls (max %d trips): %.4f cycles = %.3f ns / iteration, intercept %.2f, max |resid| %.2f" % (len(X), X.max(), b1, 12 * b1, b0, max(abs(Y - b1 * X - b0))))
for nm, f in (("step (item 43)", sys.argv[2]), ("base (item 41)", sys.argv[3])):
    t = [l.split() for l in open(f) if l[0].isdigit()]
    it = np.array([float(r[0]) for r in t])
    good = all(int(r[3]) == xs(0x92d68ca2, int(r[0]))[0] for r in t); print("loop cost %s: %d points, results = own oracle (seed 0x92d68ca2): %s" % (nm, len(t), good))
    for lab, col in (("latmin", 1), ("latmax", 2)):
        yy = np.array([float(r[col]) for r in t]); s1, s0 = np.polyfit(it, yy, 1)
        print("loop cost %s %s: %.4f cycles = %.3f ns / iteration" % (nm, lab, s1, 12 * s1))
    yy = np.array([(float(r[1]) + float(r[2])) / 2 for r in t]); s1, s0 = np.polyfit(it, yy, 1)
    print("loop cost %s mean: %.3f ns / iteration" % (nm, 12 * s1))
