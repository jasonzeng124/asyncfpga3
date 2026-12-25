#!/usr/bin/env python3
"""sh_trace.py TREE SDF(corner max, json beside it) SELNODE ACKPIN -- the state-node chain of tighten.earliest_disturbance
from SELNODE falling to ACKPIN (rule_sh_rows' 'later' walk), with arrival times."""
import heapq, pathlib, sys
tree, sdf, start, ack = sys.argv[1:5]; skipre = sys.argv[5] if len(sys.argv) > 5 else None; import re
sys.path.insert(0, str(pathlib.Path(tree) / "cells/verify")); sys.argv = [sys.argv[0], sdf]
import tighten as T
edges, back, stops = T.routed_graph(pathlib.Path(sdf)); timing = T.Timing(edges, stops)
best, pred, heap, hit = {start: 0}, {start: None}, [(0, start)], None
while heap:
    t, s = heapq.heappop(heap)
    if t > best.get(s, t): continue
    table = timing.early_fall(s) if s == start else timing.early_any(s)
    for pin, d in table.items():
        at = t + d
        if pin == ack and (hit is None or at < hit[0]): hit = (at, s)
        if pin in timing.stops and pin != s and not (skipre and re.search(skipre, pin)) and at < best.get(pin, 1 << 60):
            best[pin] = at; pred[pin] = (s, t); heapq.heappush(heap, (at, pin))
print("ack", ack, "earliest", hit)
n = hit[1] if hit else None; chain = []
while n is not None:
    chain.append((n, best[n])); n = pred[n][0] if pred[n] else None
for n, t in reversed(chain): print("  %6d  %s" % (t, n))
