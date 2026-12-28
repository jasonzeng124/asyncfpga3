#!/usr/bin/env python3
"""cov34_test.py [TREE] -- the checks helper cov34 (2026-12-25) added for v34.1c's NOT-CLEAN rows that no row measured,
each on a synthetic routed netlist (one SLICE_LUTX per LUT, the frozen cells' INITs, a non-identity X_ORIG_PORT
permutation), each with a NEGATIVE case that must FAIL the check.  LUT 100 ps, wire 200 ps unless stated; every
expected number below is hand arithmetic over those weights, none was copied from a run.

  TIED (class C, crcu8 u4 s5: corner_audit._waiting_pins reads a multi-port X_ORIG_PORT record "I3I2 ")
    a bd_c4 (INIT 0000_0000_FFFE_8000; I4 its own q, I5 rst) with logical I2 and I3 on ONE physical pin: rising
    through that pin waits (both inputs move together: every row with them at 0 and q at 0 gives 0) -> None;
    f = I0 & (I2 | I3) with I2, I3 tied: waits on the tied pin -> None;
    NEG f = I0 | (I2 & I3) tied: the output rises on I0 alone -> a refusal;
    NEG logical I2 on its own pin AND in the tied record -> "logical I2 is on more than one physical pin".
  ASYNC (class B, iir: station_row.async_arcs / _ed_to's extra hops)
    async_arcs gives SR -> Q (0 ps) for FDCE (CLR) and FDPE (PRE), never for FDRE (R) / FDSE (S);
    a -> ff/SR 200, ff/Q -> b 200 + 100: _ed_to(a -> b) = 500 with the hop, None without it (the shipped walk).
  LEG (class B, ns_search: corner_audit._station_leg, done -> L's node through a cond_br's join and steer half)
    done -> join C-element 200 + 100 -> steer half (req AND s) 200 + 100 -> w's req_in 200 + 100: 900, certified;
    NEG the join replaced by an OR LUT (no wait): refused, the reason naming the OR's pin.
  ORFACT (class C, fold64 / varshift: corner_audit._or_certify, formal A118 Q-IX2 mode C at bd_mux's uor)
    u -> M.uj0 (x_req) 200 + 100 -> M.uor 200 + 100 -> M.udly g[0] 200 + 100 -> w 200 + 100: the one-edge walk
    1200; uor's rise does not wait on its pin by INIT; with the mux's status None the leg is certified (uor's other
    input is not reached: premise (d)); a status text (e.g. RULE_SH negative) or no status: refused, naming it;
    NEG structure: uor's other input driven by a LUT that is not M.uj1: refused (not bd_mux's OR);
    NEG mode C: u also reaches M.uj1's y_req through an OR LUT: the other input IS reached by a chain that does not
    wait: refused; and the same through a LUT1 (a waiting chain): certified.
  SH (class C: corner_audit.rule_sh_rows, formal A123's RULE_SH row; _or_status reads it)
    the select link S (bd_c2n_split controller, latch -> s at 400 ps), its line g[0] -> ctl_req at both joins (200),
    the mux, its line, the consumer z, z -> S's ack (c_next).  S falls -> g[0] 300 -> ctl_req 500 -> uj0 600 ->
    uor 900 -> udly 1200 -> z 1500 -> S's ack pin 1700; + S's arc 100 = 1800 (S rises); S -> latch 250 -> s 650:
    later 2450; earlier = ctl_req's fall 500 (longest), guard max(100, 200) = 200: margin 1750 at both joins;
    NEG ctl_req's wire into uj1 at 5000: earlier 5300, guard 1060, margin 2450 - 5300 - 1060 = -3910 at uj1, the row
    -3910, and _or_status refuses the mux ("RULE_SH margin -3910 < 0");
    LATCH both joins' ctl_req wires at 3000 (earlier 3300, guard 660): the walk back to S's ack does not pass through
    S's own latch (it holds from S's fall), so it goes S -> g[0] -> ctl_req -> uj0 -> uor -> udly -> z -> S's ack 4500,
    later 4500 + 100 + 650 = 5250, margin +1290 (through the latch: ack 1850, later 2600, margin -1360);
    NEG bypass: the same with a wire S's node -> zn (z's other input): ack 800, later 1550, margin -2410 (a real path
    that is not S's latch still counts).
  MUXN (class D, iterative_sqrt u8: tighten.muxn_decode_sites reads a decode yosys split over LUTs): see muxn().
  SCUT (class D, varshift u8: tighten.starts_reaching's exact start set): see scut().
  CHAIN (class A, prime: race_find.request_chain, a steer whose join does not read L's line)
    L's line g[0] -> br10's join (C) -> br10's true half (req AND s) -> br13's join (C) -> br13's half's request pin:
    found, the chain in order; NEG br10's half replaced by an OR LUT: no waiting chain, a reason (the steer stays
    skipped -> R!).
Exit 0 iff every check passes.  On the tree before these patches every class but SH's negative fails (missing
functions or the refusals the rows showed)."""
import json
import os
import sys
import tempfile
import types
from collections import defaultdict

