#!/usr/bin/env python3
"""dpwhatif.py RULEDIR ROUTED_JSON [MAXMARGIN]: the route's wire delay by driver-sink Manhattan distance (median of every
placed INTERCONNECT arc, CLBs), and for each near-binding rule-A row the data path re-estimated with (a) the C node moved
to the point of its enable box that minimises the farthest enable sink, (b) also the crossed latch on the C -> E line
(d(C,L) + d(L,E) = d(C,E), split as now) -- wires replaced by the median wire at the new distance, everything else kept."""
import json, re, sys, collections, statistics as st
sys.argv, rj = [sys.argv[0], sys.argv[1]] + sys.argv[3:], sys.argv[2]
src = open(__file__.replace("dpwhatif.py", "dpsplit.py")).read().split("tot = collections.Counter()")[0]
g = {"__name__": "x"}; exec(src, g)
m = list(json.load(open(rj))["modules"].values())[0]
LB = re.compile(r"SLICE_X(\d+)Y(\d+)")
xy = {n: (int(b.group(1)) // 2, int(b.group(2))) for n, c in m["cells"].items() for b in [LB.match(c.get("attributes", {}).get("NEXTPNR_BEL", ""))] if b}
D = lambda a, b: abs(a[0] - b[0]) + abs(a[1] - b[1])
by = collections.defaultdict(list)
for u, vs in g["out"].items():
    cu = g["cell_of"](u)
    for v, w, k in vs:
        cv = g["cell_of"](v)
        if k == "wire" and cu in xy and cv in xy and cu != cv: by[D(xy[cu], xy[cv])].append(w)
med = {d: st.median(v) for d, v in by.items() if len(v) >= 20}
def W(d):
    ks = sorted(med); return med[min(ks, key=lambda k: abs(k - d))]
print("  wire by distance (CLBs: median ps): " + ", ".join("%d:%d" % (d, med[d]) for d in sorted(med) if d <= 20))
tot = [0, 0, 0]
for marg, op, launch, data, endc, endp in g["rows"]:
    r = g["longest"](launch, endc, launch.rsplit(".ctl.", 1)[0] + ".", endp)
    if not r: continue
    d, path = r; wires = [x for x in path if x[3] == "wire"]
    C, E = g["cell_of"](path[0][0]), g["cell_of"](path[-1][1])
    L = g["cell_of"](wires[0][1])
    if not (C in xy and E in xy and L in xy) or len(wires) < 2: continue
    s = [xy[c] for v, w, k in g["out"][launch] if k == "wire" for c in [g["cell_of"](v)] if c in xy]
    xs, ys = [p[0] for p in s], [p[1] for p in s]
    best = min(((max(D((x, y), p) for p in s), (x, y)) for x in range(min(xs), max(xs) + 1) for y in range(min(ys), max(ys) + 1)))[1]
    w1, wl = wires[0][2], wires[-1][2]
    LE = g["cell_of"](wires[-1][0])          # the cell driving the last wire
    da = d - w1 + W(D(best, xy[L]))          # (a) C centred
    dCE, dCL, dLE = D(best, xy[E]), D(best, xy[L]), D(xy[LE], xy[E]) if LE in xy else 0
    f = dCL / max(1, dCL + dLE)
    db = d - w1 - wl + W(round(f * dCE)) + W(round((1 - f) * dCE))   # (b) also the path straightened
    tot[0] += d; tot[1] += min(d, da); tot[2] += min(d, da, db)
print("  data D summed over rows: now %d ps; (a) C centred %d (%.1f %%); (b) + path straightened %d (%.1f %%)" % (
    tot[0], tot[1], 100.0 * (tot[1] / tot[0] - 1), tot[2], 100.0 * (tot[2] / tot[0] - 1)))
