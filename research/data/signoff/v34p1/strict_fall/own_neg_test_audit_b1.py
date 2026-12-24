#!/usr/bin/env python3
"""own_neg_test.py TREE -- auditor helper b1 (T273 B1-4): my own synthetic crossings for row Ix's v2 chain check
(corner_audit.rule_i_cross + _waiting_pins in TREE), written independently of research's ix_onedge_test.py.

Every case has the same frame: link controllers u (upstream) and w (receiving), u's latch -> 10 LUTs -> w's latch D
(the data leg), w's acknowledge back to u's c_next through a fork-ack C-element; and ANOTHER link stage m on the REAL
request path u -> m -> ... -> w (so the restricted one-edge walk, which may not cross m, cannot see the real chain).
A DECOY path from u (long wires, 3000 ps) reaches the same cell through the pin under test.  LUT 100 ps, wire 200 ps.
  - v2 correct: the decoy's step is not a waiting step, the leg FALLS BACK to the walk through every node, and the
    result equals rule_i_cross(one_edge=False) on that leg (the real, short chain through m);
  - a check that accepts the decoy: the leg takes the decoy's 3000+ ps, a close above the real chain's: not a bound.
Cases (expect = what a SOUND check must do):
  ORRISE    decoy into a 4'hE OR (bd_merge / bd_mux uor) whose other input is the real chain: OR rise waits for no single
            input (A116 or_waits, A118 or_argmin_misses).  expect: rise leg falls back.
  MUXS      decoy into bd_mux uj1's select pin s, uj1 -> w directly: uj1's INIT rises only with s = 1, so the truth table
            alone accepts it; only the select rule rejects it.  expect: rise leg falls back.
  ARBQ      decoy into the net of an arbiter's q (ustate O6 -> ugrant g1 = r1.q), g1 -> w: the truth table accepts g1's
            rise on q; only the side-net rule rejects it.  expect: rise leg falls back.
  PREQ      decoy through a station's udone O5 (p_req = joined.~done) entered on joined, p_req -> w: p_req's FALL waits for
            neither pin (A116 station_waits).  expect: fall leg falls back (rise leg may pass: p_req rises only with joined).
  DTAP      decoy through the divider's enable chain element dtap[i] (4'h8, named .dtap[i].u, not a .chain.g element),
            entered on its chain pin: an AND's fall waits for no single input and no protocol fact covers dtap.
            expect: fall leg falls back.
  IGNORED   decoy into a pin the LUT's function ignores (a SYMTRIM element's side input, 4'hA).  expect: both fall back.
  ORFALL    decoy u -> C(u, v) -> OR input 1, the real chain u -> m -> OR input 0, OR -> w; v never rises in this
            handshake (the absent sibling), so C stays low and the OR's fall waits for input 0 only.  Every step of the
            decoy waits by its truth table (C on u with its state held at the 'present' 1, the OR's fall on input 1), but
            the C never rose: the decoy is not a chain of events.  A116's premise (d) is violated here on purpose (u's
            data reaches w's D while the real request passes m).  expect (sound): fall leg falls back.
  STEERFALL decoy through the INACTIVE half of a bd_steer (req0 = req.~s with s held at 1): A116's protocol fact for a
            steer's fall assumes the half rose; this one never did.  Real chain via m into the OR's input 0, the decoy
            via req0 -> OR input 1.  premise (d) violated as in ORFALL.  expect (sound): fall leg falls back.
Exit 0 iff every case meets its expectation.  Each printed line: case, v2's (rise, fall) as used, the old walk's, note."""
import inspect, json, os, random, sys, tempfile
from collections import defaultdict

TREE = sys.argv[1]
sys.path.insert(0, os.path.join(TREE, "cells/verify"))
sys.path.insert(0, os.path.join(TREE, "research/tools"))
sys.argv = [sys.argv[0]]
import tighten as T          # noqa: E402
import corner_audit as CA    # noqa: E402

