#!/usr/bin/env python3
"""test_rule_w.py [TREE] [--neg noavoid|selpin|noloop] -- tighten.py rule W (the mux acknowledge race, formal A121 Q2)
on a constructed graph and a constructed routed netlist.  TREE defaults to this file's own checkout.

The graph: a bd_mux (joins uj0 / uj1, OR, a 2-element line, acknowledges uxa / uya = C(j_k, z_ack)), its select link
(C node, a 1-element line to the joins' ctl_req pins, a latch whose output s reaches the joins' s pins EARLIER than
ctl_req: rule E's order), a consumer link (C node, its 1-element FASTRISE ack line whose output D is z_ack) and two
input links whose acknowledge lines feed back into the consumer's downstream-ack pin (a loop body's backward ack path).
Two traps, each SHORTER than the chain the row bounds:
  * join k -> ack_k -> input link k -> its ack line -> the consumer -> D: not a causal chain (ack_k cannot rise before
    z_ack does), 1256 ps against the forward 2008 ps; the row must not take it (cross_shortest's avoid);
  * D -> the select link -> its latch -> join k's s pin: s does reach join k, but the join fires on ctl_req, which
    comes later; the row walks to the ctl_req pin.
Expected values are the sums of the arcs of the intended chains, written out below (not read from a run):
  rise_k = (D -> ctl pin k) + (ctl pin -> join k) + (join k -> D) ; t_rise(j, k) = rise_k + arc(D -> ack_j's z pin)
  t_fall(j) = arc(D -> ack_j's z pin) ; loop_j = ack_j's O6 -> I2 pin + I2 pin -> O6 ; guard 0 (as at the sign-off)
Case A (healthy): margins +2998 (ack0 vs 1) and +2948 (ack1 vs 0).  Case B (a race: ack0's feedback wire 5000 ps):
ack0 vs 1 = -1862 (< 0: the row can fail), ack1 vs 0 unchanged.  Case C: mux_ack_sites on a constructed routed netlist
(permuted pins) finds the legs' pins; an acknowledge whose I2 is not its own output is reported, not guessed.
--neg noavoid: the avoid set dropped (the backward ack trap is taken); --neg selpin: the walk aimed at join k's s pin
instead of ctl_req; --neg noloop: the feedback loop left out of the earlier side.  Each NEG must FAIL."""
import json, os, pathlib, sys, tempfile

args = [a for a in sys.argv[1:] if not a.startswith("--")]
neg = sys.argv[sys.argv.index("--neg") + 1] if "--neg" in sys.argv else None
if neg:
    args = [a for a in args if a != neg]
TREE = pathlib.Path(args[0]) if args else pathlib.Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(TREE / "cells" / "verify"))
sys.argv = [sys.argv[0], "/nonexistent.sdf"]
import tighten as T                                                     # noqa: E402

T.req_guard = lambda p, t: 0
P = "bridge_i.udut."
M = P + "umux0."
D = P + "ulink_c.uack.chain.g[0].u/O6"
CC, CS, LAT = P + "ulink_c.ctl.u.u", P + "ulink_s.ctl.u.u", P + "ulink_s.lat.u"
SL, ML0, ML1 = P + "ulink_s.udly.chain.g[0].u", M + "udly.chain.g[0].u", M + "udly.chain.g[1].u"
UXA, UYA, UJ0, UJ1, UOR = M + "uxa.u", M + "uya.u", M + "uj0", M + "uj1", M + "uor"
LX, LY = P + "ulink_x.", P + "ulink_y."


