#!/usr/bin/env python3
"""lut_hops.py ROUTED_JSON XRAY_SDF: the judge's delay (flow column: min + 0.288 (max - min)) of every LUT -> LUT
connection of a route, by relation (same slice / same CLB / other) and, within a slice, by (source LUT, dest LUT, pin)."""
import json, re, sys, statistics as st
from collections import defaultdict
j = json.load(open(sys.argv[1]))
m = [v for k, v in j['modules'].items()][0]
bel = {}
for n, c in m['cells'].items():
    b = c.get('attributes', {}).get('NEXTPNR_BEL')
    if b:
        bel[n] = b
R = re.compile(r'\(INTERCONNECT (\S+)/(\w+) (\S+)/(\w+) \((\d+):(\d+):(\d+)\)')
LB = re.compile(r'^SLICE_X(\d+)Y(\d+)/([A-D])([56])LUT$')
tab = defaultdict(list)
rel = defaultdict(list)
for l in open(sys.argv[2]):
    mm = R.search(l)
    if not mm:
        continue
    s, sp, d, dp = mm.group(1).replace('\\', ''), mm.group(2), mm.group(3).replace('\\', ''), mm.group(4)
    lo, hi = int(mm.group(5)), int(mm.group(7))
    v = lo + 0.288 * (hi - lo)
    bs, bd = bel.get(s), bel.get(d)
    if not bs or not bd:
        continue
    a, b = LB.match(bs), LB.match(bd)
    if not a or not b or sp not in ('O6', 'O5') or not dp.startswith('A'):
        continue
    xs, ys, xd, yd = int(a.group(1)), int(a.group(2)), int(b.group(1)), int(b.group(2))
    if (xs, ys) == (xd, yd):
        r = 'same slice'
        tab[(a.group(3) + sp[1], b.group(3), dp)].append(v)
    elif xs // 2 == xd // 2 and ys == yd:
        r = 'same CLB'
    elif abs(xs // 2 - xd // 2) + abs(ys - yd) <= 1:
        r = 'adjacent CLB'
    else:
        r = 'farther'
    rel[r].append(v)
for r in ('same slice', 'same CLB', 'adjacent CLB', 'farther'):
    v = rel[r]
    if v:
        print('%-13s n %5d  min %4.0f  p10 %4.0f  median %4.0f  p90 %4.0f' % (r, len(v), min(v), sorted(v)[len(v) // 10],
                                                                           st.median(v), sorted(v)[9 * len(v) // 10]))
print('same slice, source LUT (output 6 / 5) -> dest LUT, pin: n, median, min-max')
rows = sorted(tab.items(), key=lambda kv: st.median(kv[1]))
for (k, v) in rows:
    if len(v) >= 3:
        print('  %s%s -> %s %s  n %3d  median %4.0f  (%4.0f - %4.0f)' % (k[0][0], k[0][1], k[1], k[2], len(v), st.median(v), min(v), max(v)))
