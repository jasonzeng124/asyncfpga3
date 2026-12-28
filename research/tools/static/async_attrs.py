#!/usr/bin/env python3
"""async_attrs.py NETLIST.json -- what the async-specific nextpnr mechanisms key on, counted in a yosys / nextpnr JSON:
cell attributes RLOC_GROUP / RLOC_SLOT / RLOC_COL (nextpnr-xilinx-rloc-group.patch), net attribute PLACE_WEIGHT
(nextpnr-xilinx-place-weight.patch), and the cell names the a18 / a21 async-timing patch selects on: the kernel prefix
'bridge_i.udut.' (DPATH data cones, handshake criticality 0.95, the in-place sizer's lines), '.chain.g[' (delay-line
elements), '.lat.' (latches)."""
import json, sys
d = json.load(open(sys.argv[1]))
mods = d["modules"]
top = [m for m in mods.values() if m.get("attributes", {}).get("top")] or list(mods.values())
n = dict(cells=0, nets=0, RLOC_GROUP=0, RLOC_SLOT=0, RLOC_COL=0, PLACE_WEIGHT=0, udut=0, chain=0, lat=0)
for m in top[:1]:
    for cn, c in m.get("cells", {}).items():
        n["cells"] += 1
        a = c.get("attributes", {})
        for k in ("RLOC_GROUP", "RLOC_SLOT", "RLOC_COL"):
            n[k] += k in a
        n["udut"] += cn.startswith("bridge_i.udut.")
        n["chain"] += ".chain.g[" in cn
        n["lat"] += ".lat." in cn
    for nn, net in m.get("netnames", {}).items():
        n["nets"] += 1
        n["PLACE_WEIGHT"] += "PLACE_WEIGHT" in net.get("attributes", {})
print(" ".join("%s=%d" % kv for kv in n.items()))
