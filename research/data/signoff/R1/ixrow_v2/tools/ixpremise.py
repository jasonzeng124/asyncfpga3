#!/usr/bin/env python3
"""ixpremise.py TREE SDF VERDICT_TSV -- formal A116's two data-side premises, screened (not fixed) for every Ix row of
VERDICT_TSV on SDF (the corner SDF the row was measured on; its *_routed.json beside it).  Read-only.
 (ii) data derived from the request: kernel storage nodes reaching w's latch D that are not latches (C-elements etc.):
      the data leg (from up's latch) does not time them; listed.
 (i)  time borrowing at up: for every stage u' whose latch feeds up's latch D (lat_ctl), the latest arrival at up's D
      from u''s rise (u''s enable -> its latch -> up's D: rule I's data walk, without the D arc) minus the earliest
      opening of up from u''s rise (rule_i_cross's rise leg u' -> up, v2: one-edge walk if its chain waits, else the
      walk through every node, plus up's enable arc).  > 0: up's D may settle after up opened, so up's Q can be later
      than w's data leg says, by up to that much (an upper bound: a latest arrival against a lower bound).  Compared
      with w's margin."""
import os, sys, pathlib, re
tree, sdf, vt = sys.argv[1], sys.argv[2], sys.argv[3]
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
skip = {c for c in lat_ctl.values() if CA.RE_LINK_C.search(c)} | {s for s in stops if T.pin_split(s)[0] in lat_ctl}


def rise(a, b):
    via = []
    t = CA._reach_one_edge(timing, a, False, b, skip, via)
    if t is not None and waits:
        pins = CA._leg_pins(timing, via, False)
        if pins and CA._waiting_fail(T, pins, False, waits) is None:
            return t, "one-edge"
    return T.earliest_disturbance(timing, a, set(), lambda p: False, falls=False)[1].get(b), "every-node"


rows = []
for ln in open(vt):
    f = ln.rstrip("\n").split("\t")
    if len(f) >= 5 and f[1] == "Ix":
        m = re.search(r"from (\S+), close", f[4])
        rows.append((f[3].split()[-1], int(f[2]), m.group(1) if m else None))
for lab, margin, up in rows:
    r = CA._latch_starts(T, edges, back, stops, lab, "bridge_i.udut.")
    if r is None or up is None:
        print("%s: no starts / no up" % lab); continue
    insts, ks, ctl, d_pins = r
    nonlat = sorted(s for s in ks["kernel"] if not T.RE_BD_LATCH.search(T.pin_split(s)[0]))
    # (i) at up
    ru = CA._latch_starts(T, edges, back, stops, T.pin_split(up)[0], "bridge_i.udut.")
    worst = None
    if ru is not None:
        insts_u, ks_u, ctl_u, d_u = ru
        en_u = min(d + min((a for _, a in edges.get(p, ())), default=0) for p, d in T.latch_enables(edges, up))
        ups2 = {}
        for s in ks_u.get("kernel", ()):
            c = lat_ctl.get(T.pin_split(s)[0])
            if c is not None and c != up:
                ups2.setdefault(c, set()).add(s)
        for u2, feeders in sorted(ups2.items()):
            l2 = timing.late(u2)
            arr = [l2[f] + timing.late(f)[dp] for f in feeders if f in l2 for dp in d_u if dp in timing.late(f)]
            if not arr:
                continue
            t_r, how = rise(u2, up)
            if t_r is None:
                continue
            b = max(arr) - (t_r + en_u)
            if worst is None or b > worst[0]:
                worst = (b, u2, max(arr), t_r, how, en_u)
    print("%s (margin %d, up %s):" % (lab.replace("bridge_i.udut.", ""), margin, up.replace("bridge_i.udut.", "")))
    print("   (ii) non-latch kernel nodes reaching its D: %d%s" % (len(nonlat), (" e.g. " + ", ".join(
        n.replace("bridge_i.udut.", "") for n in nonlat[:3])) if nonlat else ""))
    if worst is None:
        print("   (i)  up's D: no upstream link stage feeds it (nothing to borrow from)")
    else:
        b, u2, a, t_r, how, en_u = worst
        print("   (i)  up's D from %s: latest %d ps vs up opens >= %d + %d (%s): borrow <= %d ps -> %s" % (
            u2.replace("bridge_i.udut.", ""), a, t_r, en_u, how, b,
            "none" if b <= 0 else ("< margin %d" % margin if b < margin else "NOT below margin %d" % margin)))
