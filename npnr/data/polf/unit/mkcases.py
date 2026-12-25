#!/usr/bin/env python3
"""mkcases.py OUTDIR POLF_TEST -- npnr-polf's unit cases: constructed designs (a corner-format SDF and a routed JSON beside
it) for rule F's polarity walk (shortest_to_pol: research's tests/test_rule_f_polarity.py cases 1-8, rebuilt as SDF),
rule F end to end (a FASTFALL line whose way back crosses a Muller ack line on its fall), rule F' (formal A124
condition 1: a FASTRISE line filled before its input falls; a failing case, a no-path case, a two-net case) and A124's
elem_arc (an O5 half with two input arcs of different value).  Every expected value is a sum of the arcs written here,
not a value read from a run.  Runs POLF_TEST on each and prints ok / FAIL per check; exit 1 if any check fails.

Units: wires 100 ps, LUT arcs 50 ps, one-sided taps 20 ps (wire) + 50 ps (arc), unless a case says otherwise."""
import json, pathlib, subprocess, sys

OUT = pathlib.Path(sys.argv[1])
BIN = sys.argv[2]


def esc(n):
    return n.replace("[", "\\[").replace("]", "\\]").replace("$", "\\$")


class D:
    """A design: cells {name: (type, init, {phys: logical}, {(in, out): w})} and wires [(src pin, dst pin, w)]."""

    def __init__(self):
        self.cells, self.wires = {}, []

    def lut(self, name, init, ports, arcs, out="O6", typ="SLICE_LUTX"):
        """ports {phys pin: logical "I<k>"}; arcs {phys pin: w} into `out`"""
        self.cells[name] = (typ, init, dict(ports), {(p, out): w for p, w in arcs.items()})
        return self

    def wire(self, s, d, w=100):
        self.wires.append((s, d, w))
        return self

    def write(self, d):
        d.mkdir(parents=True, exist_ok=True)
        L = ['(DELAYFILE', '  (SDFVERSION "3.0")', '  (DESIGN "top")', '  (VENDOR "polf unit")', '  (DIVIDER /)',
             '  (TIMESCALE 1ps)', '  (CELL', '    (CELLTYPE "top")', '    (INSTANCE )', '    (DELAY', '      (ABSOLUTE']
        for s, t, w in self.wires:
            si, sp = s.rsplit("/", 1)
            ti, tp = t.rsplit("/", 1)
            L.append('        (INTERCONNECT %s/%s %s/%s (%d:%d:%d) (%d:%d:%d))' % (esc(si), sp, esc(ti), tp, w, w, w, w, w, w))
        L += ['      )', '    )', '    )']
        for n, (typ, init, ports, arcs) in self.cells.items():
            L += ['  (CELL', '    (CELLTYPE "%s")' % typ, '    (INSTANCE %s)' % esc(n), '    (DELAY', '      (ABSOLUTE']
            for (i, o), w in arcs.items():
                L.append('        (IOPATH %s %s (%d:%d:%d) (%d:%d:%d))' % (i, o, w, w, w, w, w, w))
            L += ['      )', '    )', '    )']
        L.append(')')
        (d / "d.sdf").write_text("\n".join(L) + "\n")
        cells = {}
        for k, (n, (typ, init, ports, arcs)) in enumerate(self.cells.items()):
            conns = {}
            for (i, o) in arcs:
                conns.setdefault(i, [10 + k])
                conns.setdefault(o, [1000 + k])
            c = {"type": typ, "parameters": {}, "attributes": {}, "connections": conns}
            if init is not None:
                c["parameters"]["INIT"] = init
            for p, lg in ports.items():
                c["attributes"]["X_ORIG_PORT_" + p] = lg
            cells[n] = c
        (d / "d_routed.json").write_text(json.dumps({"modules": {"top": {"attributes": {"top": 1}, "cells": cells}}}))
        return d


BUF, INV, OR2, AND2, XOR2 = "10", "01", "1110", "1000", "0110"


