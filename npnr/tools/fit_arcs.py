#!/usr/bin/env python3
"""fit_arcs.py GRAPHDIR:ROUTED_JSON:NEXTPNR_SDF ... -- fit the judge's wire delay (the event graph's wire_ps) of every
arc between two slices on (a) the distance between the slices (async_timing.cc's placement-time estimate) and (b)
nextpnr's own routed delay (its routed-delay map), over the event-graph arcs of several routes."""
import json, re, sys, csv, math
from collections import defaultdict
import numpy as np
SL = re.compile(r"SLICE_X(\d+)Y(\d+)")
pat = re.compile(r"\(INTERCONNECT (\S+) (\S+) \((\d+):(\d+):(\d+)\)")
X = []; Y = []; Rn = []; Rb = []; K = []
for arg in sys.argv[1:]:
    g, rj, sdf = arg.split(":")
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
    npr = {}
    for l in open(sdf):
        mm = pat.search(l)
        if mm:
            src = mm.group(1).replace('\\', ''); dst = mm.group(2).replace('\\', '')
            k = (src.rsplit('/', 1)[0], dst.rsplit('/', 1)[0]); npr[k] = max(npr.get(k, 0), int(mm.group(5)))
    nodes = list(csv.DictReader(open(g + '/nodes.tsv'), delimiter='\t'))
    for a in csv.DictReader(open(g + '/arcs.tsv'), delimiter='\t'):
        u, v = int(a['u']), int(a['v']); dc = nodes[u]['cell']; sc = nodes[v]['cell']
        if dc not in loc or sc not in loc or dc == sc: continue
        (x0, y0), (x1, y1) = loc[dc], loc[sc]; dx, dy = abs(x0 // 2 - x1 // 2), abs(y0 - y1)
        same = 1 if (x0, y0) == (x1, y1) else 0
        fo = bitusers.get(netbits.get(nodes[u]['name'], [None])[0], 1)
        band = 0.21 if '.chain.g[' in sc else 0.288
        X.append([1, dx, dy, min(dy, 3), min(dx, 2), same, math.log2(max(1, fo)), band]); Y.append(int(a['wire_ps']))
        if (dc, sc) in npr: Rn.append(npr[(dc, sc)]); Rb.append((int(a['wire_ps']), band))
        K.append(g.split('/')[-2])
X = np.array(X, float); Y = np.array(Y, float)
c, *_ = np.linalg.lstsq(X, Y, rcond=None); p = X @ c
print("placement fit on %d arcs: coef [1,dx,dy,min(dy,3),min(dx,2),same,log2fo,band] = %s  r %.3f rms %.0f" %
      (len(Y), np.round(c, 1).tolist(), np.corrcoef(p, Y)[0, 1], np.sqrt(((p - Y) ** 2).mean())))
for kk in sorted(set(K)):
    i = [n for n, k in enumerate(K) if k == kk]
    print("   %-30s n %4d  mean judge %4.0f  mean fit %4.0f" % (kk, len(i), Y[i].mean(), p[i].mean()))
Rn = np.array(Rn, float); Rj = np.array([b[0] for b in Rb], float); Bd = np.array([b[1] for b in Rb], float)
A = np.stack([Rn, np.ones_like(Rn), (Bd - 0.21) * Rn, (Bd - 0.21)], 1)
cr, *_ = np.linalg.lstsq(A, Rj, rcond=None); pr = A @ cr
print("routed map on %d arcs: judge = (%.3f + %.3f (band-0.21)) d + %.1f + %.1f (band-0.21)   r %.3f rms %.0f" %
      (len(Rn), cr[0], cr[2], cr[1], cr[3], np.corrcoef(pr, Rj)[0, 1], np.sqrt(((pr - Rj) ** 2).mean())))
