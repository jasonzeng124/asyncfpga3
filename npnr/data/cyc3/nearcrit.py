#!/usr/bin/env python3
"""nearcrit.py ROUND_DIR CORNER LAUNCH WORST_PIN [FRAC]: how many other latch-data pins the launch's data reaches at
level 1 within FRAC of the worst pin's arrival, and how many of their path nets the worst path shares (is weighting
the single worst path enough, or does the next bit's path take over?)"""
import os, sys, re, pathlib, collections
RD, c, L, W = sys.argv[1:5]; FR = float(sys.argv[5]) if len(sys.argv) > 5 else 0.9
D = os.path.expanduser("~/dev2/proj/afpga-npnr"); R = os.path.join(D, "wt/v29")
sdf = os.path.join(RD, "ca/rule_%s/soak.sdf" % c)
sys.argv = [sys.argv[0], sdf]; sys.path.insert(0, os.path.join(R, "cells/verify")); sys.path.insert(0, os.path.join(R, "research/tools"))
os.environ.pop("CA_FAST", None)
import skew, tighten as T, corner_audit as CA
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
binc, _, feed = CA._incoming(edges, stops)
andn = {o for o in stops if skew.RE_CTREE_C.search(o)}
lv, pr = CA.walk_floor(skew, edges, stops, binc, feed, L, True, andn)
icnet = {}
for ln in open(os.path.join(RD, "arcs.tsv")):
    x = ln.split("\t")
    if x[0] == "IC": icnet[(x[1], x[2])] = x[11]
def nets(pin):
    p = [n for _, n in (skew.path_to(pr, 1, pin) or [])]
    return [icnet[(u, v)] for u, v in zip(p, p[1:]) if (u, v) in icnet]
tw = lv[1][W]; wn = set(nets(W))
cands = sorted(((t, p) for p, t in lv[1].items() if re.search(r"\.lat\.", p) and not T.is_output(p)
                and any(o in stops for o, _ in edges.get(p, ()))), reverse=True)
print("worst %s %d ps, %d nets on its path; latch-data pins reached at level 1: %d" % (W, tw, len(wn), len(cands)))
for f in (0.98, 0.95, 0.9, 0.8):
    sel = [(t, p) for t, p in cands if t >= f * tw]
    alln = set().union(*(set(nets(p)) for _, p in sel)) if sel else set()
    print("  within %.0f %%: %3d pins, nets on their paths %3d (%d not on the worst path)" % (100 * (1 - f), len(sel), len(alln), len(alln - wn)))
for t, p in cands[:8]:
    n = set(nets(p)); print("   %6d  %-70s shares %d/%d" % (t, p.replace("bridge_i.udut.", "")[:70], len(n & wn), len(n)))
# NC_OUT=file [NC_FRAC=0.95 NC_W=8]: write the nets on every latch-data path within NC_FRAC of the worst as weights
if os.environ.get("NC_OUT"):
    f = float(os.environ.get("NC_FRAC", "0.95")); w = os.environ.get("NC_W", "8")
    sel = [p for t, p in cands if t >= f * tw]
    ns = []
    for p in sel:
        for n in nets(p):
            if n not in ns and not re.search(r"\.chain\.s\[", n):
                ns.append(n)
    open(os.environ["NC_OUT"], "w").write("".join("%s %s\n" % (n, w) for n in ns))
    print("wrote %d nets (%d pins within %.0f %%) to %s" % (len(ns), len(sel), 100 * (1 - f), os.environ["NC_OUT"]))
