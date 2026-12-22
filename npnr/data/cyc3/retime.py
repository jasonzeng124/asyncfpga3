#!/usr/bin/env python3
"""retime.py ROUND_DIR CORNER LAUNCH INST...: the latest data arrival (longest walk from LAUNCH, level 1) at any input
pin of each INST on this route -- the same capture on another placement, whatever LUT pin the router gave it."""
import os, sys, re, pathlib
RD, c, L = sys.argv[1:4]; insts = sys.argv[4:]
D = os.path.expanduser("~/dev2/proj/afpga-npnr"); R = os.path.join(D, "wt/v29")
sdf = os.path.join(RD, "ca/rule_%s/soak.sdf" % c)
sys.argv = [sys.argv[0], sdf]; sys.path.insert(0, os.path.join(R, "cells/verify")); sys.path.insert(0, os.path.join(R, "research/tools"))
os.environ.pop("CA_FAST", None)
import skew, tighten as T, corner_audit as CA
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
binc, _, feed = CA._incoming(edges, stops)
lv, pr = CA.walk_floor(skew, edges, stops, binc, feed, L, True, {o for o in stops if skew.RE_CTREE_C.search(o)})
for i in insts:
    got = sorted(((t, p) for p, t in lv[1].items() if T.pin_split(p)[0] == i and not T.is_output(p)), reverse=True)
    print("%-70s %s" % (i.replace("bridge_i.udut.", ""), " ".join("%s:%d" % (p.rsplit("/", 1)[1], t) for t, p in got[:3]) or "-"))
