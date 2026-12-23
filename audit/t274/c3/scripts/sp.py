#!/usr/bin/env python3
"""sp.py CORNER_SDF SRC_PREFIX DST_PREFIX -- auditor helper c3: SHORTEST path (Dijkstra) over HEAD's tighten.parse_sdf
graph from every pin starting with SRC_PREFIX that has out-edges (sources at t=0) to the earliest pin starting with
DST_PREFIX: prints every DST pin's earliest arrival, then the path to argv[4] (default the earliest). Used for rule H (earliest disturbance = a must-be-later leg)."""
import sys, pathlib, heapq
sys.path.insert(0, '/tmp/bot/t274/c3/rs/cells/verify')
import tighten as T
sdf, sp, dp = sys.argv[1:4]
edges = T.parse_sdf(pathlib.Path(sdf))[0]
dist, prev, pq = {}, {}, []
for p in list(edges):
    if p.startswith(sp) and '/O' in p:
        dist[p] = 0; heapq.heappush(pq, (0, p))
best = None
while pq:
    d, p = heapq.heappop(pq)
    if d > dist.get(p, 1e18): continue
    for q, w in edges.get(p, ()):
        nd = d + w
        if nd < dist.get(q, 1e18): dist[q] = nd; prev[q] = p; heapq.heappush(pq, (nd, q))
tg = sorted((d, p) for p, d in dist.items() if p.startswith(dp) and not p.startswith(sp))
for d, p in tg: print(f"dist {d:>7} {p}")
want = sys.argv[4] if len(sys.argv) > 4 else (tg[0][1] if tg else None)
if want is None or want not in dist: print("no path"); sys.exit()
best = want
path = [best]
while path[-1] in prev: path.append(prev[path[-1]])
path.reverse(); print(f"earliest {path[0]} -> {best} = {dist[best]} ps")
last = 0
for p in path:
    print(f"  {dist[p]:>7} +{dist[p]-last:>5}  {p}"); last = dist[p]
