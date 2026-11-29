#!/usr/bin/env python3
"""T189 own xorshift oracle (kernels/xorshift/xorshift.c) and latency slope on trips (= rounds, <= 0: none).
usage: oracle_xorshift.py VEC.hex GLS_LOG NRUNS FCLK_NS"""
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
vec, log, nr, fclk = sys.argv[1], sys.argv[2], int(sys.argv[3]), float(sys.argv[4])
w = open(vec).read().split(); vecs = [(int(w[i], 16), int(w[i + 1], 16)) for i in range(0, len(w), 2)]
rows = {}
for ln in open(log):
    m = re.search(r"BENCHRES batch=(\d+) .*?op0=([0-9a-f]+) op1=([0-9a-f]+) n=(\d+) completed=(\d+) .*?latmin=(\d+) latmax=(\d+) sig=([0-9a-f]+) odata=([0-9a-f]+) .*?ill=([0-9a-f]+) .* (DONE|HANG)\s*$", ln)
    if m: rows[int(m.group(1))] = m
ok = 0; X = []; Y = []
for j, (a, b) in enumerate(vecs):
    e, t = xs(a, b); m = rows.get(j)
    g = bool(m) and int(m.group(2), 16) == a and int(m.group(3), 16) == b and int(m.group(9), 16) == e and \
        int(m.group(8), 16) == sig(e, nr) and int(m.group(5)) == nr and m.group(11) == 'DONE' and int(m.group(10), 16) == 0
    ok += g
    if m: X.append(t); Y.append((int(m.group(6)) + int(m.group(7))) / 2)
    print('%2d %08x %08x trips %d exp %08x got %s %s' % (j, a, b, t, e, m.group(9) if m else 'MISSING', 'OK' if g else 'MISMATCH'))
print('oracle agreement: %d/%d' % (ok, len(vecs)))
if len(X) > 2:
    b1, b0 = np.polyfit(np.array(X, float), np.array(Y), 1)
    print('latency slope %.4f cycles = %.3f ns / iteration (intercept %.2f cycles, fclk %.1f ns, %d calls)' % (b1, b1 * fclk, b0, fclk, len(X)))