def graph(fb0=140):
    A = []
    a = lambda s, d, w: A.append((s, d, w))
    for c, fb in ((CC, 105), (CS, 100)):                        # link C nodes: A1 req, A2 ack, A3 own q
        for p in ("A1", "A2", "A3"):
            a(c + "/" + p, c + "/O6", 124 if c == CC else 120)
        a(c + "/O6", c + "/A3", fb)
    a(D, UXA + "/A1", 300); a(D, UYA + "/A1", 350); a(D, CS + "/A2", 200)
    a(P + "usrc.ctl.u.u/O6", CS + "/A1", 300); a(P + "usrc.ctl.u.u/O6", P + "usrc.ctl.u.u/A1", 90)
    a(P + "usrc.ctl.u.u/A1", P + "usrc.ctl.u.u/O6", 120)
    a(CS + "/O6", SL + "/A1", 250); a(SL + "/A1", SL + "/O6", 130)
    a(SL + "/O6", UJ0 + "/A2", 400); a(SL + "/O6", UJ1 + "/A2", 420)
    a(CS + "/O6", LAT + "/A1", 150); a(LAT + "/A1", LAT + "/O6", 120); a(LAT + "/O6", LAT + "/A2", 90)
    a(LAT + "/A2", LAT + "/O6", 120); a(LAT + "/O6", UJ0 + "/A3", 100); a(LAT + "/O6", UJ1 + "/A3", 100)
    for j, fb in ((UJ0, 110), (UJ1, 115)):                      # joins: A5 x_req, A2 ctl_req, A3 s, A4 own q
        for p in ("A2", "A3", "A4", "A5"):
            a(j + "/" + p, j + "/O6", 124)
        a(j + "/O6", j + "/A4", fb)
    a(UJ0 + "/O6", UOR + "/A6", 200); a(UJ1 + "/O6", UOR + "/A5", 210)
    a(UOR + "/A6", UOR + "/O6", 124); a(UOR + "/A5", UOR + "/O6", 124)
    a(UOR + "/O6", ML0 + "/A1", 230); a(ML0 + "/A1", ML0 + "/O6", 130)
    a(ML0 + "/O6", ML1 + "/A1", 260); a(ML1 + "/A1", ML1 + "/O6", 130)
    a(ML1 + "/O6", CC + "/A1", 500)
    a(CC + "/O6", P + "ulink_c.uack.chain.g[0].u/A1", 180); a(P + "ulink_c.uack.chain.g[0].u/A1", D, 130)
    a(UJ0 + "/O6", UXA + "/A2", 150); a(UJ1 + "/O6", UYA + "/A2", 160)
    for u, fb in ((UXA, fb0), (UYA, 160)):                      # acknowledges: A2 a = j_k, A1 b = z_ack, A5 own q
        for p in ("A1", "A2", "A5"):
            a(u + "/" + p, u + "/O6", 124)
        a(u + "/O6", u + "/A5", fb)
    for u, L, J in ((UXA, LX, UJ0), (UYA, LY, UJ1)):            # input links and the backward ack trap
        c = L + "ctl.u.u"
        a(u + "/O6", c + "/A2", 100); a(c + "/A2", c + "/O6", 124); a(c + "/A1", c + "/O6", 124)
        a(c + "/O6", c + "/A3", 100); a(c + "/A3", c + "/O6", 124)
        a(c + "/O6", L + "uack.chain.g[0].u/A1", 100); a(L + "uack.chain.g[0].u/A1", L + "uack.chain.g[0].u/O6", 124)
        a(L + "uack.chain.g[0].u/O6", CC + "/A2", 100)
        a(c + "/O6", L + "udly.chain.g[0].u/A1", 100); a(L + "udly.chain.g[0].u/A1", L + "udly.chain.g[0].u/O6", 130)
        a(L + "udly.chain.g[0].u/O6", J + "/A5", 300)
    edges = {}
    for s, d, w in A:
        edges.setdefault(s, []).append((d, w))
    return edges


LEGS = [(0, UJ0 + "/O6", UJ0 + "/A2", UXA + "/O6", UXA + "/A1", UXA + "/A5"),
        (1, UJ1 + "/O6", UJ1 + "/A2", UYA + "/O6", UYA + "/A1", UYA + "/A5")]
# the intended chains, arc by arc
SEG1 = {0: 200 + 120 + 250 + 130 + 400, 1: 200 + 120 + 250 + 130 + 420}       # D -> CS -> line -> ctl pin
T2 = {0: 124, 1: 124}                                                          # ctl pin -> join
SEG3 = {0: 200 + 124 + 230 + 130 + 260 + 130 + 500 + 124 + 180 + 130,          # join -> OR -> line -> CC -> uack -> D
        1: 210 + 124 + 230 + 130 + 260 + 130 + 500 + 124 + 180 + 130}
DZ = {0: 300, 1: 350}


def expect(fb0):
    loop = {0: fb0 + 124, 1: 160 + 124}
    rise = {k: SEG1[k] + T2[k] + SEG3[k] for k in (0, 1)}
    return {(j, 1 - j): rise[1 - j] + DZ[j] - DZ[j] - loop[j] for j in (0, 1)}


