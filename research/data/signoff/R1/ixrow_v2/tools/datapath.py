#!/usr/bin/env python3
"""datapath.py TREE SDF UP F -- the longest walk timing.late(UP) takes to F (rule I's data leg 'up -> its latch'), node
by node: every storage node / named cell it passes (no storage crossed: tighten's late() stops at storage).  Read-only."""
import os, sys, pathlib, collections
tree, sdf, up, f = sys.argv[1:5]
sys.path.insert(0, os.path.join(tree, "cells/verify")); sys.path.insert(0, os.path.join(tree, "research/tools"))
sys.argv = [sys.argv[0], sdf]
import tighten as T
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
timing = T.Timing(edges, stops)
L = timing.late(up)
print("late(up)[f] =", L.get(f))
# walk back from f: a predecessor p with L[p] + arc == L[node]
node, path = f, [f]
while node != up:
    nxt = None
    for p in back.get(node, ()):
        for d, a in edges.get(p, ()):
            if d == node and p in L and abs(L[p] + a - L[node]) < 1e-6:
                nxt = p; break
        if nxt: break
    if nxt is None:
        print("cannot walk back from", node); break
    node = nxt; path.append(node)
path.reverse()
cells = []
for p in path:
    c = T.pin_split(p)[0]
    if not cells or cells[-1] != c: cells.append(c)
print("arcs", len(path) - 1, "cells", len(cells))
seen = collections.OrderedDict()
for c in cells:
    k = c.replace("bridge_i.udut.", "")
    k = k.split(".chain.g[")[0] + (".chain" if ".chain.g[" in k else "")
    seen[k] = seen.get(k, 0) + 1
for k, n in seen.items():
    print("  %-70s x%d %s" % (k, n, "STOP" if any(T.pin_split(s)[0] == "bridge_i.udut." + k for s in stops) else ""))
