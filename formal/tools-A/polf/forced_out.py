#!/usr/bin/env python3
"""formal A124 (untrusted): every forced element (fastfall/fastrise side-arc target) -> (output pin, distinct live arc values, spread). argv: TREE ROUTE_DIR"""
import sys, pathlib, collections, re, os
tree, rd = map(pathlib.Path, sys.argv[1:3])
sys.path.insert(0, str(tree / "cells/verify"))
sdf = rd / "xray.sdf"; sys.argv = [sys.argv[0], str(sdf)]
import tighten as T
edges, _, _, _ = T.parse_sdf(sdf); dead, _ = T.false_arcs(edges); T.prune_dead(edges, dead)
back = T.back_map(edges)
ff, fr = T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges)
c = collections.Counter()
for side in (ff, fr):
    for _, d in side:
        inst = T.pin_split(d)[0]
        outs = {o for ip in edges if T.pin_split(ip)[0] == inst and not T.is_output(ip) for o, _ in edges[ip] if T.is_output(o) and T.pin_split(o)[0] == inst}
        for o in outs:
            ws = sorted({w for ip in back.get(o, ()) if T.pin_split(ip)[0] == inst for x, w in edges.get(ip, ()) if x == o})
            c[(T.pin_split(o)[1], len(ws), (ws[-1] - ws[0]) if ws else None)] += 1
print("forced elements: (output pin, #distinct live arc values, spread):", dict(c))