def run(fb0):
    edges = graph(fb0)
    if neg == "noloop":
        for lst in edges.values():
            lst[:] = [(d, 0 if d in (UXA + "/A5", UYA + "/A5") else w) for d, w in lst]
    legs = LEGS
    if neg == "selpin":
        legs = [(k, jo, jo.rsplit("/", 1)[0] + "/A3", o, z, fb) for k, jo, ctl, o, z, fb in LEGS]
    back = T.back_map(edges)
    stops = T.storage_nodes(edges)
    timing = T.Timing(edges, stops)
    rows, why = T.audit_mux_ack(edges, back, timing, legs)
    return {(j, k): m for j, k, _, _, _, _, m in rows}, why


if neg == "noavoid":
    orig = T.cross_shortest
    T.cross_shortest = lambda timing, start, targets, avoid=frozenset(), limit=4000: orig(timing, start, targets)

ok = True
for name, fb0 in (("A healthy", 140), ("B race", 5000)):
    got, why = run(fb0)
    want = expect(fb0)
    good = why is None and got == want
    if name.startswith("B"):
        good = good and want[(0, 1)] < 0 and got.get((0, 1), 0) < 0
    print("case %-10s got %s want %s why %s -> %s" % (name, got, want, why, "PASS" if good else "FAIL"))
    ok &= good
assert expect(140)[(0, 1)] == 2998 and expect(5000)[(0, 1)] == -1862      # the docstring's numbers


# case C: mux_ack_sites on a constructed routed netlist (permuted physical pins)
def lut(init, phys, outnet):
    attrs = {"X_ORIG_PORT_%s" % pin: "I%d" % k for k, (pin, _) in phys.items()}
    attrs["X_ORIG_PORT_O6"] = "O"
    conns = {pin: [net] for pin, net in phys.values()}
    conns["O6"] = [outnet]
    dirs = {pin: "input" for pin in conns if pin != "O6"}
    dirs["O6"] = "output"
    return {"type": "SLICE_LUTX", "parameters": {"INIT": init}, "attributes": attrs, "connections": conns,
            "port_directions": dirs}


def netlist(bad_fb=False):
    J0, J1, XA, YA, ZACK, CTL, S, RST, XR, YR = 20, 21, 22, 23, 24, 25, 26, 27, 28, 29
    c = {}
    c["t.umux1.uj0"] = lut("0" * 64, {0: ("A5", XR), 1: ("A2", CTL), 2: ("A3", S), 3: ("A4", J0), 4: ("A1", RST)}, J0)
    c["t.umux1.uj1"] = lut("0" * 64, {0: ("A3", YR), 1: ("A6", CTL), 2: ("A2", S), 3: ("A4", J1), 4: ("A1", RST)}, J1)
    c["t.umux1.uxa.u"] = lut("0" * 64, {0: ("A2", J0), 1: ("A1", ZACK), 2: ("A5", 99 if bad_fb else XA),
                                        3: ("A3", RST)}, XA)
    c["t.umux1.uya.u"] = lut("0" * 64, {0: ("A4", J1), 1: ("A6", ZACK), 2: ("A5", YA), 3: ("A3", RST)}, YA)
    return {"modules": {"top": {"cells": c}}}


with tempfile.TemporaryDirectory() as td:
    for bad in (False, True):
        jp = pathlib.Path(td) / ("x_routed.json")
        jp.write_text(json.dumps(netlist(bad)))
        s = T.mux_ack_sites(jp)
        want = [("t.umux1", "bd_mux",
                 [(0, "t.umux1.uj0/O6", "t.umux1.uj0/A2", "t.umux1.uxa.u/O6", "t.umux1.uxa.u/A1", "t.umux1.uxa.u/A5"),
                  (1, "t.umux1.uj1/O6", "t.umux1.uj1/A6", "t.umux1.uya.u/O6", "t.umux1.uya.u/A6", "t.umux1.uya.u/A5")],
                 None)]
        good = (s == want) if not bad else (len(s) == 1 and s[0][2] == [] and "own feedback" in (s[0][3] or ""))
        print("case C %-8s %s -> %s" % ("bad_fb" if bad else "permuted", s, "PASS" if good else "FAIL"))
        ok &= good
print("RESULT %s%s" % ("PASS" if ok else "FAIL", " (NEG %s)" % neg if neg else ""))
sys.exit(0 if ok else 1)