LUT, WIRE, FAR = 100, 200, 3000
random.seed(11)
# kind -> (INIT int, n inputs, ties {k: 'gnd'|'rst'|'vcc'}, state pin k or None)
KIND = {"ctl": (0x00B2, 4, {3: "rst"}, 2), "c2": (0x00E8, 4, {3: "rst"}, 2), "lut1": (0x2, 1, {}, None),
        "latch": (0xB8, 3, {}, 2), "or2": (0xE, 2, {}, None), "and2": (0x8, 2, {}, None), "symt": (0xA, 2, {}, None),
        "uj1": (0x0000EA80, 5, {4: "rst"}, 3), "uj0": (0x0000AE08, 5, {4: "rst"}, 3),
        "ustate6": (0xFFF0FFB2, 5, {3: "rst"}, 2), "ugrant5": (0xA0A0A0A0, 5, {3: "gnd", 4: "gnd"}, None),
        "ugrant6": (0x0C0C0C0C, 5, {3: "gnd", 4: "gnd"}, None), "ustate5": (0xACACACAC, 5, {3: "rst"}, None),
        "udone6": (0x00C800C8, 5, {3: "rst", 4: "gnd"}, 2), "udone5": (0x0C0C0C0C, 5, {3: "rst", 4: "gnd"}, None),
        "steer5": (0x22222222, 5, {2: "gnd", 3: "gnd", 4: "gnd"}, None),
        "steer6": (0x88888888, 5, {2: "gnd", 3: "gnd", 4: "gnd"}, None)}


class D:
    def __init__(self):
        self.luts, self.wires = {}, []          # inst -> (kind, out, {k: driver pin or None}); (src, dst, d)

    def lut(self, inst, kind, out="O6", ins=()):
        """ins: {k: driver output pin}"""
        self.luts[inst] = (kind, out, dict(ins))
        for k, src in dict(ins).items():
            if src is not None:
                self.wires.append((src, "%s/I%d" % (inst, k), WIRE))

    def wire_d(self, inst, k, d):              # set the delay of the wire into inst/I<k>
        dst = "%s/I%d" % (inst, k)
        self.wires = [(s, t, (d if t == dst else w)) for s, t, w in self.wires]


def frame(d, real_head):
    """u, w, m, src, latches, ack; the real chain u -> m -> real_head (an output pin m drives through a LUT1)."""
    d.lut("src.u", "lut1", ins={0: None})
    d.lut("u.ctl.u.u", "ctl", ins={0: "src.u/O6", 1: "ack.u/O6", 2: "u.ctl.u.u/O6"})
    d.lut("m.ctl.u.u", "ctl", ins={0: "u.ctl.u.u/O6", 1: "ack.u/O6", 2: "m.ctl.u.u/O6"})
    for l, c in (("u.lat.pair[0].u$LUT5", "u"), ("w.lat.pair[0].u$LUT5", "w"), ("m.lat.pair[0].u$LUT5", "m")):
        d.lut(l, "latch", "O5", ins={0: "src.u/O6", 1: "%s.ctl.u.u/O6" % c, 2: l + "/O5"})
    d.lut("ack.u", "c2", ins={0: "w.ctl.u.u/O6", 1: "src.u/O6", 2: "ack.u/O6"})
    d.lut("dn.u", "lut1", ins={0: None})
    d.lut("w.ctl.u.u", "ctl", ins={0: real_head, 1: "dn.u/O6", 2: "w.ctl.u.u/O6"})
    prev = "u.lat.pair[0].u$LUT5/O5"
    for j in range(10):
        d.lut("dp%d.u" % j, "lut1", ins={0: prev})
        prev = "dp%d.u/O6" % j
    kind, out, ins = d.luts["w.lat.pair[0].u$LUT5"]
    ins[0] = prev
    d.wires = [(s, t, w) for s, t, w in d.wires if t != "w.lat.pair[0].u$LUT5/I0"] + [(prev, "w.lat.pair[0].u$LUT5/I0",
                                                                                         WIRE)]
    # the loop / latch feedback wires short (50)
    d.wires = [(s, t, 50 if T.pin_split(s)[0] == T.pin_split(t)[0] else w) for s, t, w in d.wires]


def decoy(d, name):
    """u -> FAR -> LUT1 name -> (caller wires name/O6 on)."""
    d.lut(name, "lut1", ins={0: "u.ctl.u.u/O6"})
    d.wire_d(name, 0, FAR)


