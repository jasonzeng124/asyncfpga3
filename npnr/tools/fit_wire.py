#!/usr/bin/env python3
"""fit_wire.py XRAY_SDF ROUTED_JSON -- the judge's wire delay (prjxray Elmore, cells/gls/fid/xray_delay.py) of every
routed connection, against where nextpnr placed its two ends: a table by CLB-column / row distance, for a placement-
time estimate in the judge's own units.  Band 0.288 (the flow column's routing band): d = min + 0.288 (max - min)."""
import json, re, sys
from collections import defaultdict
SL = re.compile(r"SLICE_X(\d+)Y(\d+)")
B = 0.288
sdf, rj = sys.argv[1], sys.argv[2]
j = json.load(open(rj)); m = j["modules"][list(j["modules"])[0]]
loc = {}
for n, c in m["cells"].items():
    s = SL.search(c.get("attributes", {}).get("NEXTPNR_BEL", ""))
    if s:
        loc[n] = (int(s.group(1)), int(s.group(2)))
rows = []
fan = defaultdict(int)
pat = re.compile(r"\(INTERCONNECT (\S+) (\S+) \((\d+):(\d+):(\d+)\)")
for l in open(sdf):
    mm = pat.search(l)
    if not mm:
        continue
    src, dst = mm.group(1).replace("\\", ""), mm.group(2).replace("\\", "")
    lo, hi = int(mm.group(3)), int(mm.group(5))
    sc, sp = src.rsplit("/", 1); dc, dp = dst.rsplit("/", 1)
    fan[src] += 1
    rows.append((src, sc, dc, dp, lo + B * (hi - lo), lo, hi))
tab = defaultdict(list)
for src, sc, dc, dp, d, lo, hi in rows:
    if sc not in loc or dc not in loc or not dp.startswith("A"):
        continue
    (x0, y0), (x1, y1) = loc[sc], loc[dc]
    same = (x0, y0) == (x1, y1)
    dx, dy = abs(x0 // 2 - x1 // 2), abs(y0 - y1)
    f = fan[src]
    fb = 1 if f <= 1 else 2 if f <= 3 else 3 if f <= 8 else 4
    key = ("S" if same else "C" if dx == 0 and dy == 0 else "D", min(dx, 12), min(dy, 24) if dy < 8 else (dy // 4) * 4)
    tab[key].append((d, fb, lo, hi))
print("class dx dy  n   mean  p10  p50  p90   mean_fanout1  mean_fanout>8   mean_lo")
for k in sorted(tab):
    v = sorted(x[0] for x in tab[k])
    if len(v) < 5:
        continue
    f1 = [x[0] for x in tab[k] if x[1] == 1]; f4 = [x[0] for x in tab[k] if x[1] == 4]
    print("%s %2d %2d %4d %5.0f %5.0f %5.0f %5.0f   %5s   %5s   %5.0f" % (k[0], k[1], k[2], len(v), sum(v) / len(v),
          v[len(v) // 10], v[len(v) // 2], v[9 * len(v) // 10], "%.0f" % (sum(f1) / len(f1)) if f1 else "-",
          "%.0f" % (sum(f4) / len(f4)) if f4 else "-", sum(x[2] for x in tab[k]) / len(v)))
