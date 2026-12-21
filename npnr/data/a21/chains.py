#!/usr/bin/env python3
"""chains.py NETLIST.json: the DSP48E1 cascade chains (a DSP whose *COUT bits drive another's *CIN), and their lengths."""
import json, sys, collections
m = json.load(open(sys.argv[1]))
top = [v for v in m["modules"].values() if v.get("attributes", {}).get("top")] or list(m["modules"].values())
cells = top[0]["cells"]
dsp = {n: c for n, c in cells.items() if c["type"] == "DSP48E1"}
drv = {}
for n, c in dsp.items():
    for p, bits in c["connections"].items():
        if p in ("PCOUT", "ACOUT", "BCOUT", "CARRYCASCOUT", "MULTSIGNOUT"):
            for b in bits:
                if isinstance(b, int): drv[b] = n
nxt, prv = {}, {}
for n, c in dsp.items():
    for p, bits in c["connections"].items():
        if p in ("PCIN", "ACIN", "BCIN", "CARRYCASCIN", "MULTSIGNIN"):
            for b in bits:
                if isinstance(b, int) and b in drv and drv[b] != n:
                    nxt.setdefault(drv[b], set()).add(n); prv.setdefault(n, set()).add(drv[b])
roots = [n for n in dsp if n not in prv]
lens = []
for r in roots:
    L, cur = 1, r
    while cur in nxt:
        assert len(nxt[cur]) == 1, (cur, nxt[cur]); cur = next(iter(nxt[cur])); L += 1
    lens.append(L)
print("DSP48E1 %d, chains %d, lengths %s" % (len(dsp), len(roots), sorted(collections.Counter(lens).items())))