TREE = sys.argv[1] if len(sys.argv) > 1 else os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                           "../../../.."))
sys.path.insert(0, os.path.join(TREE, "cells/verify"))
sys.path.insert(0, os.path.join(TREE, "research/tools"))
sys.argv = [sys.argv[0]]
import tighten as T          # noqa: E402
import corner_audit as CA    # noqa: E402

LUT, WIRE = 100, 200
PERM = {0: "A3", 1: "A5", 2: "A1", 3: "A2", 4: "A4", 5: "A6"}
KINDS = {"c2": ("00E800E800E800E8", 6, {3: "rst", 4: "gnd", 5: "gnd"}),
         "ctl": ("00B200B2", 5, {3: "rst", 4: "gnd"}),
         "udone": ("00C800C8", 5, {3: "rst", 4: "gnd"}),
         "lut1": ("2", 1, {}), "or2": ("E", 2, {}), "latch": ("B8", 3, {}),
         "uj0": ("0000AE08", 5, {4: "rst"}), "uj1": ("0000EA80", 5, {4: "rst"}),
         "steer6": ("88888888", 5, {2: "gnd", 3: "gnd", 4: "gnd"})}
FAILS = []


def check(name, ok, got):
    print("%-4s %-58s %s" % ("ok" if ok else "FAIL", name, got))
    if not ok:
        FAILS.append(name)


def P(pin):
    inst, port = pin.rsplit("/", 1)
    return "%s/%s" % (inst, PERM[int(port[1:])]) if port.startswith("I") else pin


class Design:
    """arcs and LUT kinds, a routed JSON beside a (never read) SDF path, the graph tighten builds"""

    def __init__(self):
        self.arcs, self.kinds = [], {}

    def lut(self, inst, pins, out="O6", kind="lut1"):
        self.kinds[inst] = (kind, out)
        for p in pins:
            self.arcs.append((P("%s/%s" % (inst, p)), "%s/%s" % (inst, out), LUT))

    def wire(self, src, dst, d=WIRE):
        self.arcs.append((P(src), P(dst), d))

    def c(self, inst, kind, pins=("I0", "I1"), fb="I2"):       # a storage LUT: its own output on `fb`
        self.lut(inst, tuple(pins) + (fb,), kind=kind)
        self.wire(inst + "/O6", inst + "/" + fb, 50)

    def graph(self):
        edges, back = defaultdict(list), defaultdict(set)
        for s, d, w in self.arcs:
            edges[s].append((d, w))
            back[d].add(s)
        return dict(edges), back, T.storage_nodes(edges)

    def write(self, d, extra_cells=None):
        edges, back, stops = self.graph()
        nets = {}
        net = lambda pin: nets.setdefault(pin, len(nets) + 10)
        cells = {"$PACKER_GND_DRV": {"type": "GND", "port_directions": {"Y": "output"}, "connections": {"Y": [1]}},
                 "rst_ff": {"type": "SLICE_FFX", "port_directions": {"Q": "output"}, "connections": {"Q": [2]}},
                 # a link controller whose logical I3 is the rst net (how _waiting_pins finds the reset net)
                 "rstref.ctl.u.u": {"type": "SLICE_LUTX", "parameters": {"INIT": "0" * 32},
                                    "attributes": {"X_ORIG_PORT_A2": "I3"}, "port_directions": {"A2": "input",
                                                                                                 "O6": "output"},
                                    "connections": {"A2": [2], "O6": [3]}}}
        for inst, (kind, out) in self.kinds.items():
            init_hex, n, ties = KINDS[kind]
            init = bin(int(init_hex, 16))[2:].zfill(1 << n)
            conns, dirs, attrs = {out: [net("%s/%s" % (inst, out))]}, {out: "output"}, {"X_ORIG_PORT_" + out: "O"}
            for k in range(n):
                ph = PERM[k]
                drv = sorted(back.get("%s/%s" % (inst, ph), ()))
                conns[ph] = [net(drv[0])] if drv else [1] if ties.get(k) == "gnd" else [2] if ties.get(k) == "rst" \
                    else [net("ext:%s/%s" % (inst, ph))]
                dirs[ph] = "input"
                attrs["X_ORIG_PORT_" + ph] = "I%d" % k
            cells[inst] = {"type": "SLICE_LUTX", "parameters": {"INIT": init}, "attributes": attrs,
                           "port_directions": dirs, "connections": conns}
        cells.update(extra_cells or {})
        jp = os.path.join(d, "x_routed.json")
        json.dump({"modules": {"top": {"cells": cells}}}, open(jp, "w"))
        return os.path.join(d, "x.sdf"), jp, (edges, back, stops)


