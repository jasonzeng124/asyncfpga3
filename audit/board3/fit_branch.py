#!/usr/bin/env python3
"""Audit's own fit of a collatz branch-cost sweep (collatz_branch.sh tsv: n even odd steps cycles latmin latmax):
latency = base + a * even + b * odd, in host cycles x the clock period; own oracle check of even / odd / steps from n.
usage: fit_branch.py TSV CLK_NS [TSV2 ...]   (several files: each fitted, then the ratio of per-step costs)"""
import sys
import numpy as np
def split(n):
    e = o = 0
    while n != 1:
        if n & 1: n = 3 * n + 1; o += 1
        else: n >>= 1; e += 1
    return e, o
clk = float(sys.argv[2]); fits = []
for f in [sys.argv[1]] + sys.argv[3:]:
    rows = [l.split() for l in open(f) if l[0].isdigit()]
    ok = all(split(int(r[0])) == (int(r[1]), int(r[2])) and int(r[3]) == int(r[1]) + int(r[2]) for r in rows)
    for col, nm in ((5, "latmin"), (6, "latmax")):
        X = np.array([[1, int(r[1]), int(r[2])] for r in rows], float); Y = np.array([float(r[col]) for r in rows])
        c, *_ = np.linalg.lstsq(X, Y, rcond=None); res = Y - X @ c
        print("%s %s: %d points (oracle even/odd/steps from n: %s): base %.2f + %.4f even + %.4f odd cycles -> %.2f ns / even step, %.2f ns / odd step; max |resid| %.2f" % (
            f.split('/')[-1], nm, len(rows), ok, c[0], c[1], c[2], clk * c[1], clk * c[2], max(abs(res))))
        if nm == "latmin": fits.append(c)
    # mean ns per step over a 'typical' mix: the sweep's own total
    e = sum(int(r[1]) for r in rows); o = sum(int(r[2]) for r in rows)
    print("  sweep mix: %d even, %d odd steps" % (e, o))
if len(fits) > 1:
    print("tonight / August per-step: even %.4f, odd %.4f" % (fits[1][1] / fits[0][1], fits[1][2] / fits[0][2]))
