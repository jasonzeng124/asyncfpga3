#!/usr/bin/env python3
"""T186: simulated ns per iteration of a quadrec route = slope of call latency (host cycles, 12 ns) on trip count
(trips = max(n, 0), n signed; kernels/quadrec/quadrec.c), from a GLS log's BENCHRES lines (own vectors vec_own.hex).
usage: slope_quadrec.py GLS_LOG [FCLK_NS]"""
import re, sys
import numpy as np
f = float(sys.argv[2]) if len(sys.argv) > 2 else 12.0
X, Y = [], []
for ln in open(sys.argv[1]):
    m = re.search(r"BENCHRES batch=\d+ .*?op0=([0-9a-f]+) op1=([0-9a-f]+) .*?latmin=(\d+) latmax=(\d+) .* DONE", ln)
    if m:
        n = int(m.group(2), 16); n = n - (1 << 32) if n & 0x80000000 else n
        X.append(min(max(n, 0), 1 << 20)); Y.append((int(m.group(3)) + int(m.group(4))) / 2)
X = np.array(X, float); Y = np.array(Y)
b1, b0 = np.polyfit(X, Y, 1)
print("%s: %d calls (trips %d-%d): %.4f cycles = %.3f ns / iteration, intercept %.2f, max |resid| %.2f" % (
    sys.argv[1].split('/')[-1], len(X), X.min(), X.max(), b1, f * b1, b0, max(abs(Y - b1 * X - b0))))