def lut_init(f, n):
    return "".join("1" if f(a) else "0" for a in reversed(range(1 << n)))


def tied():
    def cell(init, ports, conns):
        dirs = {p: "input" for p in conns}
        dirs["O6"] = "output"
        conns = dict(conns, O6=[50])
        return {"type": "SLICE_LUTX", "parameters": {"INIT": init},
                "attributes": dict({"X_ORIG_PORT_" + k: v for k, v in ports.items()}, X_ORIG_PORT_O6="O"),
                "port_directions": dirs, "connections": conns}
    b = lambda a, k: (a >> k) & 1
    c4 = bin(int("0000000000000000FFFE8000", 16))[2:].zfill(64)          # q = abcd + q(a+b+c+d), rst on I5
    andor = lut_init(lambda a: b(a, 0) and (b(a, 2) or b(a, 3)), 4)
    orand = lut_init(lambda a: b(a, 0) or (b(a, 2) and b(a, 3)), 4)
    for name, init, ports, conns, want in (
            ("bd_c4, I2/I3 tied: rise on the tied pin waits", c4,
             {"A3": "I0", "A1": "I1", "A5": "I3I2 ", "A2": "I4", "A4": "I5"},
             {"A3": [11], "A1": [12], "A5": [13], "A2": [50], "A4": [2]}, None),
            ("I0 & (I2 | I3), I2/I3 tied: waits", andor, {"A3": "I0", "A1": "I1", "A5": "I3I2 "},
             {"A3": [11], "A1": [12], "A5": [13]}, None),
            ("NEG I0 | (I2 & I3), I2/I3 tied: refused", orand, {"A3": "I0", "A1": "I1", "A5": "I3I2 "},
             {"A3": [11], "A1": [12], "A5": [13]}, "can rise"),
            ("NEG logical I2 on two pins: refused", andor, {"A3": "I0", "A1": "I2", "A5": "I3I2 "},
             {"A3": [11], "A1": [12], "A5": [13]}, "more than one physical pin")):
        with tempfile.TemporaryDirectory() as d:
            jp = os.path.join(d, "x_routed.json")
            json.dump({"modules": {"top": {"cells": {
                "rstref.ctl.u.u": cell("0" * 32, {"A2": "I3"}, {"A2": [2]}),
                "g.u": cell(init, ports, conns)}}}}, open(jp, "w"))
            import pathlib
            w = CA._waiting_pins(T, pathlib.Path(jp))
            got = w("g.u/A5", "g.u/O6", True)
            check("TIED " + name, (got is None) if want is None else (got is not None and want in got), got)


