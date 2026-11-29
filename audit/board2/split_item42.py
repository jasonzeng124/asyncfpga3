#!/usr/bin/env python3
"""Item 42: latency vs (even steps, odd steps) from the board's vector run; own oracle (collatz.c)."""
import re, sys
import numpy as np
def split(n):
    e = o = 0
    while n != 1:
        if n & 1: n = 3 * n + 1; o += 1
        else: n >>= 1; e += 1
    return e, o
X, Y = [], []
for ln in open(sys.argv[1]):
    m = re.search(r"op0=([0-9a-f]+) .* latmin=(\d+) latmax=(\d+)", ln)
    if m and int(m.group(1), 16) != 1:
        e, o = split(int(m.group(1), 16)); X.append((1, e, o)); Y.append((int(m.group(2)) + int(m.group(3))) / 2)
        print("op0 %6s even %3d odd %3d lat %.1f" % (m.group(1).lstrip('0'), e, o, Y[-1]))
X = np.array(X, float); Y = np.array(Y)
c, res, rk, sv = np.linalg.lstsq(X, Y, rcond=None)
r = Y - X @ c
print("lat = %.2f + %.4f * even + %.4f * odd (cycles); per even step %.2f ns, per odd step %.2f ns; max |resid| %.2f cycles" % (c[0], c[1], c[2], 12 * c[1], 12 * c[2], max(abs(r))))
# bootstrap-free uncertainty: residual sd and covariance
dof = len(Y) - 3; s2 = (r @ r) / dof; cov = np.linalg.inv(X.T @ X) * s2
print("  sigma: even %.2f ns, odd %.2f ns (12 ns quantization dominates the residual)" % (12 * cov[1, 1] ** 0.5, 12 * cov[2, 2] ** 0.5))
