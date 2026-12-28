#!/usr/bin/env python3
"""ixpreview.py TREE SDF LABEL... -- rule_i_cross (v2) on a nominal SDF for the given controller labels: margin, legs'
notes, and the kernel storage nodes reaching the label's latch D (data-side premise (ii): C-element nodes there)."""
import os, sys, pathlib
tree, sdf, labels = sys.argv[1], sys.argv[2], sys.argv[3:]
sys.path.insert(0, os.path.join(tree, "cells/verify")); sys.path.insert(0, os.path.join(tree, "research/tools"))
sys.argv = [sys.argv[0], sdf]
import tighten as T
import corner_audit as CA
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
timing = T.Timing(edges, stops)
lat_ctl = {}
for c in stops:
    for p, _ in T.latch_enables(edges, c):
        lat_ctl.setdefault(T.pin_split(p)[0], c)
udone = {T.pin_split(c)[0].rsplit(".udone", 1)[0]: c for c in stops if ".udone" in T.pin_split(c)[0]}
for c in stops:
    i_ = T.pin_split(c)[0]
    if ".ucap." in i_ and i_ not in lat_ctl and i_.split(".ucap.", 1)[0] in udone:
        lat_ctl[i_] = udone[i_.split(".ucap.", 1)[0]]
waits = CA._waiting_pins(T, pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json"))
print("udone nodes: %d; waits %s" % (len(udone), "ok" if waits else "NONE"))
for lab in labels:
    r = CA._latch_starts(T, edges, back, stops, lab, "bridge_i.udut.")
    if r is None:
        print(lab, "no starts"); continue
    insts, ks, ctl, d_pins = r
    ix = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks["kernel"], lat_ctl, waits=waits)
    print("%s: %s" % (lab, ix))
    nonlat = sorted(s for s in ks["kernel"] if T.pin_split(s)[0] not in lat_ctl)
    print("  kernel nodes reaching D: %d, of which not a latch: %d %s" % (len(ks["kernel"]), len(nonlat), nonlat[:6]))
    # negative control on the real route: the acknowledge leg (ctl -> up) as if it were a forward rise -- it enters
    # up's controller through c_next (inverted) and must be rejected; and the patched rise leg's chain, printed
    if ix:
        up = ix[4]
        for name, (a, b, falls) in (("ack-as-rise", (ctl, up, False)), ("rise", (up, ctl, False)), ("fall", (up, ctl, True))):
            via = []
            t = CA._reach_one_edge(timing, a, falls, b, frozenset() if name == "ack-as-rise" else
                                   {c for c in lat_ctl.values() if CA.RE_LINK_C.search(c)} |
                                   {s for s in stops if T.pin_split(s)[0] in lat_ctl}, via)
            pins = CA._leg_pins(timing, via, falls) if t is not None else None
            print("  %s: t=%s nodes=%d pins=%s -> %s" % (name, t, len(via), len(pins) if pins else pins,
                                                       CA._waiting_fail(T, pins, falls, waits) if pins else "-"))
            if pins and name != "ack-as-rise":
                print("    chain: " + " > ".join(p.replace("bridge_i.udut.", "") for p in pins[:6]) + " ... " +
                      " > ".join(p.replace("bridge_i.udut.", "") for p in pins[-4:]))
