#!/usr/bin/env python3
"""cycle_split.py GRAPHDIR [GRAPHDIR ...] -- where a route's critical cycle spends its period.  The cycle is found in
research/tools/eventgraph/eventgraph.py's output by walking back from node 0 along each node's zero-slack in-arc (the
arc that sets its time) until a node repeats.  Its arcs are split into hops INTO a matched-delay element (sink cell
X.chain.g[i].u: the request lines, which the flow sizes to cover their data) and the rest (controllers, latches, joins,
memory ports), each as cell + wire ps.  A fixed-size gain that sits in the chain hops is one the flow's sizing would take
back (it adds elements until each line covers its data again); a gain in the rest is kept."""
import csv
import os
import re
import sys

CHAIN = re.compile(r"\.chain\.g\[\d+\]\.u$")
for d in sys.argv[1:]:
    nodes = list(csv.DictReader(open(os.path.join(d, "nodes.tsv")), delimiter="\t"))
    arcs = list(csv.DictReader(open(os.path.join(d, "arcs.tsv")), delimiter="\t"))
    P = int(re.search(r"period P = (\d+)", open(os.path.join(d, "check.txt")).read()).group(1))
    zin = {}
    for a in arcs:
        if int(a["slack_ps"]) == 0:
            zin.setdefault(int(a["v"]), a)
    seen, v, order = {}, 0, []
    while v not in seen:
        seen[v] = len(order); a = zin[v]; order.append(a); v = int(a["u"])
    cyc = order[seen[v]:]
    s = {"chain": [0, 0, 0], "other": [0, 0, 0]}
    for a in cyc:
        k = "chain" if CHAIN.search(nodes[int(a["v"])]["cell"] or "") else "other"
        s[k][0] += 1; s[k][1] += int(a["arc_ps"]); s[k][2] += int(a["wire_ps"])
    W = sum(int(a["w_ps"]) for a in cyc); tok = sum(int(a["offset"]) for a in cyc)
    print("%-44s P %d cycle %d arcs, %d tokens, w %d | chain hops %d: cell %d wire %d | other %d: cell %d wire %d" % (
        d[-44:], P, len(cyc), tok, W, *s["chain"], *s["other"]))