def case(name):
    d = D()
    if name == "ORRISE":
        decoy(d, "dc.u")
        d.lut("mg.uor", "or2", ins={0: "m.ctl.u.u/O6", 1: "dc.u/O6"})
        d.wire_d("mg.uor", 1, FAR)
        frame(d, "mg.uor/O6")
    elif name == "MUXS":
        decoy(d, "dc.u")
        d.lut("mx.uj1", "uj1", ins={0: "m.ctl.u.u/O6", 1: "m.ctl.u.u/O6", 2: "dc.u/O6", 3: "mx.uj1/O6"})
        d.lut("mx.uj0", "uj0", ins={0: "src.u/O6", 1: "m.ctl.u.u/O6", 2: "dc.u/O6", 3: "mx.uj0/O6"})
        d.lut("mx.uor", "or2", ins={0: "mx.uj0/O6", 1: "mx.uj1/O6"})
        d.wire_d("mx.uj1", 2, FAR)
        frame(d, "mx.uj1/O6")                 # uj1 straight into w (not bdc's shape: isolates the select rule)
    elif name == "ARBQ":
        decoy(d, "dc.u")
        d.lut("ar.ustate$LUT6", "ustate6", ins={0: "dc.u/O6", 1: "src.u/O6", 2: "ar.ustate$LUT6/O6", 4: "src.u/O6"})
        d.lut("ar.ustate$LUT5", "ustate5", "O5", ins={0: "dc.u/O6", 1: "src.u/O6", 2: "ar.ustate$LUT6/O6", 4: "src.u/O6"})
        d.lut("ar.ugrant$LUT5", "ugrant5", "O5", ins={0: "m.ctl.u.u/O6", 1: "src.u/O6", 2: "ar.ustate$LUT6/O6"})
        d.lut("ar.ugrant$LUT6", "ugrant6", ins={0: "m.ctl.u.u/O6", 1: "src.u/O6", 2: "ar.ustate$LUT6/O6"})
        frame(d, "ar.ugrant$LUT5/O5")
    elif name == "PREQ":
        decoy(d, "dc.u")
        d.lut("sta.udone$LUT6", "udone6", ins={0: "src.u/O6", 1: "dc.u/O6", 2: "sta.udone$LUT6/O6"})
        d.lut("sta.udone$LUT5", "udone5", "O5", ins={0: "src.u/O6", 1: "dc.u/O6", 2: "sta.udone$LUT6/O6"})
        d.lut("jn.u", "c2", ins={0: "m.ctl.u.u/O6", 1: "sta.udone$LUT5/O5", 2: "jn.u/O6"})
        frame(d, "jn.u/O6")
    elif name == "DTAP":
        decoy(d, "dc.u")
        d.lut("dv.uhold", "or2", ins={0: "dc.u/O6", 1: "src.u/O6"})
        d.lut("dv.dtap[1].u", "and2", ins={0: "dv.uhold/O6", 1: "dv.uhold/O6"})
        d.lut("jn.u", "c2", ins={0: "m.ctl.u.u/O6", 1: "dv.dtap[1].u/O6", 2: "jn.u/O6"})
        frame(d, "jn.u/O6")
    elif name == "IGNORED":
        decoy(d, "dc.u")
        d.lut("l.chain.g[1].u", "symt", ins={0: "m.ctl.u.u/O6", 1: "dc.u/O6"})
        frame(d, "l.chain.g[1].u/O6")
    elif name == "ORFALL":
        decoy(d, "dc.u")
        d.lut("vsrc.u", "lut1", ins={0: None})
        d.lut("cj.u", "c2", ins={0: "dc.u/O6", 1: "vsrc.u/O6", 2: "cj.u/O6"})
        d.lut("mg.uor", "or2", ins={0: "m.ctl.u.u/O6", 1: "cj.u/O6"})
        frame(d, "mg.uor/O6")
    elif name == "STEERFALL":
        decoy(d, "dc.u")
        d.lut("sel.u", "lut1", ins={0: None})
        d.lut("st.u$LUT5", "steer5", "O5", ins={0: "dc.u/O6", 1: "sel.u/O6"})
        d.lut("st.u$LUT6", "steer6", ins={0: "dc.u/O6", 1: "sel.u/O6"})
        d.lut("st.uack", "or2", ins={0: "src.u/O6", 1: "src.u/O6"})
        d.lut("mg.uor", "or2", ins={0: "m.ctl.u.u/O6", 1: "st.u$LUT5/O5"})
        frame(d, "mg.uor/O6")
    return d