def async_hops():
    import station_row as S
    ff = lambda typ, port: {"type": "SLICE_FFX", "attributes": {"X_ORIG_TYPE": typ, "X_ORIG_PORT_SR": port},
                            "port_directions": {"SR": "input", "Q": "output"}, "connections": {"SR": [5], "Q": [6]}}
    with tempfile.TemporaryDirectory() as d:
        jp = os.path.join(d, "x_routed.json")
        json.dump({"modules": {"top": {"cells": {"fc": ff("FDCE", "CLR"), "fp": ff("FDPE", "PRE"),
                                                  "fr": ff("FDRE", "R"), "fs": ff("FDSE", "S")}}}}, open(jp, "w"))
        aa = S.async_arcs(jp) if hasattr(S, "async_arcs") else {}
    check("ASYNC SR -> Q for FDCE / FDPE only", sorted(aa) == ["fc/SR", "fp/SR"], sorted(aa))
    edges = {"a/O6": [("fc/SR", 200), ("a/I1", 50)], "a/I1": [("a/O6", 100)], "fc/Q": [("b/I0", 200)],
             "b/I0": [("b/O6", 100)], "b/O6": [("b/I1", 50)], "b/I1": [("b/O6", 100)]}
    tm = T.Timing(edges, T.storage_nodes(edges))
    try:
        with_ = S._ed_to(T, tm, "a/O6", "b/O6", False, extra={"fc/SR": [("fc/Q", 0)]})
    except TypeError as e:
        with_ = "error: %s" % e
    without = S._ed_to(T, tm, "a/O6", "b/O6", False)
    check("ASYNC walk through SR -> Q: 500, None without the hop", with_ == 500 and without is None,
          (with_, without))


def leg():
    for neg in (False, True):
        D = Design()
        D.c("st.udone$LUT6", "udone", ("I0", "I1"))
        D.wire("pk.u/O6", "st.udone$LUT6/I0"); D.lut("pk.u", ("I0",))
        D.wire("jl.u/O6", "st.udone$LUT6/I1"); D.lut("jl.u", ("I0",))
        if neg:
            D.lut("j.u", ("I0", "I1"), kind="or2")
        else:
            D.c("j.u", "c2")
        D.wire("st.udone$LUT6/O6", "j.u/I0"); D.wire("jb.u/O6", "j.u/I1"); D.lut("jb.u", ("I0",))
        D.wire("j.u/O6", "cb.u$LUT6/I0"); D.wire("sel.u/O6", "cb.u$LUT6/I1"); D.lut("sel.u", ("I0",))
        D.lut("cb.u$LUT6", ("I0", "I1"), kind="steer6")
        D.c("w.ctl.u.u", "ctl")
        D.wire("cb.u$LUT6/O6", "w.ctl.u.u/I0"); D.wire("wn.u/O6", "w.ctl.u.u/I1"); D.lut("wn.u", ("I0",))
        with tempfile.TemporaryDirectory() as d:
            sdf, jp, (edges, back, stops) = D.write(d)
            if not hasattr(CA, "_station_leg"):
                check("LEG %s" % ("NEG OR join: refused" if neg else "join + steer: 900"), False, "no _station_leg")
                continue
            t, why = CA._station_leg(T, sdf)(T.Timing(edges, stops), "st.udone$LUT6/O6", "w.ctl.u.u/O6", set())
        if neg:
            check("LEG NEG an OR for the join: refused", t is None and why and "j.u/" in why, (t, why))
        else:
            check("LEG done -> join -> steer half -> w: 900, certified", t == 900 and why is None, (t, why))


