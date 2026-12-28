#!/usr/bin/env python3
"""test_ixclose.py TREE SDF [PREFIX] -- npnr review2 #2: corner_audit.rule_i_cross must read the latch close (a must-be-LATER
term) through tighten.arc_later, as rule S / tighten's rule I do.  With arc_later at w/2 (a stand-in for the sign-off's
MIN twin, as cells/verify/test_fastfall_audit.py does), every controller's crossing bound must give a SMALLER close than
with the identity, and the same data arrival.  HEAD reads the close from the MAX arcs directly: the close is unchanged
(FAIL).  Runs on a real route's SDF (the routed graph, waits=None: the rise / fall legs fall back to the every-node walk,
which arc_later does not touch).  PASS iff at least one controller is compared and every compared close drops."""
import pathlib, sys
tree, sdf = sys.argv[1], sys.argv[2]
prefix = sys.argv[3] if len(sys.argv) > 3 else "bridge_i.udut."
sys.path.insert(0, tree + "/cells/verify")
sys.path.insert(0, tree + "/research/tools")
sys.argv = [sys.argv[0], sdf]
import skew  # noqa: F401  (imports tighten with this argv, as corner_audit.worker does)
import tighten as T
import corner_audit as CA
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
lat_ctl = {}
for c in stops:
    for p, _ in T.latch_enables(edges, c):
        lat_ctl.setdefault(T.pin_split(p)[0], c)
timing = T.Timing(edges, stops)
ident = T.arc_later
half = lambda s, d, w: w // 2
n = bad = 0
for ctl in sorted(s for s in stops if T.latch_enables(edges, s)):
    label = T.pin_split(ctl)[0]
    if not label.startswith(prefix):
        continue
    r = CA._latch_starts(T, edges, back, stops, label, prefix)
    if r is None or not r[1].get("kernel"):
        continue
    insts, ks, c_, d_pins = r
    T.arc_later = ident
    a = CA.rule_i_cross(T, timing, edges, stops, c_, d_pins, ks["kernel"], lat_ctl, waits=None)
    T.arc_later = half
    b = CA.rule_i_cross(T, timing, edges, stops, c_, d_pins, ks["kernel"], lat_ctl, waits=None)
    T.arc_later = ident
    if a is None or b is None:
        continue
    n += 1
    ok = b[2] < a[2] and b[3] == a[3]
    bad += not ok
    print("%s %s: close %d -> %d (arc_later w/2), data %d -> %d" % ("ok  " if ok else "FAIL", label, a[2], b[2], a[3], b[3]))
print("%s: %d controller(s) compared, %d with the close unchanged or the data moved"
      % ("PASS" if n and not bad else "FAIL", n, bad))
sys.exit(0 if n and not bad else 1)
