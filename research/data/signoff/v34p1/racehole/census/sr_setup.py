#!/usr/bin/env python3
"""sr_setup.py TREE SDF -- does the SR setup (nextpnr's 100 ps, prjxray RECOVERY up to 404 ps) set the period? dyn_sta.py's
own parse_sdf + sta at SLOW_MAX (band 1.0, every cell at 1.0), ideal clock; the worst D/CE/other endpoint vs the worst SR
endpoint, then with SR setup raised to 404 ps (prjxray RECOVERY max, REG_INIT_FF_QL SLICEL/M)."""
import os, re, sys
T, sdf = sys.argv[1:3]
sys.path.insert(0, os.path.join(T, "research/tools/suite"))
import dyn_sta as S
r = S.parse_sdf(sdf, 1.0, {})
arcs, launch, setup = r[0], r[1], r[2]
best, path, uns, ncap = S.sta(arcs, launch, setup)
print("%s: period (SLOW_MAX, ideal clock) %.1f ps, end %s, %d captures" % (os.path.basename(os.path.dirname(os.path.dirname(sdf))), best, path[-1][0] if path else "-", ncap))
sr = {n: v for n, v in setup.items() if n[1] == "SR"}
print("  SR setups in the SDF: %s" % sorted(set(sr.values())))
s2 = dict(setup); s2.update({n: max(v, 404.0) for n, v in sr.items()})
b2, p2, _, _ = S.sta(arcs, launch, s2)
print("  with SR setup 404 ps: period %.1f ps (%+.1f), end %s" % (b2, b2 - best, p2[-1][0] if p2 else "-"))
s3 = {n: v for n, v in setup.items() if n[1] != "SR"}
b3, _, _, _ = S.sta(arcs, launch, s3)
print("  without SR endpoints: %.1f ps" % b3)