def orfact():
    def build(case):
        D = Design()
        D.c("u.ctl.u.u", "ctl"); D.wire("un.u/O6", "u.ctl.u.u/I0"); D.lut("un.u", ("I0",))
        D.wire("uk.u/O6", "u.ctl.u.u/I1"); D.lut("uk.u", ("I0",))
        for j, kind, req in (("uj0", "uj0", "u.ctl.u.u/O6"), ("uj1", "uj1", "yr.u/O6")):
            D.c("m." + j, kind, ("I0", "I1", "I2"), fb="I3")
            D.wire(req, "m.%s/I0" % j); D.wire("cr.u/O6", "m.%s/I1" % j); D.wire("sr.u/O6", "m.%s/I2" % j)
        for x in ("yr.u", "cr.u", "sr.u"):
            D.lut(x, ("I0",))
        D.lut("m.uor", ("I0", "I1"), kind="or2")
        D.wire("m.uj0/O6", "m.uor/I0")
        if case == "struct":
            D.wire("m.ujx/O6", "m.uor/I1"); D.lut("m.ujx", ("I0",))
        else:
            D.wire("m.uj1/O6", "m.uor/I1")
        if case in ("modec_or", "modec_lut1"):
            D.wire("u.ctl.u.u/O6", "q.u/I0")
            D.lut("q.u", ("I0", "I1") if case == "modec_or" else ("I0",), kind="or2" if case == "modec_or" else "lut1")
            D.wire("q.u/O6", "m.uj1/I0")
        D.wire("m.uor/O6", "m.udly.chain.g[0].u/I0"); D.lut("m.udly.chain.g[0].u", ("I0",))
        D.c("w.ctl.u.u", "ctl")
        D.wire("m.udly.chain.g[0].u/O6", "w.ctl.u.u/I0"); D.wire("wn.u/O6", "w.ctl.u.u/I1"); D.lut("wn.u", ("I0",))
        return D
    for case, or_ok, want in (("plain", {"m": None}, None), ("plain", {"m": "RULE_SH margin -1 < 0"}, "RULE_SH"),
                              ("plain", {}, "no such mux"), ("struct", {"m": None}, "can rise"),
                              ("modec_or", {"m": None}, "other input"), ("modec_lut1", {"m": None}, None)):
        with tempfile.TemporaryDirectory() as d:
            sdf, jp, (edges, back, stops) = build(case).write(d)
            import pathlib
            tm = T.Timing(edges, stops)
            waits = CA._waiting_pins(T, pathlib.Path(jp))
            nodes = []
            t1 = CA._reach_one_edge(tm, "u.ctl.u.u/O6", False, "w.ctl.u.u/O6", set(), nodes)
            if not hasattr(CA, "_or_certify"):
                check("ORFACT %s %s" % (case, or_ok), False, "no _or_certify")
                continue
            why, outs = CA._or_certify(T, tm, "u.ctl.u.u/O6", "w.ctl.u.u/O6", set(), waits, t1, or_ok)
        name = "ORFACT %s, status %s" % (case, or_ok)
        if want is None:
            check(name + ": certified (walk 1200)", why is None and t1 == 1200 and "m.uor/O6" in outs, (t1, why))
        else:
            check(name + ": refused", why is not None and want in why, why)