def ret_graph(n_init="10", l_init="01", n_ports=None, l_ports=None, g2_tap=50, direct=False):
    """research's ret_graph: T falls; T -> n's C node (A1) -> n.uack, a Muller ack-hold line (FASTRISE: g[0] a LUT1,
    g[1..3] OR with side taps from n's node) -> l's C node on A2, whose output S is the target."""
    d = D()
    d.lut("t.u", BUF, {"A1": "I0"}, {"A1": 50})
    d.lut("n.ctl.u.u", n_init, n_ports or {"A1": "I0"}, {p: 50 for p in (n_ports or {"A1": "I0"})})
    d.lut("n.uack.chain.g[0].u", BUF, {"A1": "I0"}, {"A1": 50})
    for i in (1, 2, 3):
        d.lut("n.uack.chain.g[%d].u" % i, OR2, {"A1": "I0", "A2": "I1"}, {"A1": 50, "A2": g2_tap if i == 2 else 50})
    d.lut("l.ctl.u.u", l_init, l_ports or {"A2": "I0"}, {p: 50 for p in (l_ports or {"A2": "I0"})})
    d.wire("t.u/O6", "n.ctl.u.u/A1").wire("n.ctl.u.u/O6", "n.uack.chain.g[0].u/A1")
    for i in (1, 2, 3):
        d.wire("n.uack.chain.g[%d].u/O6" % (i - 1), "n.uack.chain.g[%d].u/A1" % i)
        d.wire("n.ctl.u.u/O6", "n.uack.chain.g[%d].u/A2" % i, 20)
    d.wire("n.uack.chain.g[3].u/O6", "l.ctl.u.u/A2")
    if direct:
        d.wire("t.u/O6", "l.ctl.u.u/A3", 5000)
    return d


def ff_line(inverter=True):
    """research case 4 / 5: T -> inverter (or buffer) -> a 3-element FASTFALL line (AND elements, taps from the
    inverter) whose tail drives S through a buffer"""
    d = D()
    d.lut("t.u", BUF, {"A1": "I0"}, {"A1": 50})
    d.lut("inv.u", INV if inverter else BUF, {"A1": "I0"}, {"A1": 50})
    d.lut("m.udly.chain.g[0].u", BUF, {"A1": "I0"}, {"A1": 50})
    for i in (1, 2):
        d.lut("m.udly.chain.g[%d].u" % i, AND2, {"A1": "I0", "A2": "I1"}, {"A1": 50, "A2": 50})
    d.lut("buf.u", BUF, {"A1": "I0"}, {"A1": 50})
    d.wire("t.u/O6", "inv.u/A1").wire("inv.u/O6", "m.udly.chain.g[0].u/A1")
    for i in (1, 2):
        d.wire("m.udly.chain.g[%d].u/O6" % (i - 1), "m.udly.chain.g[%d].u/A1" % i)
        d.wire("inv.u/O6", "m.udly.chain.g[%d].u/A2" % i, 20)
    d.wire("m.udly.chain.g[2].u/O6", "buf.u/A1")
    return d


def fprime(chain_w=100, ret=True, two_nets=False):
    """rule F': lk.uack (FASTRISE: g[0] a LUT1 from the C node, g[1..2] OR with taps 20 from it); src = lk.ctl.u.u/O6,
    a storage node (its own A3 fed back, 10); the tail returns through an inverter to the C node's A1 (positive)"""
    d = D()
    d.lut("lk.ctl.u.u", AND2, {"A1": "I0", "A3": "I1"}, {"A1": 50, "A3": 50})
    d.lut("lk.uack.chain.g[0].u", BUF, {"A1": "I0"}, {"A1": 50})
    for i in (1, 2):
        d.lut("lk.uack.chain.g[%d].u" % i, OR2, {"A1": "I0", "A2": "I1"}, {"A1": 50, "A2": 50})
    d.lut("inv.u", INV, {"A1": "I0"}, {"A1": 50})
    d.wire("lk.ctl.u.u/O6", "lk.ctl.u.u/A3", 10).wire("lk.ctl.u.u/O6", "lk.uack.chain.g[0].u/A1")
    for i in (1, 2):
        d.wire("lk.uack.chain.g[%d].u/O6" % (i - 1), "lk.uack.chain.g[%d].u/A1" % i, chain_w)
    d.wire("lk.ctl.u.u/O6", "lk.uack.chain.g[1].u/A2", 20)
    if two_nets:
        d.lut("t2.u", BUF, {"A1": "I0"}, {"A1": 50})
        d.wire("t2.u/O6", "lk.uack.chain.g[2].u/A2", 20)
    else:
        d.wire("lk.ctl.u.u/O6", "lk.uack.chain.g[2].u/A2", 20)
    d.wire("lk.uack.chain.g[2].u/O6", "inv.u/A1")
    if ret:
        d.wire("inv.u/O6", "lk.ctl.u.u/A1")
    return d


