#!/usr/bin/env python3
"""samearcs.py REFGRAPH GRAPH...: the reference route's critical-cycle arcs outside delay chains, found by (cell u, edge,
cell v, pin) in each other route's event graph: their summed wire there, and each graph's own P."""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../repo/npnr/tools"))
import hops, maxplus
def key(nodes, a):
    nu, nv = nodes[a["u"]], nodes[a["v"]]
    return (nu["cell"], nu["edge"], nv["cell"], a["pin"])
nodes, arcs, P = hops.load_graph(sys.argv[1])
lam, cyc = maxplus.mcr(len(nodes), arcs)
want = []
for i in cyc:
    a = arcs[i]; cu, cv = nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]
    if cu == cv or (hops.CHAIN.search(cu) and hops.CHAIN.search(cv) and hops.inst_of(cu) == hops.inst_of(cv)): continue
    want.append(key(nodes, a))
print("ref P %d: %d arcs, wire %d" % (P, len(want), sum(arcs[i]["wire"] for i in cyc if key(nodes, arcs[i]) in want)))
for g in sys.argv[2:]:
    n2, a2, P2 = hops.load_graph(g)
    m = {key(n2, a): a["wire"] for a in a2}
    got = [m[k] for k in want if k in m]
    print("%s P %d: %d of %d arcs found, wire %d" % (g.split("/")[-3], P2, len(got), len(want), sum(got)))