def sh():
    for neg in (False, True, "latch", "bypass"):
        longc = neg in ("latch", "bypass")        # both joins' ctl_req wires 3000: the select line is the long leg
        D = Design()
        D.c("s.ctl.u.u", "ctl"); D.wire("src.u/O6", "s.ctl.u.u/I0"); D.lut("src.u", ("I0",))
        D.lut("s.lat.pair[0].u$LUT5", ("I0", "I1", "I2"), "O5", "latch")
        D.wire("s.lat.pair[0].u$LUT5/O5", "s.lat.pair[0].u$LUT5/I2", 50)
        D.wire("s.ctl.u.u/O6", "s.lat.pair[0].u$LUT5/I1", 150); D.wire("src.u/O6", "s.lat.pair[0].u$LUT5/I0")
        D.wire("s.ctl.u.u/O6", "s.rdly.chain.g[0].u/I0"); D.lut("s.rdly.chain.g[0].u", ("I0",))
        for j, kind, req in (("uj0", "uj0", "xs.u"), ("uj1", "uj1", "ys.u")):
            D.c("m." + j, kind, ("I0", "I1", "I2"), fb="I3")
            D.wire(req + "/O6", "m.%s/I0" % j); D.lut(req, ("I0",))
            D.wire("s.rdly.chain.g[0].u/O6", "m.%s/I1" % j, 3000 if longc else 5000 if (neg is True and j == "uj1")
                   else WIRE)
            D.wire("s.lat.pair[0].u$LUT5/O5", "m.%s/I2" % j, 400)
        D.lut("m.uor", ("I0", "I1"), kind="or2")
        D.wire("m.uj0/O6", "m.uor/I0"); D.wire("m.uj1/O6", "m.uor/I1")
        D.wire("m.uor/O6", "m.udly.chain.g[0].u/I0"); D.lut("m.udly.chain.g[0].u", ("I0",))
        D.c("z.ctl.u.u", "ctl")
        D.wire("m.udly.chain.g[0].u/O6", "z.ctl.u.u/I0"); D.wire("zn.u/O6", "z.ctl.u.u/I1"); D.lut("zn.u", ("I0",))
        D.wire("z.ctl.u.u/O6", "s.ctl.u.u/I1")
        if neg == "bypass":                       # a real path from S's node to the consumer that is not S's latch
            D.wire("s.ctl.u.u/O6", "zn.u/I0")
        with tempfile.TemporaryDirectory() as d:
            sdf, jp, g = D.write(d)
            if not hasattr(CA, "rule_sh_rows"):
                check("SH %s" % ("NEG" if neg is True else "row" if not neg else neg), False, "no rule_sh_rows")
                continue
            shim = types.SimpleNamespace(**{k: getattr(T, k) for k in dir(T) if not k.startswith("__")})
            shim.routed_graph = lambda path: g
            cons, st = CA.rule_sh_rows(shim, sdf)
        row = cons.get("SH m", {})
        terms = row.get("text", "").rsplit("[", 1)[-1]
        if neg == "latch":
            check("SH LATCH ctl_req 3300 at both joins: the walk back to S's ack skips S's own latch: later 5250, "
                  "margin 5250 - 3300 - 660 = +1290 (-1360 through the latch)", row.get("margin") == 1290
                  and terms == "uj0 +1290, uj1 +1290]" and st.get("m", {}).get("why") is None,
                  (row.get("margin"), terms, st.get("m")))
        elif neg == "bypass":
            check("SH NEG bypass S -> zn -> z -> S's ack 800: later 1550, margin 1550 - 3300 - 660 = -2410",
                  row.get("margin") == -2410 and "uj1 -2410" in terms and "-2410" in (st.get("m", {}).get("why") or ""),
                  (row.get("margin"), terms, st.get("m")))
        elif not neg:
            check("SH margin 1750 at both joins", row.get("margin") == 1750 and terms == "uj0 +1750, uj1 +1750]"
                  and st.get("m", {}).get("why") is None, (row.get("margin"), terms, st.get("m")))
        else:
            cons2 = dict(cons, **{"E x": {"rule": "E", "text": "bd_mux m req m.uj0/A3", "margin": 5},
                                  "E y": {"rule": "E", "text": "bd_mux m req m.uj1/A3", "margin": 5},
                                  "H s.ctl.u.u": {"rule": "H", "text": "", "margin": 5}})
            ok = CA._or_status(cons2, st).get("m")
            check("SH NEG ctl_req +4800 into uj1: -3910, OR fact refused", row.get("margin") == -3910
                  and "uj1 -3910" in terms and ok and "-3910" in ok, (row.get("margin"), terms, ok))
    # the positive design passes _or_status only with its E and H rows present
    cons2 = {"SH m": {"rule": "SH", "margin": 1750, "text": ""}}
    st = {"m": {"why": None, "sel": "s.ctl.u.u/O6"}}
    if hasattr(CA, "_or_status"):
        r1 = CA._or_status(cons2, st).get("m")
        cons2.update({"E x": {"rule": "E", "text": "bd_mux m req m.uj0/A3", "margin": 5}})
        r1b = CA._or_status(cons2, st).get("m")
        cons2.update({"E y": {"rule": "E", "text": "bd_mux m req m.uj1/A3", "margin": 5}})
        r2 = CA._or_status(cons2, st).get("m")
        cons2.update({"H s.ctl.u.u": {"rule": "H", "text": "", "margin": 5}})
        r3 = CA._or_status(cons2, st).get("m")
        check("SH _or_status needs E rows at both joins and the H row", r1 and "rule E" in r1 and r1b and "uj1" in r1b
              and r2 and "rule H" in r2 and r3 is None, (r1, r1b, r2, r3))