def f_end():
    """rule F end to end: c.udly (FASTFALL: g[0] a LUT1 from src c.ctl.u.u/O6, wire 10 arc 10; g[1..2] AND, chain
    wires 390, taps 10 + 10, arcs 10); its tail returns through k's C node (A1, +) and k.uack (a Muller ack line,
    FASTRISE: wires 100, arcs 10, taps 10 + 10) on its FALL, then an inverter to c's node A1 (+): src RISES."""
    d = D()
    d.lut("c.ctl.u.u", AND2, {"A1": "I0", "A3": "I1"}, {"A1": 10, "A3": 10})
    d.lut("c.udly.chain.g[0].u", BUF, {"A1": "I0"}, {"A1": 10})
    for i in (1, 2):
        d.lut("c.udly.chain.g[%d].u" % i, AND2, {"A1": "I0", "A2": "I1"}, {"A1": 10, "A2": 10})
    d.lut("k.ctl.u.u", BUF, {"A1": "I0"}, {"A1": 10})
    d.lut("k.uack.chain.g[0].u", BUF, {"A1": "I0"}, {"A1": 10})
    for i in (1, 2):
        d.lut("k.uack.chain.g[%d].u" % i, OR2, {"A1": "I0", "A2": "I1"}, {"A1": 10, "A2": 10})
    d.lut("inv.u", INV, {"A1": "I0"}, {"A1": 10})
    d.wire("c.ctl.u.u/O6", "c.ctl.u.u/A3", 10).wire("c.ctl.u.u/O6", "c.udly.chain.g[0].u/A1", 10)
    for i in (1, 2):
        d.wire("c.udly.chain.g[%d].u/O6" % (i - 1), "c.udly.chain.g[%d].u/A1" % i, 390)
        d.wire("c.ctl.u.u/O6", "c.udly.chain.g[%d].u/A2" % i, 10)
    d.wire("c.udly.chain.g[2].u/O6", "k.ctl.u.u/A1").wire("k.ctl.u.u/O6", "k.uack.chain.g[0].u/A1")
    for i in (1, 2):
        d.wire("k.uack.chain.g[%d].u/O6" % (i - 1), "k.uack.chain.g[%d].u/A1" % i)
        d.wire("k.ctl.u.u/O6", "k.uack.chain.g[%d].u/A2" % i, 10)
    d.wire("k.uack.chain.g[2].u/O6", "inv.u/A1").wire("inv.u/O6", "c.ctl.u.u/A1")
    return d


def o5(typ="SLICE_LUTX"):
    """A124 condition 2: x.u's O5 half reads A1 at 80 and A2 at 50 (A2 undriven); T -> x.u/A1 -> x.u/O5 -> y.u"""
    d = D()
    d.lut("t.u", BUF, {"A1": "I0"}, {"A1": 50})
    d.lut("x.u", AND2 if typ == "SLICE_LUTX" else None, {"A1": "I0", "A2": "I1"} if typ == "SLICE_LUTX" else {},
          {"A1": 80, "A2": 50}, out="O5", typ=typ)
    d.lut("y.u", BUF, {"A1": "I0"}, {"A1": 50})
    d.wire("t.u/O6", "x.u/A1").wire("x.u/O5", "y.u/A1")
    return d


def unate_cells():
    """research case 8: arc_unateness on permuted pins"""
    d = D()
    d.lut("a", AND2, {"A3": "I0", "A5": "I1"}, {"A3": 50, "A5": 50})
    d.lut("b", "0010", {"A2": "I0", "A1": "I1"}, {"A2": 50, "A1": 50})          # I0 & ~I1
    d.lut("c", XOR2, {"A1": "I0", "A2": "I1"}, {"A1": 50, "A2": 50})
    d.lut("d", AND2, {"A2": "I0", "A4": "I1 I2"}, {"A2": 50, "A4": 50})         # A4 records two ports: no entry
    d.lut("e", "11101000", {"A2": "I0", "A4": "I1", "A6": "I2"}, {"A2": 50, "A4": 50, "A6": 50})   # majority
    d.lut("f", None, {}, {"D": 50}, out="Q", typ="SLICE_FFX")
    for n, p in (("a", "A3"), ("a", "A5"), ("b", "A1"), ("b", "A2"), ("c", "A1"), ("c", "A2"), ("d", "A2"), ("d", "A4"),
                 ("e", "A2"), ("e", "A4"), ("e", "A6"), ("f", "D")):
        d.wire("src.u/O6", "%s/%s" % (n, p))
    d.lut("src.u", BUF, {"A1": "I0"}, {"A1": 50})
    return d


fails = 0


def run(case, d, args, want, what):
    global fails
    p = d.write(OUT / case)
    r = subprocess.run([BIN] + [args[0], str(p / "d.sdf"), str(p / "d_routed.json")] + args[1:], capture_output=True,
                       text=True)
    got = r.stdout.strip()
    ok = r.returncode == 0 and (want(got) if callable(want) else got == want)
    if not ok:
        fails += 1
    print("%-58s %s  (got %s)" % (case + ": " + what, "ok" if ok else "FAIL", (got or r.stderr.strip())[:300].replace("\n", " | ")))
    return got


