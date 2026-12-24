#!/usr/bin/env python3
"""ix_onedge_test.py [TREE] -- row Ix (corner_audit.rule_i_cross) on a synthetic two-link crossing, the shape of the
fofall Ix rows (formal Q-IX1 / A116, helper ixrow 2026-12-23): an upstream link `u` whose request reaches the receiving
link `w` through a join C-element and a fused cell's bd_delay_gated line (gate taps from the join), the data from u's
latch through a long combinational chain to w's latch.  LUT 100 ps, wire 200 ps, enable wire 150, loop wires 50.
Every LUT also has a routed-netlist cell (written to a temporary *_routed.json): the frozen cells' INITs (bd_c2
00E8_00E8_00E8_00E8, the bd_c2n_split controller half 00B2_00B2, a station's udone 00C8_00C8, LUT1 2, the gated line's
AND 8, bd_steer's halves 8888_8888 / 2222_2222 and its uack E), rst on the net every controller's I3 reads, ties on
the packer's GND driver, and a non-identity X_ORIG_PORT permutation (logical I<k> on physical PERM[k]), so the waiting
check (corner_audit._waiting_pins, formal A116) reads them exactly as it reads a route.
Every expected value is hand arithmetic over those weights (the docstring of each case); none was copied from a run.
Data leg 3600 = up's enable 150 + latch 100 + 10 x (200 + 100) + 200 into w's D + D arc 100 + loop 50; guard
req_guard = 720; ack leg 600 = w -> the fork's ack C (300) -> u's c_next (300); w's own close 250 = 150 + 100.

  RIGHT  the gated line has 10 stages: rise u -> join 300 -> g[0] 600 -> g[9] 3300 -> w 3600; fall u -> join 300 ->
         g[9]'s gate tap 600 -> w 900; close 3600 + 600 + 900 + 250 = 5350, margin +1030.  The shipped walk (early_any
         after the join) lets the RISE through g[9]'s gate tap (a fall-only arc): rise 900, close 2650, margin -1670.
  NEG    the same with a 2-stage line (the matched delay 600 ps against a 3000 ps datapath, a real bundling fault):
         rise u -> join 300 -> g[0] 600 -> g[1] 900 -> w 1200, fall 900, close 2950, margin -1370: must stay negative.
  ACK    the acknowledge leg is unchanged (600 ps here, either walk).
  OLD    rule_i_cross(one_edge=False), kept for gap_triage's load-station decision, reproduces the shipped walk (2650).
  BYPASS the RIGHT design plus a neighbouring handshake: u's acknowledge into its upstream link p's (inverting) c_next,
         p's latch, that latch's output into w's controller (850 ps).  The walk must not cross another link stage's
         controller or a latch: close 5350, margin +1030.
  VIA-LINK u's request reaches the join only through another link stage m: no walk avoids the skip set, so both legs
         are the walk through every node (v2, fail closed; v1 took the one-edge tables through every node, 5950):
         rise u -> m 300 -> join 600 -> g[9]'s tap 900 -> w 1200, fall the same 1200: close 1200 + 600 + 1200 + 250 =
         3250, margin -1070.
  UDONE  (A116 change 1) u's request reaches w only through a load station's udone (both of its edges wait on joined,
         its I1), which gap_triage maps to the station's capture latch ucap: u -> udone 300 -> the gated line (g[0] and
         the gate taps from udone) -> w, plus a second walk u -> a -> w (3000 + 100 + 3000 + 100 = 6200) into a pin w's
         function ignores.  udone must not be skipped: rise 3600, fall 900, close 5350, margin +1030 (as RIGHT), the
         check passing.  Skipping udone (v1) takes the 6200 walk on both legs: close 13250, margin +8930 -- a bound
         above the real chain, i.e. not a bound (Lean `fallback_misses`).
  CNEXT  (A116 change 2, c_next) the VIA-LINK design, plus u's request into w's c_next through a LUT1 (u -> dn 2000 +
         100 -> w's c_next 200 + 100 = 2400).  With m skipped that is the walk found on both legs (v1: close 2400 +
         600 + 2400 + 250 = 5650, margin +1330); c_next's wait is inverted, so the check rejects it and both legs are
         the walk through every node: close 3250, margin -1070 (as VIA-LINK), the row's note saying so.
  STEER  (A116 change 2, s) u -> m -> a bd_steer half's request pin -> w (the real chain, through m), plus u into the
         same half's s pin (wire 2000).  The half is req AND s, so its INIT alone says the rise waits on s: only the
         select rule rejects it.  v1: u -> s 2000 + 100 -> w 300 = 2400 on both legs, close 5650, margin +1330; v2:
         the walk through every node, rise u -> m 300 -> steer 600 -> w 900, fall 900, close 2650, margin -1670.
  NOJSON the RIGHT design with no routed netlist (waits=None): fail closed, both legs the walk through every node
         (close 2650, as OLD), the note saying why.
RIGHT, NEG, BYPASS and UDONE also require the note to say the check passed (their chains wait at every step: a
C-element on any input, LUT1s, the AND elements on their chain pins rising and on the gate tap falling, udone on joined,
w's req_in); RIGHT, NEG and BYPASS only where the tree gives a note.
Exit 0 iff every check passes.  v1 (ixrow.patch, 37ef60b5) fails VIA-LINK, UDONE, CNEXT, STEER and NOJSON; the tree
before the one-edge legs fails every case but ACK (VIA-LINK and CNEXT on the note alone: their numbers are its walk's)."""
import inspect
import json
import os
import sys
import tempfile
from collections import defaultdict

