#!/usr/bin/env python3
"""test_rule_f_polarity.py [TREE] [--neg blind|notap|nobinate|nomin|notwin] -- rule F's back walk by polarity
(tighten.shortest_to_pol, helper polf 2026-12-24) on constructed graphs.  TREE (the code under test) defaults to the
checkout this file sits in (research/data/signoff/polf/tests/ when committed).

Every expected value below is a sum of the arcs written in this file (not read from a run).  Pins: wires 100 ps, LUT
arcs 50 ps, one-sided taps 20 ps (wire) + 50 ps (arc), unless a case says otherwise.

The graph (ret_graph): the audited line's tail T falls; it reaches link n's C node (n.ctl.u.u, req pin A1); n's node
drives n.uack, a Muller ack-hold line (FASTRISE: OR elements g[1..3] with side taps from n's node, g[0] a LUT1); the
ack line's tail reaches link l's C node on its c_next pin A2, whose output S is the target (the line's input).
  rise-only tap path   T -> n(A1) 100+50 -> tap g[3] 20+50 -> l(A2) 100+50                       = 370
  full chain           T -> n(A1) 100+50 -> g[0] 100+50 -> g[1..3] 3 x (100+50) -> l(A2) 100+50   = 900
Case 1 (the finding, v341c part 3): n's node is positive unate in A1, l's negative in A2: T's FALL reaches n.uack as
  a FALL, which ripples through every element; S RISES.  t_back = 900 (shortest_to, polarity-blind: 370).
Case 2: n's node NEGATIVE in A1, l's POSITIVE in A2: the ack line now carries a RISE, which its tap does carry:
  t_back = 370 (the walk must not refuse a tap that carries the transition: never longer than silicon).
Case 3: n's node BINATE in A1 (not in the unate map: an XOR, a mux select), l positive in A2, and a slow direct
  arc T -> l(A3) 5000 + 50, negative unate (a fall of T raises S): either polarity may leave n, so the walk takes the
  min over both: the RISE takes the tap, 370.  Treating the binate hop as unate reads 5050: longer than silicon.
Case 4: a FASTFALL tap crossed on a RISE (a RAM port's usetup, if_loop_3's uco rows): T -> inverter (-) -> the input
  of a 3-element FASTFALL line (AND elements) whose tail drives S through a buffer (+).  The rise comes down the
  chain: 100+50 (inverter) + [100+50 (g0) + 2 x (100+50)] + 100+50 (buffer) = 750; the fall-only tap path is
  100+50 + 20+50 + 100+50 = 370.
Case 5: the same line crossed on a FALL (no inverter, buffer (+), target S FALLING): the tap carries it, 370.
Case 6: case 1 with g[2]'s TAP pin arc 30 (its chain pin 50): the element moves on its LAST input, so its arc on the
  chain-forced fall is read as the smaller of its live input arcs: 900 - 20 = 880.
Case 7: case 1 under the corner sign-off's twin (tighten.arc_later replaced: every arc at half): 450.
Case 8: arc_unateness() on a constructed routed netlist (permuted pins): AND (+, +), I0 & ~I1 (+ on I0's pin, - on
  I1's), XOR (no entry), a pin carrying two logical ports (no entry), majority / C-element (+ on all), no INIT (FF).
Case 9: audit_fastfall end to end: the 3-element FASTFALL line of test_fastfall_audit.drained_line (ripple 300,
  taps 10, arcs 10: t_flush 310, t_exit 20) whose return runs through a Muller ack line on its fall (wires 100, arcs
  10, taps 10): t_back = 110 + 110 + 2 x 110 + 110 = 550, margin 20 + 550 - 310 = +260 (guard 0); the blind walk
  (240: margin -50) would gate it.
--neg blind: shortest_to (no polarity); notap: every one-sided tap refused on both polarities; nobinate: an arc
missing from the unate map read as +1; nomin: the forced element read at its chain arc; notwin: the walk's arcs not
read through arc_later.  Each NEG must FAIL (exit 1)."""
import json, pathlib, sys, tempfile
from collections import defaultdict

args = [a for a in sys.argv[1:] if not a.startswith("--")]
neg = sys.argv[sys.argv.index("--neg") + 1] if "--neg" in sys.argv else None
if neg:
    args = [a for a in args if a != neg]
TREE = pathlib.Path(args[0]) if args else next(d for d in pathlib.Path(__file__).resolve().parents
                                                if (d / "cells/verify/tighten.py").exists())
sys.path.insert(0, str(TREE / "cells" / "verify"))
sys.argv = [sys.argv[0], "/nonexistent.sdf"]
import tighten as T                                                     # noqa: E402

T.req_guard = lambda p, t: 0
REAL = T.shortest_to_pol
REAL_LATER = T.arc_later


