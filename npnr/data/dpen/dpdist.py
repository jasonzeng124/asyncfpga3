#!/usr/bin/env python3
"""dpdist.py RULEDIR ROUTED_JSON [MAXMARGIN]: dpsplit.py's paths, each wire with its placement: |dx| CLB columns, |dy| rows
between driver and sink slice, and the driving net's fanout and sink bounding box (in CLBs)."""
import json, re, sys, collections, statistics as st
sys.argv, rj = [sys.argv[0], sys.argv[1]] + sys.argv[3:], sys.argv[2]
src = open(__file__.replace("dpdist.py", "dpsplit.py")).read().split("tot = collections.Counter()")[0]
g = {"__name__": "x"}; exec(src, g)
m = list(json.load(open(rj))["modules"].values())[0]
LB = re.compile(r"SLICE_X(\d+)Y(\d+)")
xy = {}
for n, c in m["cells"].items():
    b = LB.match(c.get("attributes", {}).get("NEXTPNR_BEL", ""))
    if b: xy[n] = (int(b.group(1)) // 2, int(b.group(2)))
drv_sinks = collections.defaultdict(set)
for u, vs in g["out"].items():
    for v, w, k in vs:
        if k == "wire": drv_sinks[u].add(g["cell_of"](v))
rows = collections.defaultdict(list)
for marg, op, launch, data, endc, endp in g["rows"]:
    r = g["longest"](launch, endc, launch.rsplit(".ctl.", 1)[0] + ".", endp)
    if not r: continue
    d, path = r; wires = [x for x in path if x[3] == "wire"]
    for i, (u, v, w, k) in enumerate(wires):
        cu, cv = g["cell_of"](u), g["cell_of"](v)
        if cu not in xy or cv not in xy: continue
        cls = "first" if i == 0 else ("last" if i == len(wires) - 1 else "mid")
        s = [xy[c] for c in drv_sinks[u] if c in xy]
        bb = (max(a for a, b in s) - min(a for a, b in s), max(b for a, b in s) - min(b for a, b in s)) if s else (0, 0)
        rows[cls].append((w, abs(xy[cu][0] - xy[cv][0]), abs(xy[cu][1] - xy[cv][1]), len(drv_sinks[u]), bb))
for cls in ("first", "mid", "last"):
    R = rows[cls]
    if not R: continue
    near = [x[0] for x in R if x[1] + x[2] <= 1]
    print("  %-5s n %3d  wire med %4d ps | |dx|+|dy| med %2d (CLBs) | fanout med %3d | sink bbox med %sx%s | wire when within 1 CLB: med %s (n %d)" % (
        cls, len(R), st.median(x[0] for x in R), st.median(x[1] + x[2] for x in R), st.median(x[3] for x in R),
        st.median(x[4][0] for x in R), st.median(x[4][1] for x in R), int(st.median(near)) if near else "-", len(near)))