def chain():
    import race_find as RF
    L, p = "x.ulink_L", "x."
    for neg in (False, True):
        D = Design()
        g0 = L + ".rdly.chain.g[0].u"
        D.lut(g0, ("I0",))
        D.c(p + "ucond_br10_j.g2.u.u", "c2"); D.wire(g0 + "/O6", p + "ucond_br10_j.g2.u.u/I0")
        D.wire("o1.u/O6", p + "ucond_br10_j.g2.u.u/I1"); D.lut("o1.u", ("I0",))
        h10 = p + "ucond_br10.u$LUT6"
        D.lut(h10, ("I0", "I1"), kind="or2" if neg else "steer6")
        D.wire(p + "ucond_br10_j.g2.u.u/O6", h10 + "/I0"); D.wire("s10.u/O6", h10 + "/I1"); D.lut("s10.u", ("I0",))
        D.c(p + "ucond_br13_j.g2.u.u", "c2"); D.wire(h10 + "/O6", p + "ucond_br13_j.g2.u.u/I0")
        D.wire("o2.u/O6", p + "ucond_br13_j.g2.u.u/I1"); D.lut("o2.u", ("I0",))
        h13 = p + "ucond_br13.u$LUT6"
        D.lut(h13, ("I0", "I1"), kind="steer6")
        D.wire(p + "ucond_br13_j.g2.u.u/O6", h13 + "/I0"); D.wire("lat.u/O6", h13 + "/I1"); D.lut("lat.u", ("I0",))
        with tempfile.TemporaryDirectory() as d:
            sdf, jp, (edges, back, stops) = D.write(d)
            ic, io, fwd, w_io = {}, {}, {}, {}
            for s_, d_, w_ in D.arcs:
                if s_.rpartition("/")[0] != d_.rpartition("/")[0]:
                    ic.setdefault(d_, []).append(s_)
                    fwd.setdefault(s_, []).append((d_, float(w_)))
                else:
                    io.setdefault(s_.rpartition("/")[0], set()).add((s_.rpartition("/")[2], d_.rpartition("/")[2]))
                    w_io[(s_, d_)] = float(w_)
            if not hasattr(RF, "request_chain"):
                check("CHAIN %s" % ("NEG" if neg else "found"), False, "no request_chain")
                continue
            RF._WAITS.clear()
            got = RF.request_chain(jp, ic, io, fwd, w_io, L, h13, P("x/I1").split("/")[1], "O6")
        if neg:
            check("CHAIN NEG an OR for br10's half: no chain (skipped -> R!)", isinstance(got, str) and
                  "no waiting chain" in got, got)
        else:
            want = [g0 + "/O6", P(p + "ucond_br10_j.g2.u.u/I0"), p + "ucond_br10_j.g2.u.u/O6", P(h10 + "/I0"),
                    h10 + "/O6", P(p + "ucond_br13_j.g2.u.u/I0"), p + "ucond_br13_j.g2.u.u/O6", P(h13 + "/I0")]
            check("CHAIN found: L's line > br10 join > br10 half > br13 join > br13 req",
                  isinstance(got, tuple) and got[2] == want and got[0] == P(h13 + "/I0").split("/")[1], got)