def mutant(edges, back, start, sr, target, tr, unate, limit=400000, sides=None):
    """the walk as a NEG mode breaks it"""
    if neg == "blind":
        return T.shortest_to(edges, start, target)
    if neg == "notap":
        both = T.fastfall_side_arcs(edges) | T.fastrise_side_arcs(edges)
        return REAL(edges, back, start, sr, target, tr, unate, limit, (both, both))
    if neg == "nobinate":
        class Plus(dict):
            def get(self, k, default=None):
                return dict.get(self, k, 1)
        return REAL(edges, back, start, sr, target, tr, Plus(unate), limit, sides)
    if neg == "nomin":                       # hide every forced element's tap pin from the element's input arcs
        taps = {d for _, d in T.fastfall_side_arcs(edges) | T.fastrise_side_arcs(edges)}
        back2 = {k: {p for p in v if p not in taps} for k, v in back.items()}
        return REAL(edges, back2, start, sr, target, tr, unate, limit, sides)
    if neg == "notwin":
        saved = T.arc_later
        T.arc_later = lambda s, d, w: w
        try:
            return REAL(edges, back, start, sr, target, tr, unate, limit, sides)
        finally:
            T.arc_later = saved
    return REAL(edges, back, start, sr, target, tr, unate, limit, sides)


if neg:
    T.shortest_to_pol = mutant


def back_of(edges):
    b = defaultdict(set)
    for s, lst in edges.items():
        for d, _ in lst:
            b[d].add(s)
    return b


TAIL = "x.rdly.chain.g[2].u/O6"
NC, LC = "n.ctl.u.u", "l.ctl.u.u"
S = LC + "/O6"


def ret_graph(tap_arc2=50):
    e = defaultdict(list)
    e[TAIL].append((NC + "/A1", 100))
    e[NC + "/A1"].append((NC + "/O6", 50))
    prev = NC + "/O6"
    for i in range(4):
        g = f"n.uack.chain.g[{i}].u"
        e[prev].append((g + "/A1", 100))
        e[g + "/A1"].append((g + "/O6", 50))
        if i > 0:
            e[NC + "/O6"].append((g + "/A2", 20))
            e[g + "/A2"].append((g + "/O6", tap_arc2 if i == 2 else 50))
        prev = g + "/O6"
    e[prev].append((LC + "/A2", 100))
    e[LC + "/A2"].append((S, 50))
    return e


def uack_unate(n_sign, l_sign):
    u = {}
    if n_sign:
        u[(NC + "/A1", NC + "/O6")] = n_sign
    if l_sign:
        u[(LC + "/A2", S)] = l_sign
    for i in range(4):
        g = f"n.uack.chain.g[{i}].u"
        u[(g + "/A1", g + "/O6")] = 1
        if i > 0:
            u[(g + "/A2", g + "/O6")] = 1
    return u


def walk(e, unate, start=TAIL, sr=False, target=S, tr=True):
    return T.shortest_to_pol(e, back_of(e), start, sr, target, tr, unate)


def ff_graph():
    """case 4/5: T -> inv (u.inv) -> FASTFALL line f.udly (3 elements, taps from u.inv) -> buffer -> S"""
    e = defaultdict(list)
    e[TAIL].append(("u.inv/A1", 100))
    e["u.inv/A1"].append(("u.inv/O6", 50))
    prev = "u.inv/O6"
    for i in range(3):
        g = f"f.udly.chain.g[{i}].u"
        e[prev].append((g + "/A1", 100))
        e[g + "/A1"].append((g + "/O6", 50))
        if i > 0:
            e["u.inv/O6"].append((g + "/A2", 20))
            e[g + "/A2"].append((g + "/O6", 50))
        prev = g + "/O6"
    e[prev].append(("u.buf/A1", 100))
    e["u.buf/A1"].append((S, 50))
    return e


def ff_unate(inv):
    u = {("u.inv/A1", "u.inv/O6"): -1 if inv else 1, ("u.buf/A1", S): 1}
    for i in range(3):
        g = f"f.udly.chain.g[{i}].u"
        u[(g + "/A1", g + "/O6")] = 1
        if i > 0:
            u[(g + "/A2", g + "/O6")] = 1
    return u


ok = True


def check(name, got, want):
    global ok
    good = got == want
    ok &= good
    print("%-62s %s (got %s, want %s)" % (name, "ok" if good else "FAIL", got, want))


e1 = ret_graph()
# structure sanity: n.uack is FASTRISE (a Muller link's ack-hold line: no n.ctl.ub), its taps rise-only
assert len(T.fastrise_side_arcs(e1)) == 3 and not T.fastfall_side_arcs(e1)
check("case 1: FALL through a FASTRISE ack line = full chain", walk(e1, uack_unate(1, -1)), 900)
check("case 1: (reference) polarity-blind shortest_to", T.shortest_to(e1, TAIL, S), 370)
check("case 2: RISE through it takes the rise-only tap", walk(e1, uack_unate(-1, 1)), 370)
e3 = ret_graph()
e3[TAIL].append((LC + "/A3", 5000))
e3[LC + "/A3"].append((S, 50))
u3 = uack_unate(None, 1)
u3[(LC + "/A3", S)] = -1
check("case 3: binate hop before the ack line: min over both", walk(e3, u3), 370)
e4 = ff_graph()
assert len(T.fastfall_side_arcs(e4)) == 2 and not T.fastrise_side_arcs(e4)
check("case 4: RISE through a FASTFALL line = full chain", walk(e4, ff_unate(True)), 750)
check("case 5: FALL through it takes the fall-only tap", walk(e4, ff_unate(False), tr=False), 370)
check("case 6: forced element read at its smallest input arc", walk(ret_graph(tap_arc2=30), uack_unate(1, -1)), 880)
T.arc_later = lambda s, d, w: w // 2
try:
    check("case 7: every arc through arc_later (the sign-off twin)", walk(e1, uack_unate(1, -1)), 450)