def materialise(d):
    """-> edges, back, stops, routed JSON (physical pins A1..A6 under a random permutation per LUT)."""
    perm = {}
    for inst, (kind, out, ins) in d.luts.items():
        n = KIND[kind][1]
        p = ["A%d" % i for i in range(1, 7)]
        random.shuffle(p)
        perm[inst] = p[:n]

    def P(pin):
        inst, port = pin.rsplit("/", 1)
        return "%s/%s" % (inst, perm[inst][int(port[1:])]) if port.startswith("I") else pin
    edges, back = defaultdict(list), defaultdict(set)

    def arc(s, t, w):
        edges[s].append((t, w))
        back[t].add(s)
    for inst, (kind, out, ins) in d.luts.items():
        init, n, ties, st = KIND[kind]
        dep = [k for k in range(n) if any(((init >> a) & 1) != ((init >> (a ^ (1 << k))) & 1) for a in range(1 << n))]
        for k in dep:
            if k in ties:
                continue
            arc(P("%s/I%d" % (inst, k)), "%s/%s" % (inst, out), LUT)
    for s, t, w in d.wires:
        arc(P(s), P(t), w)
    stops = T.storage_nodes(edges)
    # routed JSON
    nets = {}

    def net(pin):
        return nets.setdefault(pin, len(nets) + 10)
    cells = {"$PACKER_GND_DRV": {"type": "PSEUDO_GND", "port_directions": {"Y": "output"}, "connections": {"Y": [1]}},
             "$PACKER_VCC_DRV": {"type": "PSEUDO_VCC", "port_directions": {"Y": "output"}, "connections": {"Y": [2]}},
             "rst_ff": {"type": "SLICE_FFX", "port_directions": {"Q": "output"}, "connections": {"Q": [3]}}}
    for inst, (kind, out, ins) in d.luts.items():
        init, n, ties, st = KIND[kind]
        conns, dirs, attrs = {out: [net("%s/%s" % (inst, out))]}, {out: "output"}, {"X_ORIG_PORT_" + out: "O"}
        for k in range(n):
            ph = perm[inst][k]
            src = ins.get(k)
            if k in ties:
                b = {"gnd": 1, "vcc": 2, "rst": 3}[ties[k]]
            elif src is not None:
                b = net(src)
            else:
                b = net("ext:%s/I%d" % (inst, k))
            conns[ph], dirs[ph] = [b], "input"
            attrs["X_ORIG_PORT_" + ph] = "I%d" % k
        cells[inst] = {"type": "SLICE_LUTX", "parameters": {"INIT": format(init, "0%db" % (1 << n))},
                       "attributes": attrs, "port_directions": dirs, "connections": conns}
    return edges, back, stops, {"modules": {"top": {"cells": cells}}}


def ix(name):
    d = case(name)
    edges, back, stops, rj = materialise(d)
    timing = T.Timing(edges, stops)
    ctl = "w.ctl.u.u/O6"
    en = {p for p, _ in T.latch_enables(edges, ctl)}
    d_pins = T.latch_data_pins(back, {T.pin_split(p)[0] for p in en}, en)
    ks = {s for dp in d_pins for s in T.starts_reaching(back, dp, stops) if s in stops}
    lat_ctl = {}
    for c in stops:
        for p, _ in T.latch_enables(edges, c):
            lat_ctl.setdefault(T.pin_split(p)[0], c)
    if "waits" not in inspect.signature(CA.rule_i_cross).parameters:
        return None, None
    with tempfile.TemporaryDirectory(prefix="own") as td:
        jp = os.path.join(td, "soak_routed.json")
        json.dump(rj, open(jp, "w"))
        waits = CA._waiting_pins(T, jp)
        r = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl, waits=waits)
    r_old = CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl, one_edge=False)
    return r, r_old


EXPECT = {"ORRISE": "rise", "MUXS": "rise", "ARBQ": "rise", "PREQ": "fall", "DTAP": "fall", "IGNORED": "rise",
          "ORFALL": "fall", "STEERFALL": "fall"}


def main():
    T.SLACK = 0
    ok = True
    for name, leg in EXPECT.items():
        r, r_old = ix(name)
        if r is None:
            print("%-10s no v2 chain check in this tree" % name)
            ok = False
            continue
        note = r[5] if len(r) > 5 else ""
        fell = ("%s leg" % leg) in note and "FELL BACK" in note
        sound = r[2] <= r_old[2] or fell
        print("%-10s %s  v2 close %d margin %+d | old walk close %d margin %+d | note: %s" % (
            name, "OK  " if sound else "MISS", r[2], r[0], r_old[2], r_old[0], note[:230]))
        ok &= sound
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
