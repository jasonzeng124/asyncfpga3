#!/usr/bin/env python3
"""dpgeo.py RULEDIR ROUTED_JSON [MAXMARGIN]: for each near-binding rule-A row, the geometry of launch C node (C), the
crossed latch (L) and the endpoint (E): d(C,L) + d(L,E) against d(C,E) (detour), and where C sits in its enable net's sink
box: its distance to the farthest enable sink against the least possible (the box's half-diagonal, Manhattan, CLBs)."""
import json, re, sys, collections, statistics as st
sys.argv, rj = [sys.argv[0], sys.argv[1]] + sys.argv[3:], sys.argv[2]
src = open(__file__.replace("dpgeo.py", "dpsplit.py")).read().split("tot = collections.Counter()")[0]
g = {"__name__": "x"}; exec(src, g)
m = list(json.load(open(rj))["modules"].values())[0]
LB = re.compile(r"SLICE_X(\d+)Y(\d+)")
xy = {n: (int(b.group(1)) // 2, int(b.group(2))) for n, c in m["cells"].items() for b in [LB.match(c.get("attributes", {}).get("NEXTPNR_BEL", ""))] if b}
D = lambda a, b: abs(a[0] - b[0]) + abs(a[1] - b[1])
R = []
for marg, op, launch, data, endc, endp in g["rows"]:
    r = g["longest"](launch, endc, launch.rsplit(".ctl.", 1)[0] + ".", endp)
    if not r: continue
    d, path = r; cells = [g["cell_of"](path[0][0])] + [g["cell_of"](x[1]) for x in path]
    C, E = cells[0], cells[-1]; L = next((c for c in cells if g["kind"](c) == "lat" and c != E), None)
    if not (C in xy and E in xy and L in xy): continue
    s = [xy[c] for v, w, k in g["out"][launch] if k == "wire" for c in [g["cell_of"](v)] if c in xy]
    far = max(D(xy[C], p) for p in s)
    xs, ys = [p[0] for p in s], [p[1] for p in s]
    best = min(max(D((x, y), p) for p in s) for x in range(min(xs), max(xs) + 1) for y in range(min(ys), max(ys) + 1))
    R.append((D(xy[C], xy[L]) + D(xy[L], xy[E]), D(xy[C], xy[E]), far, best, D(xy[C], xy[L])))
if R:
    print("  rows %d: path C>L>E med %s CLBs vs direct C>E med %s; C to its farthest enable sink med %s vs best possible med %s; C>L med %s" % (
        len(R), st.median(x[0] for x in R), st.median(x[1] for x in R), st.median(x[2] for x in R), st.median(x[3] for x in R), st.median(x[4] for x in R)))