T, S = "t.u/O6", "l.ctl.u.u/O6"
# research test_rule_f_polarity.py cases 1-7 (the walk)
run("c1", ret_graph(), ["walk", T, "fall", S, "rise"], "walk 900", "case 1 FASTRISE line crossed on its fall = 900")
run("c1", ret_graph(), ["walk", T, "fall", S, "rise", "--blind"], "walk 370", "case 1 blind walk (npnr-m13) = 370")
run("c1", ret_graph(), ["walk", T, "fall", S, "rise", "--no-elem-arc"], "walk 900", "case 1 without elem_arc = 900")
run("c2", ret_graph(n_init=INV, l_init=BUF), ["walk", T, "fall", S, "rise"], "walk 370", "case 2 the tap carries the rise = 370")
run("c3", ret_graph(n_init=XOR2, n_ports={"A1": "I0", "A3": "I1"}, l_init="0010", l_ports={"A2": "I0", "A3": "I1"},
                    direct=True), ["walk", T, "fall", S, "rise"], "walk 370", "case 3 binate n: both polarities = 370")
run("c4", ff_line(True), ["walk", T, "fall", "buf.u/O6", "rise"], "walk 750", "case 4 FASTFALL line crossed on a rise = 750")
run("c5", ff_line(False), ["walk", T, "fall", "buf.u/O6", "fall"], "walk 370", "case 5 the same line on a fall = 370")
run("c6", ret_graph(g2_tap=30), ["walk", T, "fall", S, "rise"], "walk 880", "case 6 forced element at its min arc = 880")
run("c6", ret_graph(g2_tap=30), ["walk", T, "fall", S, "rise", "--no-elem-arc"], "walk 880",
    "case 6 the same without elem_arc (forced rule) = 880")
run("c1", ret_graph(), ["walk", T, "fall", S, "rise", "--half"], "walk 450", "case 7 every arc at half (twin) = 450")
# research case 8 (arc_unateness)
want8 = {"unate a/A3 -> a/O6 +1", "unate a/A5 -> a/O6 +1", "unate b/A2 -> b/O6 +1", "unate b/A1 -> b/O6 -1",
         "unate d/A2 -> d/O6 +1", "unate e/A2 -> e/O6 +1", "unate e/A4 -> e/O6 +1", "unate e/A6 -> e/O6 +1"}
run("c8", unate_cells(), ["unate"], lambda g: {l for l in g.splitlines() if l.startswith("unate") and "src.u" not in l} == want8,
    "case 8 arc_unateness (AND, I0&~I1, XOR, shared pin, maj, FF)")
# rule F end to end (research case 9's shape): t_flush 400, t_exit 20; t_back 660 by polarity (margin +280), 350 blind
# (margin -30); and k.uack's F' row: t_fill 200, t_exit 20, t_back 350: margin +170
run("f9", f_end(), ["rows"], lambda g: "F c.udly margin 280 " in g and "F' k.uack margin 170 " in g,
    "F row by polarity +280; F' row of the ack line +170")
run("f9", f_end(), ["rows", "--no-polf"], lambda g: "F c.udly margin -30 " in g, "F row blind (npnr-m13) -30")
# rule F' (A124 condition 1)
run("p1", fprime(), ["rows"], lambda g: "F' lk.uack margin 140 " in g, "F' filled in time: 70 + 300 - 230 = +140")
run("p2", fprime(chain_w=1000), ["rows"], lambda g: "F' lk.uack margin -760 " in g,
    "F' input falls before the fill: 370 - 1130 = -760 (FAILS)")
run("p3", fprime(ret=False), ["rows"], lambda g: "vacuous F' F'? lk.uack" in g and "F' lk.uack margin" not in g,
    "F' no path back (exhaustive): vacuous, no row")
run("p4", fprime(two_nets=True), ["rows"], lambda g: "gap F' F'? lk.uack | side taps from 2 nets" in g,
    "F' taps from 2 nets: a gap (fails closed)")
# A124 condition 2 (elem_arc on LUT hops)
run("e1", o5(), ["walk", T, "rise", "y.u/O6", "rise"], "walk 300", "elem_arc: the O5 hop at its smaller arc (50) = 300")
run("e1", o5(), ["walk", T, "rise", "y.u/O6", "rise", "--no-elem-arc"], "walk 330", "without elem_arc: its own arc (80) = 330")
run("e2", o5("CARRY4"), ["walk", T, "rise", "y.u/O6", "rise"], "walk 330", "a non-LUT cell keeps its own arc = 330")
print("RESULT", "PASS" if fails == 0 else "FAIL (%d)" % fails)
sys.exit(1 if fails else 0)
