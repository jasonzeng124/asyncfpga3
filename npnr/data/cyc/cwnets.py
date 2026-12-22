#!/usr/bin/env python3
"""cwnets.py GRAPHDIR ROUTED_JSON WEIGHT: the nets of a route's critical cycle outside delay chains (inter- and
intra-unit arcs; hops.py's cycle), as "net weight" lines for tc/cw's NEXTPNR_NET_WEIGHTS. Each net is the one the
arc's driving cell drives into its sink cell (from the routed json's connections)."""
import json, os, sys
_h = os.path.dirname(os.path.abspath(__file__))
for _p in ("../../repo/npnr/tools", "../../tools"):  # scratch/cyc on the desktop; npnr/data/cyc in the repo
    sys.path.insert(0, os.path.join(_h, _p))
sys.argv, (d, rj, w) = sys.argv[:1], sys.argv[1:4]
import hops, maxplus
nodes, arcs, P = hops.load_graph(d)
lam, cyc = maxplus.mcr(len(nodes), arcs)
j = json.load(open(rj)); m = j["modules"][list(j["modules"])[0]]
outs, ins = {}, {}
for cn, c in m["cells"].items():
    for p, bits in c["connections"].items():
        d_ = c.get("port_directions", {}).get(p)
        for b in bits:
            if isinstance(b, int):
                (outs if d_ == "output" else ins).setdefault(cn, set()).add(b)
names = {}
for nn, n in m["netnames"].items():
    for b in n["bits"]:
        if isinstance(b, int) and (b not in names or len(nn) < len(names[b])):
            names[b] = nn
got, miss = {}, 0
for i in cyc:
    a = arcs[i]; cu, cv = nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]
    if cu == cv: continue
    k = "inter" if hops.inst_of(cu) != hops.inst_of(cv) else ("chain" if hops.CHAIN.search(cu) and hops.CHAIN.search(cv) else "intra")
    if k == "chain": continue
    bits = outs.get(cu, set()) & ins.get(cv, set())
    if not bits: miss += 1; continue
    got[names[min(bits)]] = k
for n in sorted(got): print(n, w)
print("cwnets: P %s, %d cycle arcs, %d nets (%d inter, %d intra), %d arcs unmatched" % (P, len(cyc), len(got),
      sum(v == "inter" for v in got.values()), sum(v == "intra" for v in got.values()), miss), file=sys.stderr)
