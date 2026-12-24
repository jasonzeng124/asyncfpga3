#!/usr/bin/env python3
# inv_whatif.py GRAPHDIR NETRE INSTRE -- upper bound of hoisting loop invariants: delete every arc touching a node whose
# net name matches NETRE or whose instance matches INSTRE (the invariant's mux, fork, steer and links), recompute P.
import sys, re
sys.path.insert(0, '/tmp/bot/repo/research/tools/eventgraph')
import whatif, maxplus
g = whatif.G(sys.argv[1]); nre = re.compile(sys.argv[2]); ire = re.compile(sys.argv[3])
bad = set(n["id"] for n in g.nodes if nre.search(n["name"]) or ire.fullmatch(n["inst"]))
P0, cyc0 = g.period()
h = g.copy(); h.arcs = [a for a in h.arcs if a["u"] not in bad and a["v"] not in bad]
P1, cyc1 = h.period()
print("nodes deleted %d, arcs %d -> %d; check P %d; P %.0f -> %.0f (%+.1f %%)" % (len(bad), len(g.arcs), len(h.arcs), g.P, P0, P1, (P1 / P0 - 1) * 100))
insts = []
for ai in cyc1:
    i = g.nodes[h.arcs[ai]["v"]]["inst"]
    if not insts or insts[-1] != i: insts.append(i)
print("new cycle:", " > ".join(insts))