TREE = sys.argv[1] if len(sys.argv) > 1 else os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                           "../../../.."))
sys.path.insert(0, os.path.join(TREE, "cells/verify"))
sys.path.insert(0, os.path.join(TREE, "research/tools"))
sys.argv = [sys.argv[0]]
import tighten as T          # noqa: E402
import corner_audit as CA    # noqa: E402

LUT, WIRE = 100, 200
PERM = {0: "A3", 1: "A5", 2: "A1", 3: "A2", 4: "A4", 5: "A6"}        # logical I<k> -> the physical pin nextpnr chose
# kind -> (INIT hex, inputs, {logical input: tie}) -- the frozen cells' functions (cells/rtl), as a routed JSON has them
KINDS = {"c2": ("00E800E800E800E8", 6, {3: "rst", 4: "gnd", 5: "gnd"}),
         "ctl": ("00B200B2", 5, {3: "rst", 4: "gnd"}),
         "udone": ("00C800C8", 5, {3: "rst", 4: "gnd"}),
         "lut1": ("2", 1, {}), "and2": ("8", 2, {}), "or2": ("E", 2, {}), "latch": ("B8", 3, {}),
         "steer6": ("88888888", 5, {2: "gnd", 3: "gnd", 4: "gnd"}),
         "steer5": ("22222222", 5, {2: "gnd", 3: "gnd", 4: "gnd"})}


def P(pin):
    """inst/I<k> -> inst/<physical pin>; outputs unchanged."""
    inst, port = pin.rsplit("/", 1)
    return "%s/%s" % (inst, PERM[int(port[1:])]) if port.startswith("I") else pin


