#!/usr/bin/env python3
"""cwplacebo.py GRAPHDIR ROUTED_JSON WEIGHT COUNT SEEDSTR FRAC: the placebo for cwnets.py. COUNT nets drawn at random
(random.Random(SEEDSTR)) among the nets of arcs outside delay chains (as cwnets / cwslack map arcs to nets) whose every
arc has slack >= FRAC x P: as many nets as the critical cycle's, at the same weight, but nowhere near critical. The
same re-placement, without the cycle: what weighting does by moving the placement at all."""
import json, os, random, sys
_h = os.path.dirname(os.path.abspath(__file__))
for _p in ("../../repo/npnr/tools", "../../tools"):
    sys.path.insert(0, os.path.join(_h, _p))
sys.argv, (d, rj, w, cnt, seed, frac) = sys.argv[:1], sys.argv[1:7]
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
minslack = {}
for a in arcs:
    cu, cv = nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]
    if cu == cv or (hops.CHAIN.search(cu) and hops.CHAIN.search(cv) and hops.inst_of(cu) == hops.inst_of(cv)): continue
    bits = outs.get(cu, set()) & ins.get(cv, set())
    if bits:
        n = names[min(bits)]; minslack[n] = min(minslack.get(n, 1e18), a["slack"])
pool = sorted(n for n, s in minslack.items() if s >= float(frac) * P)
k = min(int(cnt), len(pool))
pick = sorted(random.Random(seed).sample(pool, k))
for n in pick: print(n, w)
print("cwplacebo: P %d, %d nets outside chains, %d with slack >= %s P; drew %d (seed %s)" % (P, len(minslack), len(pool), frac, k, seed), file=sys.stderr)
