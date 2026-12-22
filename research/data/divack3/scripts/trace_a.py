#!/usr/bin/env python3
"""trace_a.py SDF START PEER_SUBSTR CONFINE...: the latest path (tighten.walk, longest, confined) from START to the
latest pin matching PEER_SUBSTR, as tighten.main builds the graph (parse_sdf, false_arcs/prune_dead, storage_nodes)."""
import os, sys
R = os.environ["SHARED"] + "/helpers/divack3/wt"
sdf, start, peer, confine = sys.argv[1], sys.argv[2], sys.argv[3], tuple(sys.argv[4:])
sys.argv = [sys.argv[0], sdf]
sys.path.insert(0, R + "/cells/verify")
import tighten as T
import pathlib
edges, celltype, n_io, n_ic = T.parse_sdf(pathlib.Path(sdf))
dead, jpath = T.false_arcs(edges)
T.prune_dead(edges, dead)
stops = T.storage_nodes(edges)
L = T.walk(edges, start, stops, True, confine)
E = T.walk(edges, start, stops, False, confine)
back = {}
for s, lst in edges.items():
    for d, w in lst:
        back.setdefault(d, []).append((s, w))
cand = [p for p in L if peer in p]
p = max(cand, key=lambda q: L[q])
print("latest %s %d ps (early %s)" % (p, L[p], E.get(p)))
path = [p]
while p != start:
    q = next((s for s, w in back.get(p, ()) if s in L and L[s] + w == L[p]), None)
    if q is None:
        print("  (no predecessor for %s)" % p); break
    path.append(q); p = q
path.reverse()
prev_inst = None
for q in path:
    inst = T.pin_split(q)[0]
    print("%7d  %s" % (L[q], q))
