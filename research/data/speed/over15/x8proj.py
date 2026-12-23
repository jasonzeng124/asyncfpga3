#!/usr/bin/env python3
"""x8proj.py: PROJECTIONS (not measurements) of the x8 kernel-only SLOW_MAX sums.
quadrec: x8 ship latency (bench-inclusive, meas, research/data/speed/gen/suite/ref/quadrec_sS_u8.ref 'lat_ship') against
x4's (quadrec_sS_x4.ref), same seed; x4's bench share (lat - kwin_meas) assumed equal for x8; x8 kwin_meas scaled to
SLOW_MAX by x4's smax/meas ratio on the same seed; s1 (no x8 ship latency in a full reference) by the mean change.
varshift: x8 MEASURED on s3 / s4 (kwin_ship_x8 18 / 19); s1 / s2 projected with the s3 and s4 per-seed changes."""
x4 = {  # kwin_ship task.txt: kwin_meas_ps, lat_meas_ns, kwin_smax_ps
 1: (2288924, 2748, 4397250), 2: (2290425, 2736, 4379433), 3: (2303309, 2736, 4420330), 4: (2394289, 2844, 4519563)}
lat8 = {2: 2664, 3: 2688, 4: 2676}
DQ, DV = 2851.2, 3718.4
proj = {}
for s, (km, lat, ks) in x4.items():
    if s in lat8:
        k8m = km / 1000 - (lat - lat8[s]); proj[s] = k8m * (ks / km)
        print("quadrec s%d: x4 kwin_meas %.1f -> x8 %.1f (%+.1f %%); x4 smax %.1f -> x8 %.1f" % (
            s, km / 1000, k8m, 100 * (k8m / (km / 1000) - 1), ks / 1000, proj[s]))
chg = [proj[s] / (x4[s][2] / 1000) for s in proj]
m = sum(chg) / len(chg); proj[1] = x4[1][2] / 1000 * m
mean = sum(proj.values()) / 4
lo = sum(x4[s][2] / 1000 * min(chg) for s in x4) / 4; hi = sum(x4[s][2] / 1000 * max(chg) for s in x4) / 4
print("quadrec x8 4-seed mean %.0f ns (range %.0f-%.0f) -> ratio %.3f (%.3f-%.3f) against Dynamatic %.1f" % (
    mean, lo, hi, mean / DQ, lo / DQ, hi / DQ, DQ))
v4 = {1: 5335.324, 2: 5175.360, 3: 6069.338, 4: 6084.365}; v8 = {3: 5291.256, 4: 4914.613}
c = [v8[s] / v4[s] for s in v8]
for cc in c:
    tot = v8[3] + v8[4] + (v4[1] + v4[2]) * cc
    print("varshift x8 4-seed mean with s1/s2 at x%.3f: %.0f ns -> ratio %.3f" % (cc, tot / 4, tot / 4 / DV))