def muxn():
    """MUXN (class D, iterative_sqrt u8: tighten.muxn_decode_sites on a decode split over LUTs).  A bdc_muxn3 whose
    sel[k] = AND2(ctl_req, sub_k), sub_k an index-only LUT (s == k over s0, s1): three sites, the request pin on the
    top LUT, the index pin its sub-decode's; NEG sub_0 = ~s1 (true at index 1 too, which sub_1 decodes): not one-hot,
    a note; NEG ctl_req read inside a sub-decode (sub_0 = ctl & ~s0 & ~s1, top = AND2(sub_0, s0 | 1)): refused."""
    import pathlib
    CTL, S0, S1 = 10, 11, 12
    Pm = "top.udut.umux9"

    def lut(init, phys, outnet):
        attrs = {"X_ORIG_PORT_%s" % pin: "I%d" % k for k, (pin, _) in phys.items()}
        attrs["X_ORIG_PORT_O6"] = "O"
        conns = {pin: [nt] for pin, nt in phys.values()}
        conns["O6"] = [outnet]
        dirs = {pin: "input" for pin in conns if pin != "O6"}
        dirs["O6"] = "output"
        return {"type": "SLICE_LUTX", "parameters": {"INIT": init}, "attributes": attrs, "connections": conns,
                "port_directions": dirs}

    def nl(sub0="0001", ctl_inside=False):
        cells = {}
        subs = (sub0, "0010", "0100")                       # I0 s0, I1 s1: rows 0 (~s0~s1), 1 (s0~s1), 2 (~s0 s1)
        for k in range(3):
            if ctl_inside and k == 0:
                cells["%s.$abc$s%d" % (Pm, k)] = lut("00010000", {0: ("A2", S0), 1: ("A3", S1), 2: ("A1", CTL)}, 90)
                cells["%s.$abc$t%d" % (Pm, k)] = lut("1000", {0: ("A5", 90), 1: ("A4", 91)}, 20)   # AND2(sub, x)
                cells[Pm + ".$abc$x"] = lut("1", {}, 91)
            else:
                cells["%s.$abc$s%d" % (Pm, k)] = lut(subs[k], {0: ("A4", S0), 1: ("A1", S1)}, 90 + k)
                cells["%s.$abc$t%d" % (Pm, k)] = lut("1000", {0: ("A2", 90 + k), 1: (("A5", "A3", "A6")[k], CTL)},
                                                       20 + k)
            b_pin = ("A2", "A5", "A1")[k]
            others = [p for p in ("A1", "A2", "A3", "A4", "A5") if p != b_pin]
            phys = {1: (b_pin, 20 + k), 0: (others[0], 30 + k), 2: (others[1], 40 + k), 3: (others[2], 50)}
            cells["%s.uj%d.u" % (Pm, k)] = lut("0" * 48 + "0000000011101000", phys, 40 + k)
            cells["%s.ua%d.u" % (Pm, k)] = lut("0" * 48 + "0000000011101000", {0: ("A1", 40 + k), 1: ("A2", 60)}, 70 + k)
        cells[Pm + ".uor"] = lut("10", {0: ("A5", 80)}, 81)
        return {"modules": {"top": {"cells": cells}}}
    for name, kw, want in (("split decode: 3 sites", {}, "sites"), ("NEG sub_0 = ~s1: not one-hot", {"sub0": "0101"},
                                                                     "one-hot"),
                           ("NEG ctl_req inside a sub-decode: refused", {"ctl_inside": True}, "not checked")):
        with tempfile.TemporaryDirectory() as d:
            j = pathlib.Path(d) / "x_routed.json"
            j.write_text(json.dumps(nl(**kw)))
            sites, notes = T.muxn_decode_sites(j)
        if want == "sites":
            got = [(c.rsplit(".", 1)[1], rp.split("/")[1], [x.split("/")[1] for x in sp]) for _, c, rp, sp in sites]
            check("MUXN " + name, notes == [] and got == [("$abc$t0", "A5", ["A2"]), ("$abc$t1", "A3", ["A2"]),
                                                          ("$abc$t2", "A6", ["A2"])], (got, notes))
        else:
            check("MUXN " + name, sites == [] and len(notes) == 1 and want in notes[0], (sites, notes))


def scut():
    """SCUT (class D, varshift u8: tighten.starts_reaching's start set).  A cone of 30000 LUT pins (a chain of 15000
    two-pin LUTs) behind one latch pin, one storage node at its far end: the default (exact) walk returns that node and
    leaves CUT alone; NEG an explicit limit of 20000 (the old default) stops short, returns no node and marks the pin CUT."""
    back = {"L/I0": {"x0/O6"}}
    for i in range(15000):
        back["x%d/O6" % i] = {"x%d/I0" % i}
        back["x%d/I0" % i] = {"x%d/O6" % (i + 1)} if i < 14999 else {"st/O6"}
    stops = {"st/O6"}
    T.CUT.discard("L/I0")
    got = T.starts_reaching(back, "L/I0", stops)
    check("SCUT exact start set through 30000 pins", got == {"st/O6"} and "L/I0" not in T.CUT, (sorted(got), "L/I0" in T.CUT))
    got = T.starts_reaching(back, "L/I0", stops, limit=20000)
    check("SCUT NEG limit 20000: cut, the pin marked", got == set() and "L/I0" in T.CUT, (sorted(got), "L/I0" in T.CUT))
    T.CUT.discard("L/I0")


tied()
muxn()
scut()
async_hops()
leg()
orfact()
sh()
chain()
print("cov34_test: %s" % ("PASS" if not FAILS else "FAIL (%d): %s" % (len(FAILS), "; ".join(FAILS))))
sys.exit(1 if FAILS else 0)