def design(n_line, k_data=10, bypass=False, via_link=False, udone=False, cnext=False, steer=False):
    arcs, kinds = [], {}

    def lut(inst, pins, out="O6", kind="lut1"):
        kinds[inst] = (kind, out)
        for p in pins:
            arcs.append((P("%s/%s" % (inst, p)), "%s/%s" % (inst, out), LUT))

    def wire(src, dst, d=WIRE):
        arcs.append((P(src), P(dst), d))
    # C-elements (u, w, v, m, p: link controllers; x.ujoin: the cell's join; x.ackc: the fork's acknowledge C), each
    # with its own feedback (storage)
    for c in ("u.ctl.u.u", "w.ctl.u.u", "v.ctl.u.u", "x.ujoin.u", "x.ackc.u"):
        lut(c, ("I0", "I1", "I2"), kind="ctl" if ".ctl." in c else "c2")
        wire(c + "/O6", c + "/I2", 50)
    wire("src.u/O6", "u.ctl.u.u/I0"); lut("src.u", ("I0",))
    wire("src.u/O6", "v.ctl.u.u/I0")
    # u's latch (en from u), w's latch (en from w): mux-latch LUT halves with their own feedback
    for l, c in (("u.lat.pair[0].u$LUT5", "u.ctl.u.u"), ("w.lat.pair[0].u$LUT5", "w.ctl.u.u")):
        wire(c + "/O6", l + "/I1", 150)
        lut(l, ("I0", "I1", "I2"), "O5", "latch")
        wire(l + "/O5", l + "/I2", 50)
    wire("src.u/O6", "u.lat.pair[0].u$LUT5/I0")
    if bypass:
        # a neighbouring handshake: u's acknowledge to its upstream link p (p's inverting c_next input), p's latch, and
        # that latch's output into w's controller (a pin its function ignores): u -> p -> p's latch -> w is 850 ps, but
        # p FALLS when u's ack rises, and a latch output is data -- neither is u's request
        lut("p.ctl.u.u", ("I0", "I1", "I2"), kind="ctl"); wire("p.ctl.u.u/O6", "p.ctl.u.u/I2", 50)
        wire("src.u/O6", "p.ctl.u.u/I0")
        wire("u.ctl.u.u/O6", "p.ctl.u.u/I1")
        wire("p.ctl.u.u/O6", "p.lat.pair[0].u$LUT5/I1", 150)
        lut("p.lat.pair[0].u$LUT5", ("I0", "I1", "I2"), "O5", "latch")
        wire("p.lat.pair[0].u$LUT5/O5", "p.lat.pair[0].u$LUT5/I2", 50)
        wire("src.u/O6", "p.lat.pair[0].u$LUT5/I0")
        wire("p.lat.pair[0].u$LUT5/O5", "w.ctl.u.u/I4"); lut("w.ctl.u.u", ("I4",), kind="ctl")
    if via_link or steer:
        # another link stage m between u and the cell (a structure bdc does not emit between two stages with
        # combinational data): the forward walk may not cross it
        lut("m.ctl.u.u", ("I0", "I1", "I2"), kind="ctl"); wire("m.ctl.u.u/O6", "m.ctl.u.u/I2", 50)
        wire("m.ctl.u.u/O6", "m.lat.pair[0].u$LUT5/I1", 150)
        lut("m.lat.pair[0].u$LUT5", ("I0", "I1", "I2"), "O5", "latch")
        wire("m.lat.pair[0].u$LUT5/O5", "m.lat.pair[0].u$LUT5/I2", 50)
        wire("src.u/O6", "m.lat.pair[0].u$LUT5/I0")
        wire("u.ctl.u.u/O6", "m.ctl.u.u/I0")
    if steer:
        # w's request is one half of a bd_steer (req AND s) whose request comes through m and whose s comes from u
        wire("m.ctl.u.u/O6", "sx.u$LUT6/I0"); wire("u.ctl.u.u/O6", "sx.u$LUT6/I1", 2000)
        lut("sx.u$LUT6", ("I0", "I1"), kind="steer6")
        wire("m.ctl.u.u/O6", "sx.u$LUT5/I0"); wire("u.ctl.u.u/O6", "sx.u$LUT5/I1", 2000)
        lut("sx.u$LUT5", ("I0", "I1"), "O5", "steer5")
        wire("sx.u$LUT5/O5", "sx.uack/I0"); wire("sx.u$LUT6/O6", "sx.uack/I1"); lut("sx.uack", ("I0", "I1"), kind="or2")
        wire("sx.u$LUT6/O6", "w.ctl.u.u/I0")
    elif udone:
        # a load station: joined (u's request) -> udone (its own loop; p_ack from outside) -> the gated line -> w; its
        # capture latch ucap is enabled through ucapen from udone, so gap_triage maps ucap to udone in lat_ctl
        lut("st.udone$LUT6", ("I0", "I1", "I2"), kind="udone"); wire("st.udone$LUT6/O6", "st.udone$LUT6/I2", 50)
        wire("u.ctl.u.u/O6", "st.udone$LUT6/I1"); wire("pk.u/O6", "st.udone$LUT6/I0"); lut("pk.u", ("I0",))
        wire("st.udone$LUT6/O6", "st.ucapen.u/I0"); lut("st.ucapen.u", ("I0",))
        wire("st.ucapen.u/O6", "st.ucap.pair[0].u$LUT5/I1", 150)
        lut("st.ucap.pair[0].u$LUT5", ("I0", "I1", "I2"), "O5", "latch")
        wire("st.ucap.pair[0].u$LUT5/O5", "st.ucap.pair[0].u$LUT5/I2", 50)
        wire("pk.u/O6", "st.ucap.pair[0].u$LUT5/I0")
        head = "st.udone$LUT6/O6"
        # a second walk into a pin w's function ignores (Lean fallback_misses' shape)
        wire("u.ctl.u.u/O6", "a.u/I0", 3000); lut("a.u", ("I0",))
        wire("a.u/O6", "w.ctl.u.u/I4", 3000); lut("w.ctl.u.u", ("I4",), kind="ctl")
    else:
        wire(("m" if via_link else "u") + ".ctl.u.u/O6", "x.ujoin.u/I0")
        wire("v.ctl.u.u/O6", "x.ujoin.u/I1")
        head = "x.ujoin.u/O6"
    if not steer:
        # the gated line: g[0] from the head, g[i] = g[i-1] AND gate (the gate tap carries the fall only)
        wire(head, "x.udly.chain.g[0].u/I0"); lut("x.udly.chain.g[0].u", ("I0",))
        for i in range(1, n_line):
            g = "x.udly.chain.g[%d].u" % i
            wire("x.udly.chain.g[%d].u/O6" % (i - 1), g + "/I0")
            wire(head, g + "/I1")
            lut(g, ("I0", "I1"), kind="and2")
        wire("x.udly.chain.g[%d].u/O6" % (n_line - 1), "w.ctl.u.u/I0")
    if cnext:
        wire("u.ctl.u.u/O6", "dn.u/I0", 2000)          # w's c_next derived from u's request (its wait is inverted)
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
    return edges, back, stops, routed_json(kinds, back)