finally:
    T.arc_later = REAL_LATER

# case 8: arc_unateness on a constructed routed netlist
cells = {
    "a": {"type": "LUT2", "parameters": {"INIT": "1000"}, "attributes": {"X_ORIG_PORT_A3": "I0", "X_ORIG_PORT_A5": "I1"},
          "connections": {"A3": [1], "A5": [2], "O6": [3]}},
    "b": {"type": "LUT2", "parameters": {"INIT": "0010"}, "attributes": {"X_ORIG_PORT_A1": "I1", "X_ORIG_PORT_A2": "I0"},
          "connections": {"A1": [1], "A2": [2], "O6": [4]}},
    "c": {"type": "LUT2", "parameters": {"INIT": "0110"}, "attributes": {"X_ORIG_PORT_A1": "I0", "X_ORIG_PORT_A2": "I1"},
          "connections": {"A1": [1], "A2": [2], "O6": [5]}},
    "d": {"type": "LUT3", "parameters": {"INIT": "10000000"},
          "attributes": {"X_ORIG_PORT_A1": "I0 I1", "X_ORIG_PORT_A2": "I2"},
          "connections": {"A1": [1], "A2": [2], "O6": [6]}},
    "e": {"type": "LUT3", "parameters": {"INIT": "11101000"},
          "attributes": {"X_ORIG_PORT_A6": "I0", "X_ORIG_PORT_A4": "I1", "X_ORIG_PORT_A2": "I2"},
          "connections": {"A6": [1], "A4": [2], "A2": [3], "O6": [7]}},
    "f": {"type": "FDRE", "parameters": {}, "attributes": {}, "connections": {"C": [1], "D": [2], "Q": [8]}},
}
with tempfile.TemporaryDirectory() as td:
    sdf = pathlib.Path(td) / "x.sdf"
    (pathlib.Path(td) / "x_routed.json").write_text(json.dumps({"modules": {"top": {"cells": cells}}}))
    un = T.arc_unateness(sdf)
want8 = {("a/A3", "a/O6"): 1, ("a/A5", "a/O6"): 1, ("b/A2", "b/O6"): 1, ("b/A1", "b/O6"): -1,
         ("d/A2", "d/O6"): 1, ("e/A6", "e/O6"): 1, ("e/A4", "e/O6"): 1, ("e/A2", "e/O6"): 1}
check("case 8: arc_unateness (AND, I0&~I1, XOR, shared pin, maj, FF)", un, want8)

# case 9: audit_fastfall end to end
src = "l.ctl.u.u/O6"
e9 = defaultdict(list)
prev = src
for i in range(3):
    g = f"l.rdly.chain.g[{i}].u"
    e9[prev].append((g + "/I0", 10 if i == 0 else 300))
    e9[g + "/I0"].append((g + "/O6", 10))
    if i > 0:
        e9[src].append((g + "/I1", 10))
        e9[g + "/I1"].append((g + "/O6", 10))
    prev = g + "/O6"
tail9 = prev
e9[tail9].append(("m.ctl.u.u/A1", 100))
e9["m.ctl.u.u/A1"].append(("m.ctl.u.u/O6", 10))
p = "m.ctl.u.u/O6"
u9 = {("m.ctl.u.u/A1", "m.ctl.u.u/O6"): 1, ("l.ctl.u.u/A2", src): -1}
for i in range(3):
    g = f"m.uack.chain.g[{i}].u"
    e9[p].append((g + "/A1", 100))
    e9[g + "/A1"].append((g + "/O6", 10))
    u9[(g + "/A1", g + "/O6")] = 1
    if i > 0:
        e9["m.ctl.u.u/O6"].append((g + "/A2", 10))
        e9[g + "/A2"].append((g + "/O6", 10))
        u9[(g + "/A2", g + "/O6")] = 1
    p = g + "/O6"
e9[p].append(("l.ctl.u.u/A2", 100))
e9["l.ctl.u.u/A2"].append((src, 10))
b9 = back_of(e9)
rows = T.audit_fastfall(e9, b9, T.find_chains(e9), T.Timing(e9, {src, "m.ctl.u.u/O6"}), u9)
r9 = [r for r in rows if r[0] == "l.rdly"]
check("case 9: audit_fastfall row (t_flush, t_reuse, margin)",
      tuple(r9[0][2:4]) + (r9[0][5],) if r9 else None, (310, 570, 260))

print("RESULT %s%s" % ("PASS" if ok else "FAIL", " (NEG %s)" % neg if neg else ""))
sys.exit(0 if ok else 1)
