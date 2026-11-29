#!/usr/bin/env python3
"""T189 own collatz oracle (kernels/collatz/collatz.c: steps until n == 1; even n >> 1, odd 3n + 1) and latency slope.
usage: oracle_collatz.py VEC.hex GLS_LOG NRUNS FCLK_NS"""
import re, sys
import numpy as np
M = 0xFFFFFFFF
def steps(n):
    n = n - (1 << 32) if n & 0x80000000 else n
    s = 0
    while n != 1:
        n = (n >> 1) if (n & 1) == 0 else 3 * n + 1; s += 1
    return s
def sig(r, k):
    s = 0
    for _ in range(k): s = (((s << 1) & M) | (s >> 31)) ^ r
    return s
vec, log, nr, fclk = sys.argv[1], sys.argv[2], int(sys.argv[3]), float(sys.argv[4])
w = open(vec).read().split(); vecs = [int(w[i], 16) for i in range(0, len(w), 2)]
rows = {}
for ln in open(log):
    m = re.search(r"BENCHRES batch=(\d+) .*?op0=([0-9a-f]+) .*? n=(\d+) completed=(\d+) .*?latmin=(\d+) latmax=(\d+) sig=([0-9a-f]+) odata=([0-9a-f]+) .*?ill=([0-9a-f]+) .* (DONE|HANG)\s*$", ln)
    if m: rows[int(m.group(1))] = m
ok = 0; X = []; Y = []
for j, a in enumerate(vecs):
    e = steps(a); m = rows.get(j)
    g = bool(m) and int(m.group(2), 16) == a and int(m.group(8), 16) == e and int(m.group(7), 16) == sig(e, nr) and \
        int(m.group(4)) == nr and m.group(10) == 'DONE' and int(m.group(9), 16) == 0
    ok += g
    if m: X.append(e); Y.append((int(m.group(5)) + int(m.group(6))) / 2)
    print('%2d %08x steps %4d got %s lat %s %s' % (j, a, e, int(m.group(8), 16) if m else 'MISSING', (m.group(5) + '-' + m.group(6)) if m else '-', 'OK' if g else 'MISMATCH'))
print('oracle agreement: %d/%d' % (ok, len(vecs)))
if len(X) > 2:
    b1, b0 = np.polyfit(np.array(X, float), np.array(Y), 1)
    print('latency slope %.4f cycles = %.3f ns / iteration (intercept %.2f cycles, fclk %.1f ns, %d calls)' % (b1, b1 * fclk, b0, fclk, len(X)))
