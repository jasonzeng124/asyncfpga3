#!/usr/bin/env python3
"""x8proj2.py: x8 projections redone at 09:41Z with kwin_ship_x8 tasks 8 (quadrec s1) and 17 (varshift s2) measured
(origin/claude/cluster a5a0a0fbdd). PROJECTIONS, not measurements, except where marked 'meas'."""
DQ, DV = 2851.2, 3718.4
v4 = {1: 5335.324, 2: 5175.360, 3: 6069.338, 4: 6084.365}
v8 = {2: 4786.623, 3: 5291.256, 4: 4914.613}          # meas, kwin_smax_ps / 1000
c = [v8[s] / v4[s] for s in v8]
for cc in (min(c), max(c), 1.0):
    m = (sum(v8.values()) + v4[1] * cc) / 4
    print("varshift: s1 at x%.3f of x4 -> 4-seed x8 mean %.1f ns, ratio %.3f" % (cc, m, m / DV))
q8s1 = 4095.952                                        # meas, task 8
q8s4 = [4740 - 495, 4740 - 440]                         # bench sum (this helper, SLOW_MAX) minus 440-495 ns bench share
q8s23 = [4241.8, 4328.2]                                # x8proj.txt (meas ship latencies)
for s4 in q8s4:
    m = (q8s1 + s4 + sum(q8s23)) / 4
    print("quadrec: s4 %.0f -> 4-seed x8 mean %.1f ns, ratio %.3f (x4 4429.1, ratio 1.553)" % (s4, m, m / DQ))