def routed_json(kinds, back):
    """The routed netlist of the design: one SLICE_LUTX per LUT, nets numbered by driver pin."""
    nets = {}

    def net(pin):
        return nets.setdefault(pin, len(nets) + 10)
    cells = {"$PACKER_GND_DRV": {"type": "GND", "port_directions": {"Y": "output"}, "connections": {"Y": [1]}},
             "rst_ff": {"type": "SLICE_FFX", "port_directions": {"Q": "output"}, "connections": {"Q": [2]}}}
    for inst, (kind, out) in kinds.items():
        init_hex, n, ties = KINDS[kind]
        init = bin(int(init_hex, 16))[2:].zfill(1 << n)
        conns, dirs, attrs = {out: [net("%s/%s" % (inst, out))]}, {out: "output"}, {"X_ORIG_PORT_" + out: "O"}
        for k in range(n):
            ph = PERM[k]
            drv = sorted(back.get("%s/%s" % (inst, ph), ()))
            conns[ph] = [net(drv[0])] if drv else [1] if ties.get(k) == "gnd" else [2] if ties.get(k) == "rst" else \
                [net("ext:%s/%s" % (inst, ph))]
            dirs[ph] = "input"
            attrs["X_ORIG_PORT_" + ph] = "I%d" % k
        cells[inst] = {"type": "SLICE_LUTX", "parameters": {"INIT": init}, "attributes": attrs,
                       "port_directions": dirs, "connections": conns}
    return {"modules": {"top": {"cells": cells}}}


