#!/usr/bin/env python3
"""cwslack.py GRAPHDIR ROUTED_JSON WEIGHT FRAC: the nets of every arc outside delay chains whose cycle slack is at most
FRAC x P (the graph's slack_ps), as "net weight" lines: all near-critical cycles, not only the critical one."""
import json, os, sys
_h = os.path.dirname(os.path.abspath(__file__))
for _p in ("../../repo/npnr/tools", "../../tools"):  # scratch/cyc on the desktop; npnr/data/cyc in the repo
    sys.path.insert(0, os.path.join(_h, _p))
sys.argv, (d, rj, w, frac) = sys.argv[:1], sys.argv[1:5]
import hops
nodes, arcs, P = hops.load_graph(d)
j = json.load(open(rj)); m = j["modules"][list(j["modules"])[0]]
outs, ins = {}, {}
for cn, c in m["cells"].items():
    for p, bits in c["connections"].items():
        dd = c.get("port_directions", {}).get(p)
        for b in bits:
            if isinstance(b, int): (outs if dd == "output" else ins).setdefault(cn, set()).add(b)
names = {}
for nn, n in m["netnames"].items():
    for b in n["bits"]:
        if isinstance(b, int) and (b not in names or len(nn) < len(names[b])): names[b] = nn
got, nar = {}, 0
for a in arcs:
    cu, cv = nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]
    if cu == cv or a["slack"] > float(frac) * P: continue
    if hops.CHAIN.search(cu) and hops.CHAIN.search(cv) and hops.inst_of(cu) == hops.inst_of(cv): continue
    bits = outs.get(cu, set()) & ins.get(cv, set())
    if bits: got[names[min(bits)]] = 1; nar += 1
for n in sorted(got): print(n, w)
print("cwslack: P %d, slack <= %s P: %d arcs, %d nets (of %d arcs in the graph)" % (P, frac, nar, len(got), len(arcs)), file=sys.stderr)
