#!/usr/bin/env python3
"""ix_onedge_test.py [TREE] -- row Ix (corner_audit.rule_i_cross) on a synthetic two-link crossing, the shape of the
fofall Ix rows (research/ONCALL/formal.md Q-IX1, helper ixrow 2026-12-23): an upstream link `u` whose request reaches
the receiving link `w` through a join C-element and a fused cell's bd_delay_gated line (gate taps from the join), the
data from u's latch through a long combinational chain to w's latch.  LUT 100 ps, wire 200 ps.

  RIGHT  the gated line has 10 stages: the request's rise takes 3600 ps up -> w, the data 3600 ps (+ guard 720), the
         close 5350 ps: margin +1030.  The shipped walk (early_any after the join) lets the RISE through the last
         stage's gate tap (a fall-only arc): rise 900, close 2650, margin -1670 -- the looseness.
  NEG    the same with a 2-stage line (the matched delay 600 ps against a 3000 ps datapath, a real bundling fault):
         margin must stay negative (close 2950, margin -1370).
  ACK    the acknowledge leg is unchanged (600 ps here, either walk).
  OLD    rule_i_cross(one_edge=False), kept for gap_triage's load-station decision, reproduces the shipped walk.
  BYPASS the RIGHT design plus a neighbouring handshake: u's acknowledge into its upstream link p's (inverting) c_next,
         p's latch, that latch's output into w's controller (850 ps).  The walk must not cross another link stage's
         controller or a latch: close 5350, margin +1030 (one-edge tables alone: rise 850).
  VIA-LINK u's request reaches the join only through another link stage m: no forward walk exists, so the legs fall
         back to the one-edge tables through every node (close 5950), never to a skipped stage.
Exit 0 iff every check passes.  On a tree without the patch: RIGHT, OLD, BYPASS, VIA-LINK fail; NEG and ACK pass
(checked 2026-12-23: HEAD rc 1; the patch without the fallback fails VIA-LINK, without the skip set fails BYPASS)."""
import os
import sys
from collections import defaultdict

TREE = sys.argv[1] if len(sys.argv) > 1 else os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                           "../../../.."))
sys.path.insert(0, os.path.join(TREE, "cells/verify"))
sys.path.insert(0, os.path.join(TREE, "research/tools"))
sys.argv = [sys.argv[0]]
import tighten as T          # noqa: E402
import corner_audit as CA    # noqa: E402

LUT, WIRE = 100, 200


def design(n_line, k_data=10, bypass=False, via_link=False):
    arcs = []

    def lut(inst, pins, out="O6"):
        for p in pins:
            arcs.append(("%s/%s" % (inst, p), "%s/%s" % (inst, out), LUT))

    def wire(src, dst, d=WIRE):
        arcs.append((src, dst, d))
    # three C-elements (u, w: link controllers; x.ujoin: the cell's join; x.ackc: the fork's acknowledge C) and a second
    # join input v; each with its own feedback (storage)
    for c in ("u.ctl.u.u", "w.ctl.u.u", "v.ctl.u.u", "x.ujoin.u", "x.ackc.u"):
        lut(c, ("I0", "I1", "I2"))
        wire(c + "/O6", c + "/I2", 50)
    wire("src.u/O6", "u.ctl.u.u/I0"); lut("src.u", ("I0",))
    wire("src.u/O6", "v.ctl.u.u/I0")
    # u's latch (en from u), w's latch (en from w): mux-latch LUT halves with their own feedback
    for l, c in (("u.lat.pair[0].u$LUT5", "u.ctl.u.u"), ("w.lat.pair[0].u$LUT5", "w.ctl.u.u")):
        wire(c + "/O6", l + "/I1", 150)
        lut(l, ("I0", "I1", "I2"), "O5")
        wire(l + "/O5", l + "/I2", 50)
    wire("src.u/O6", "u.lat.pair[0].u$LUT5/I0")
    if bypass:
        # a neighbouring handshake: u's acknowledge to its upstream link p (p's inverting c_next input), p's latch, and
        # that latch's output into w's controller (a select): u -> p -> p's latch -> w is 850 ps, but p FALLS when u's
        # ack rises, and a latch output is data -- neither is u's request
        lut("p.ctl.u.u", ("I0", "I1", "I2")); wire("p.ctl.u.u/O6", "p.ctl.u.u/I2", 50)
        wire("src.u/O6", "p.ctl.u.u/I0")
        wire("u.ctl.u.u/O6", "p.ctl.u.u/I1")
        wire("p.ctl.u.u/O6", "p.lat.pair[0].u$LUT5/I1", 150)
        lut("p.lat.pair[0].u$LUT5", ("I0", "I1", "I2"), "O5")
        wire("p.lat.pair[0].u$LUT5/O5", "p.lat.pair[0].u$LUT5/I2", 50)
        wire("src.u/O6", "p.lat.pair[0].u$LUT5/I0")
        wire("p.lat.pair[0].u$LUT5/O5", "w.ctl.u.u/I3"); lut("w.ctl.u.u", ("I3",))
    # request: u -> join (with v) -> gated line (g[0] from the join, g[i] = g[i-1] AND gate) -> w
    if via_link:
        # u's request reaches the join only through another link stage m (a structure bdc does not emit between two
        # stages with combinational data): the forward walk finds no path, the leg falls back to every node
        lut("m.ctl.u.u", ("I0", "I1", "I2")); wire("m.ctl.u.u/O6", "m.ctl.u.u/I2", 50)
        wire("m.ctl.u.u/O6", "m.lat.pair[0].u$LUT5/I1", 150)
        lut("m.lat.pair[0].u$LUT5", ("I0", "I1", "I2"), "O5")
        wire("m.lat.pair[0].u$LUT5/O5", "m.lat.pair[0].u$LUT5/I2", 50)
        wire("u.ctl.u.u/O6", "m.ctl.u.u/I0"); wire("m.ctl.u.u/O6", "x.ujoin.u/I0")
    else:
        wire("u.ctl.u.u/O6", "x.ujoin.u/I0")
    wire("v.ctl.u.u/O6", "x.ujoin.u/I1")
    wire("x.ujoin.u/O6", "x.udly.chain.g[0].u/I0"); lut("x.udly.chain.g[0].u", ("I0",))
    for i in range(1, n_line):
        g = "x.udly.chain.g[%d].u" % i
        wire("x.udly.chain.g[%d].u/O6" % (i - 1), g + "/I0")
        wire("x.ujoin.u/O6", g + "/I1")                     # the gate tap: carries the fall only
        lut(g, ("I0", "I1"))
    wire("x.udly.chain.g[%d].u/O6" % (n_line - 1), "w.ctl.u.u/I0")
    wire("dn.u/O6", "w.ctl.u.u/I1"); lut("dn.u", ("I0",))
    # acknowledge: w -> the fork's ack C -> u's c_next
    wire("w.ctl.u.u/O6", "x.ackc.u/I0"); wire("x.ackc.u/O6", "u.ctl.u.u/I1")
    wire("x.ackc.u/O6", "v.ctl.u.u/I1")
    # data: u's latch -> k LUTs -> w's latch D
    prev = "u.lat.pair[0].u$LUT5/O5"
    for j in range(k_data):
        d = "dp%d.u" % j
        wire(prev, d + "/I0"); lut(d, ("I0",)); prev = d + "/O6"
    wire(prev, "w.lat.pair[0].u$LUT5/I0")
    edges, back = defaultdict(list), defaultdict(set)
    for s, d, w in arcs:
        edges[s].append((d, w)); back[d].add(s)
    stops = T.storage_nodes(edges)
    return edges, back, stops