def ix(n_line, nojson=False, **kw):
    edges, back, stops, rj = design(n_line, **kw)
    timing = T.Timing(edges, stops)
    ctl = "w.ctl.u.u/O6"
    en = {p for p, _ in T.latch_enables(edges, ctl)}
    d_pins = T.latch_data_pins(back, {T.pin_split(p)[0] for p in en}, en)
    ks = {s for dp in d_pins for s in T.starts_reaching(back, dp, stops) if s in stops}
    lat_ctl = {}
    for c in stops:                                    # as gap_triage builds it
        for p, _ in T.latch_enables(edges, c):
            lat_ctl.setdefault(T.pin_split(p)[0], c)
    udone = {T.pin_split(c)[0].rsplit(".udone", 1)[0]: c for c in stops if ".udone" in T.pin_split(c)[0]}
    for c in stops:
        i_ = T.pin_split(c)[0]
        if ".ucap." in i_ and i_ not in lat_ctl and i_.split(".ucap.", 1)[0] in udone:
            lat_ctl[i_] = udone[i_.split(".ucap.", 1)[0]]
    kw2 = {}
    if "waits" in inspect.signature(CA.rule_i_cross).parameters:
        with tempfile.TemporaryDirectory(prefix="ixt") as td:
            jp = os.path.join(td, "soak_routed.json")
            with open(jp, "w") as fh:
                json.dump(rj, fh)
            kw2["waits"] = None if nojson else CA._waiting_pins(T, jp)
    elif nojson:
        return "no waits argument", None, None
    r = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl, **kw2)
    try:
        r_old = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl, one_edge=False)
    except TypeError:
        r_old = "no one_edge argument"
    _, b2 = T.earliest_disturbance(timing, ctl, set(), lambda p: False, falls=False)
    return r, b2.get("u.ctl.u.u/O6"), r_old


def show(r):
    if not isinstance(r, tuple):
        return str(r)
    return "margin %s guard %s close %s data %s from %s%s" % (r[:5] + (("; note: " + r[5]) if len(r) > 5 else "",))


def check(name, r, close, margin, note=None, if_noted=False):
    """r must give close / margin / data 3600, and its note must contain `note` (if_noted: only when r has a note -- a
    tree before the waiting check has none, and the existing cases keep their pre-v2 verdicts there)."""
    ok = isinstance(r, tuple) and r[2] == close and r[0] == margin and r[3] == 3600 and \
        (note is None or (len(r) > 5 and note in r[5]) or (if_noted and len(r) <= 5))
    if not ok:
        print("  FAIL %s: expected close %d, data 3600, margin %+d%s" % (name, close, margin,
                                                                         ", note containing %r" % note if note else ""))
    return ok


def main():
    ok = True
    T.SLACK = 0
    r, ack, r_old = ix(10)
    print("RIGHT (10-stage line): " + show(r))
    ok &= check("RIGHT", r, 5350, 1030, "wait at every step", True)
    r2, _, _ = ix(2)
    print("NEG (2-stage line): " + show(r2))
    ok &= check("NEG", r2, 2950, -1370, "wait at every step", True)
    print("OLD walk (one_edge=False, kept for the load-station decision): " + show(r_old))
    ok &= check("OLD", r_old, 2650, -1670)
    print("ACK leg: %s ps (expected 600)" % ack)
    if ack != 600:
        print("  FAIL ACK"); ok = False
    r3, _, _ = ix(10, bypass=True)
    print("BYPASS (u -> p's c_next -> p's latch -> w in 850 ps): " + show(r3))
    ok &= check("BYPASS", r3, 5350, 1030, "wait at every step", True)
    r4, _, _ = ix(10, via_link=True)
    print("VIA-LINK (u -> m -> join; no walk avoids m): " + show(r4))
    ok &= check("VIA-LINK", r4, 3250, -1070, "no walk avoids")
    r5, _, _ = ix(10, udone=True)
    print("UDONE (u -> udone -> gated line -> w; u -> a -> w 6200 into an ignored pin): " + show(r5))
    ok &= check("UDONE", r5, 5350, 1030, "wait at every step")
    r6, _, _ = ix(10, via_link=True, cnext=True)
    print("CNEXT (u -> dn -> w's c_next 2400; the real chain through m): " + show(r6))
    ok &= check("CNEXT", r6, 3250, -1070, "FELL BACK")
    r7, _, _ = ix(10, steer=True)
    print("STEER (u -> the steer's s 2400; the real chain u -> m -> its request): " + show(r7))
    ok &= check("STEER", r7, 2650, -1670, "select pin s")
    r8, _, _ = ix(10, nojson=True)
    print("NOJSON (RIGHT, no routed netlist): " + show(r8))
    ok &= check("NOJSON", r8, 2650, -1670, "no routed netlist")
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
