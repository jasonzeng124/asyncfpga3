#!/usr/bin/env python3
"""fill_slope.py (audit T210, own code): ns per iteration of fill from a GLS log -- per call (BENCHRES batch), trips =
max(n, 0) with n = op0 as a signed 32-bit int (fill(a, n, x): the loop runs n times), latmin host cycles x FCLK_NS;
least-squares slope of latency against trips.
    fill_slope.py GLS_LOG [FCLK_NS=12]"""
import re, sys
f = float(sys.argv[2]) if len(sys.argv) > 2 else 12.0
pts = []
for l in open(sys.argv[1]):
    if l.startswith("BENCHRES"):
        kv = dict(re.findall(r"(\w+)=(\S+)", l))
        n = int(kv["op0"], 16); n = n - (1 << 32) if n & 0x80000000 else n
        pts.append((max(n, 0), int(kv["latmin"]) * f, int(kv["latmax"]) * f))
xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
mx, my = sum(xs) / len(xs), sum(ys) / len(ys)
b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs)
print("calls %d trips %s latmin ns %s -> slope %.3f ns / iteration, intercept %.1f ns" % (
    len(pts), [p[0] for p in pts], [round(p[1]) for p in pts], b, my - b * mx))