def ix(n_line, **kw):
    edges, back, stops = design(n_line, **kw)
    timing = T.Timing(edges, stops)
    ctl = "w.ctl.u.u/O6"
    en = {p for p, _ in T.latch_enables(edges, ctl)}
    d_pins = T.latch_data_pins(back, {T.pin_split(p)[0] for p in en}, en)
    ks = {s for dp in d_pins for s in T.starts_reaching(back, dp, stops) if s in stops}
    lat_ctl = {}
    for c in stops:                                    # as gap_triage builds it
        for p, _ in T.latch_enables(edges, c):
            lat_ctl.setdefault(T.pin_split(p)[0], c)
    r = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl)
    try:
        r_old = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl, one_edge=False)
    except TypeError:
        r_old = "no one_edge argument"
    _, b2 = T.earliest_disturbance(timing, ctl, set(), lambda p: False, falls=False)
    return r, b2.get("u.ctl.u.u/O6"), r_old


def main():
    ok = True
    T.SLACK = 0
    r, ack, r_old = ix(10)
    print("RIGHT (10-stage line): margin %s guard %s close %s data %s from %s" % r)
    if r is None or r[0] < 0 or r[2] != 5350 or r[3] != 3600:
        print("  FAIL: expected close 5350, data 3600, margin +1030 (a rising request cannot take the gate taps)")
        ok = False
    r2, ack2, _ = ix(2)
    print("NEG (2-stage line): margin %s guard %s close %s data %s from %s" % r2)
    if r2 is None or r2[0] >= 0:
        print("  FAIL: a 600 ps matched delay against a 3000 ps datapath must read negative")
        ok = False
    print("OLD walk (one_edge=False, kept for the load-station decision): %s" % (r_old,))
    if not (isinstance(r_old, tuple) and r_old[2] == 2650 and r_old[0] == -1670):
        print("  FAIL: one_edge=False must reproduce the shipped walk (close 2650, margin -1670)")
        ok = False
    print("ACK leg: %s ps (expected 600)" % ack)
    if ack != 600:
        print("  FAIL"); ok = False
    r3, _, r3_old = ix(10, bypass=True)
    print("BYPASS (10-stage line, u -> p's c_next -> p's latch -> w in 850 ps): (margin, guard, close, data, up) = %s; "
          "shipped walk %s" % (r3, r3_old))
    if r3 is None or r3[2] != 5350 or r3[0] != 1030:
        print("  FAIL: expected close 5350, margin +1030 (the walk must not cross another link controller or a latch)")
        ok = False
    r4, _, r4_old = ix(10, via_link=True)
    print("VIA-LINK (u -> m -> join; no forward walk): (margin, guard, close, data, up) = %s; shipped walk %s"
          % (r4, r4_old))
    if r4 is None or r4[2] != 5950:
        print("  FAIL: expected the fallback through every node (close 5950), not a skipped stage")
        ok = False
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
