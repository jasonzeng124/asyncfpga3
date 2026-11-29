#!/usr/bin/env python3
"""est_vs_route.py TEMPLATE NODES_TSV ROUTED_JSON NEXTPNR_SDF -- for every template arc: async_timing.cc's
placement-time estimate (distance fit) against its routed-delay map, on one route; summary by distance class."""
import json, re, sys, csv, math
from collections import defaultdict
SL = re.compile(r"SLICE_X(\d+)Y(\d+)")
tm, nodes_tsv, rj, sdf = sys.argv[1:5]
j = json.load(open(rj)); m = j["modules"][list(j["modules"])[0]]
loc = {}
for n, c in m["cells"].items():
    s = SL.search(c.get("attributes", {}).get("NEXTPNR_BEL", ""))
    if s: loc[n] = (int(s.group(1)), int(s.group(2)))
bitusers = defaultdict(int)
for cn, c in m['cells'].items():
    for p, bits in c['connections'].items():
        if c.get('port_directions', {}).get(p, 'input') == 'input':
            for b in bits: bitusers[b] += 1
netbits = {nn: nv['bits'] for nn, nv in m['netnames'].items()}
pat = re.compile(r"\(INTERCONNECT (\S+) (\S+) \((\d+):(\d+):(\d+)\)")
npr = {}
for l in open(sdf):
    mm = pat.search(l)
    if mm:
        src = mm.group(1).replace('\\', ''); dst = mm.group(2).replace('\\', '')
        k = (src.rsplit('/', 1)[0], dst.rsplit('/', 1)[0]); npr[k] = max(npr.get(k, 0), int(mm.group(5)))
nodes = list(csv.DictReader(open(nodes_tsv), delimiter='\t'))
stat = defaultdict(lambda: [0, 0.0, 0.0])
for l in open(tm):
    f = l.rstrip('\n').split('\t')
    if f[0] != 'A': continue
    u, band, sink = int(f[1]), float(f[6]), f[7]
    drv = nodes[u]['cell']
    if drv not in loc or sink not in loc or drv == sink or (drv, sink) not in npr: continue
    (x0, y0), (x1, y1) = loc[drv], loc[sink]
    dx, dy = abs(x0 // 2 - x1 // 2), abs(y0 - y1); same = 1 if (x0, y0) == (x1, y1) else 0
    fo = bitusers.get(netbits.get(nodes[u]['name'], [None])[0], 1)
    est = max(150, 172.7 + 45.6 * dx + 16.1 * dy + 33.0 * min(dy, 3) + 25.7 * min(dx, 2) - 47.7 * same +
              20.3 * math.log2(max(1, fo)) + 616.7 * band)
    d = npr[(drv, sink)]
    rt = max(150, (0.642 + 0.1 * (band - 0.21)) * d + 126 + 51 * (band - 0.21))
    cls = "same slice" if same else "same CLB" if dx == 0 and dy == 0 else "1-2" if dx + dy <= 2 else "3-5" if dx + dy <= 5 else ">5"
    s = stat[cls]; s[0] += 1; s[1] += est; s[2] += rt
for k, s in sorted(stat.items()):
    print("%-10s n %4d  estimate %5.0f  routed-map %5.0f  (routed/estimate %.2f)" % (k, s[0], s[1] / s[0], s[2] / s[0], s[2] / s[1]))
