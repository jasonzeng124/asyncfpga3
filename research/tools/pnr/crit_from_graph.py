#!/usr/bin/env python3
"""crit_from_graph.py GRAPHDIR OUT.tsv [--scale 0.15] -- a per-connection criticality for nextpnr from a route's timed
event graph (research/tools/eventgraph/eventgraph.py: nodes.tsv / arcs.tsv), for the owner's lead "nextpnr aimed at our
circuits" (PROGRAM.md 2026-11-29 20:30 UTC).

Why not nextpnr's own: its criticality comes from clocked STA with every combinational loop cut (--ignore-loops), so on
a ring of handshakes it says nothing about the cycle that sets the period.

What: arcs.tsv carries, per arc u -> v (an event of net u enabling an event of net v through the cell driving v), its
steady-state slack r(e) = T(v) - T(u) + lambda * o(e) - w(e) >= 0 -- the reduced cost against the period. Arcs of the
critical cycle have r = 0, but so does every arc that merely decides its node's time. The criticality wanted is the
slack of the worst CYCLE through the arc: an arc can be delayed by that much before the period grows. Upper-bounded
here by the cycles through the critical cycle C (the zero-slack strongly connected set the period comes from):
    cyc(e) = r(e) + d(v -> C) + d(C -> u)
with d the shortest path in reduced costs (two Dijkstras). crit(e) = max(0, 1 - cyc(e) / (SCALE x P)).
Rows: net (u's net name), sink cell (the cell driving v), criticality -- one per (net, sink cell), the largest over the
arcs that share them (nextpnr keys criticality per net user; a LUT's input pin can be permuted by routing, so the pin
is not used). Only wires between cells matter to placement; arcs inside one cell are dropped."""
import csv
import heapq
import os
import sys
from collections import defaultdict


def load(d):
    nodes = {int(r["id"]): r for r in csv.DictReader(open(os.path.join(d, "nodes.tsv")), delimiter="\t")}
    arcs = []
    for r in csv.DictReader(open(os.path.join(d, "arcs.tsv")), delimiter="\t"):
        arcs.append(dict(u=int(r["u"]), v=int(r["v"]), w=int(r["w_ps"]), o=int(r["offset"]),
                         r=max(0, int(float(r["slack_ps"]))), wire=int(r.get("wire_ps") or 0)))
    P = None
    for l in open(os.path.join(d, "check.txt")):
        if "period P =" in l:
            P = float(l.split("period P =")[1].split()[0])
    return nodes, arcs, P


def critical_set(nodes, arcs):
    """the largest strongly connected component of zero-slack arcs (the critical cycle and its ties)"""
    out = defaultdict(list)
    for e in arcs:
        if e["r"] == 0:
            out[e["u"]].append(e["v"])
    index, low, st, on, comps, k = {}, {}, [], set(), [], [0]
    sys.setrecursionlimit(100000)

    def sc(x):
        index[x] = low[x] = k[0]; k[0] += 1; st.append(x); on.add(x)
        for y in out[x]:
            if y not in index:
                sc(y); low[x] = min(low[x], low[y])
            elif y in on:
                low[x] = min(low[x], index[y])
        if low[x] == index[x]:
            c = []
            while True:
                y = st.pop(); on.discard(y); c.append(y)
                if y == x:
                    break
            comps.append(c)
    for x in list(out):
        if x not in index:
            sc(x)
    big = max((c for c in comps if len(c) > 1), key=len, default=[])
    return set(big)


def dijkstra(src, adj):
    dist = {s: 0 for s in src}
    h = [(0, s) for s in src]
    heapq.heapify(h)
    while h:
        d, x = heapq.heappop(h)
        if d > dist.get(x, 1 << 60):
            continue
        for y, c in adj[x]:
            nd = d + c
            if nd < dist.get(y, 1 << 60):
                dist[y] = nd
                heapq.heappush(h, (nd, y))
    return dist


def main():
    d, outp = sys.argv[1], sys.argv[2]
    scale = float(sys.argv[sys.argv.index("--scale") + 1]) if "--scale" in sys.argv else 0.15
    nodes, arcs, P = load(d)
    if not P:
        print("crit_from_graph: no period in %s/check.txt" % d)
        return 2
    C = critical_set(nodes, arcs)
    if not C:
        print("crit_from_graph: no zero-slack cycle")
        return 2
    fwd, rev = defaultdict(list), defaultdict(list)
    for e in arcs:
        fwd[e["u"]].append((e["v"], e["r"]))
        rev[e["v"]].append((e["u"], e["r"]))
    from_c = dijkstra(C, fwd)        # d(C -> x)
    to_c = dijkstra(C, rev)          # d(x -> C)
    S = scale * P
    best = {}
    n_arcs = 0
    for e in arcs:
        nu, nv = nodes[e["u"]], nodes[e["v"]]
        cu, cv = nu.get("cell", ""), nv.get("cell", "")
        if not cv or cu == cv:
            continue                 # no sink cell, or a wire inside one cell
        if e["u"] not in from_c or e["v"] not in to_c:
            continue                 # on no cycle through C
        cyc = e["r"] + to_c[e["v"]] + from_c[e["u"]]
        c = max(0.0, 1.0 - cyc / S)
        if c <= 0:
            continue
        n_arcs += 1
        key = (nu["name"], cv)
        best[key] = max(best.get(key, 0.0), c)
    with open(outp, "w") as f:
        for (net, cell), c in sorted(best.items(), key=lambda kv: -kv[1]):
            f.write("%s\t%s\t%.4f\n" % (net, cell, c))
    n1 = sum(1 for c in best.values() if c >= 0.999)
    print("crit_from_graph: P %.0f ps, critical set %d nodes; %d arcs within %.0f ps of a critical cycle -> %d (net, "
          "cell) rows, %d at criticality 1" % (P, len(C), n_arcs, S, len(best), n1))
    return 0


if __name__ == "__main__":
    sys.exit(main())
