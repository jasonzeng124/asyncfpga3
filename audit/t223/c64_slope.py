#!/usr/bin/env python3
"""T223 (audit, own code): collatz64 latency slope from a bench log (BENCHRES lines): steps from the C (64-bit n =
op0 | op1 << 32, the kernel's own loop), least-squares of latmin (cycles) on steps; prints ns per iteration.
usage: c64_slope.py LOG FCLK_NS"""
import re, sys
def steps(n):
    s = 0
    while n != 1:
        n = n >> 1 if n % 2 == 0 else (3 * n + 1) & ((1 << 64) - 1)
        s += 1
    return s
xs, ys = [], []
for l in open(sys.argv[1]):
    m = re.search(r'BENCHRES .*op0=([0-9a-f]+) op1=([0-9a-f]+) .*completed=(\d+) .*latmin=(\d+) ', l)
    if m and m.group(3) != '0' and ' DONE' in l:
        n = int(m.group(1), 16) | (int(m.group(2), 16) << 32)
        if n == 0: continue
        xs.append(steps(n)); ys.append(int(m.group(4)))
k = len(xs); mx = sum(xs) / k; my = sum(ys) / k
b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs)
print("collatz64: %d calls, trips %d..%d, slope %.4f cycles = %.3f ns / iteration (intercept %.2f cycles)" % (k, min(xs), max(xs), b, b * float(sys.argv[2]), my - b * mx))
