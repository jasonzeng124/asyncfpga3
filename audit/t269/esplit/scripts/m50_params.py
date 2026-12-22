#!/usr/bin/env python3
"""T269: research/tools/corner/bench_gate_m50.sh's draw parameters (its embedded python, copied verbatim) for D, K."""
import random, sys, zlib
D, K = sys.argv[1], int(sys.argv[2])
j, seed = K % 100, K // 100
route = random.Random(zlib.crc32(("%s/%d" % (D, seed)).encode()))
perms = [route.sample(range(4), 4) for _ in range(3)]          # XR, RAMB, FF quarters over j = 1..4
q = [p[(j - 1) % 4] for p in perms]
r = random.Random(zlib.crc32(("%s/%d/draw" % (D, K)).encode()))
def strat(lo, hi, k):
    return lo + (hi - lo) * (k + r.random()) / 4.0
xr = strat(0.20, 0.31, q[0])
xc = max(0.0, xr + r.uniform(-0.02, 0.02))
s36 = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2305)          # item 36's night
yc = (s36 * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + r.uniform(-0.025, 0.025)
yf = (s36 * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + r.uniform(-0.025, 0.025)
s50 = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2285)          # item 50's session
def carry(y0, rho):
    return max(0.0, (s50 * (rho + y0 * (1 - rho)) - rho) / (1 - rho))
yr = carry(strat(0.25, 0.35, q[1]), 585.0 / 2454.0)
yff = carry(strat(0.30, 0.52, q[2]), 102.0 / 322.0)
print("%.4f %.4f %.4f %.4f %.4f %.4f %d/%d/%d" % (xc, xr, yc, yf, yr, yff, q[0], q[1], q[2]))
