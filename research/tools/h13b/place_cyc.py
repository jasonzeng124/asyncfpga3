#!/usr/bin/env python3
"""place_cyc.py ROUTED_JSON REGION A_LINK B_LINK -- where nextpnr put the cells of one region channel's handshake loop
(helper h13b): the region's join / uor / line head and tail, the input link stage A's C-element and DACK, the capture
link stage B's C-element and DACK (LINK[k] = bd_pipe stage k, LINK = a bare bd_link), with SLICE coordinates and the
Manhattan distance (slices) of each handshake hop, in the cycle's order."""
import json, re, sys
j = json.load(open(sys.argv[1])); reg, A, B = sys.argv[2:5]
top = max((m for m in j["modules"].values() if "cells" in m), key=lambda m: len(m["cells"]))
bel = {n: c.get("attributes", {}).get("NEXTPNR_BEL", "?") for n, c in top["cells"].items()}


def find(rx):
    for n, b in bel.items():
        if re.search(rx, n): return n, b
    return None, "?"


def stage(l):
    m = re.match(r"(\w+)\[(\d+)\]", l)
    return (r"\.%s\.many\.stage\[%s\]\.u\." % (m.group(1), m.group(2))) if m else (r"\.%s\." % l)


def xy(b):
    m = re.match(r"SLICE_X(\d+)Y(\d+)", b); return (int(m.group(1)), int(m.group(2))) if m else None


nchain = max([int(re.search(r"g\[(\d+)\]", n).group(1)) for n in bel if re.search(r"\.%s\.udly\.chain\.g\[\d+\]" % reg, n)] or [0])
cells = [("join (last C)", r"\.%s\.ujoin\..*u\.u$" % reg), ("uor", r"\.%s\.uor$" % reg),
         ("line g[0]", r"\.%s\.udly\.chain\.g\[0\]\." % reg), ("line g[%d] (z)" % nchain, r"\.%s\.udly\.chain\.g\[%d\]\." % (reg, nchain)),
         ("B C-element", stage(B) + r"ctl\.u\.u\$LUT6"), ("B DACK", stage(B) + r"uack\.chain\.g\[0\]"),
         ("A C-element", stage(A) + r"ctl\.u\.u\$LUT6"), ("A DACK", stage(A) + r"uack\.chain\.g\[0\]")]
prev = None
for lab, rx in cells:
    n, b = find(rx); p = xy(b)
    d = "" if prev is None or p is None else "%3d" % (abs(p[0] - prev[0]) + abs(p[1] - prev[1]))
    print("   %-16s %-26s %s  %s" % (lab, b, d, (n or "-")[:80]))
    prev = p
