#!/usr/bin/env python3
"""fibfit.py -- fibcall (u4 form) per-call latency, ours vs Dynamatic, fitted as const + main-loop iterations (4 trips
each, bb3) + remainder trips (bb5).  Ours: the edge rung's per-call latmin x 12 ns less the bench's 36 ns
(results/val_edge_b1/30-33 on origin/claude/cluster, g/<edge>_m0/benchres.txt); Dynamatic: dynamatic_est.py's per-call
cycles on the u4 fixture (equal to the farm's: sum 132) x the seed's edge period (val_dyn_* result_line.txt)."""
import re, sys, numpy as np
F = sys.argv[1]   # farm results dir
ns = [0x1e, 0x2e, 0, 0x2d, 3, 1, 0xa, 2, 0x18, 0x25, 5, 0x2c, 0x14]
dyn_cyc = [13, 17, 2, 16, 6, 2, 8, 5, 13, 14, 6, 18, 12]
dyn_edge = {1: 7795, 2: 7990, 3: 7730, 4: 7740}
ours = {}
for s, t in zip((1, 2, 3, 4), (30, 31, 32, 33)):
    r = open("%s/val_edge_b1/%d/result.txt" % (F, t)).read()
    e = re.search(r" edge=(\S+)", r).group(1)
    lat = [int(x) for x in re.findall(r"latmin=(\d+)", open("%s/val_edge_b1/%d/g/%s_m0/benchres.txt" % (F, t, e)).read())]
    ours[s] = [12 * l - 36 for l in lat]
trips = [max(n - 1, 0) for n in ns]
X = np.array([[1, tr // 4, tr % 4] for tr in trips], float)
o = np.mean([ours[s] for s in ours], axis=0)
d = np.array(dyn_cyc) * np.mean(list(dyn_edge.values())) / 1000.0
print("call n trips main rem | ours ns (mean 4 seeds, less 36) | Dynamatic ns (cycles x mean edge) | ratio")
for i, n in enumerate(ns):
    print("%2d %2d %2d %2d %d | %6.1f | %6.1f (%2d cyc) | %.2f" % (i, n, trips[i], trips[i] // 4, trips[i] % 4, o[i], d[i], dyn_cyc[i], o[i] / d[i]))
for nm, y in (("ours", o), ("Dynamatic", d)):
    c, res, *_ = np.linalg.lstsq(X, y, rcond=None)
    print("%-9s fit: %.1f ns per call + %.1f ns per main-loop iteration (4 trips) + %.1f ns per remainder trip; max |resid| %.1f ns"
          % (nm, c[0], c[1], c[2], max(abs(X @ c - y))))
print("sums: ours %.0f ns (less 36/call), Dynamatic %.0f ns" % (o.sum(), d.sum()))
