#!/usr/bin/env python3
"""ackcut_checks_test.py [TREE] -- corner_audit.ack_cut()'s route checks (formal A119 Q-DIV1d: S, H and the four this
test is for, J, X, R and A) on a synthetic divider (helper divack4, 2026-12-23).  Each NEG breaks exactly ONE check of
the POS design, and the cut must be refused; POS must be cut (one arc: the ack into uhold$LUT5).  Every expected value
below is hand arithmetic over the weights; none was copied from a run.

THE DESIGN (LUT IOPATH 100 ps, wire 200 ps unless said).  Link L = top.ulink_a: C node ctl.u.u (O6 -> its A3, the
storage loop), latch lat.odd.u (D = A1, G = A2, loop A3), enable wire C -> G 150, L's acknowledge uack.chain.g[0].u
(C -> uack 200) into BOTH halves of the divider's uhold on the shared pin A5 (one site, one net in the routed cells).
Divider top.udiv: join C-element ujoin.u.g2.u.u (O6 -> uhold$LUT5/A2 = joined, -> uhold$LUT6/A2, -> uor), request
line uor -> udly.chain.g[0] -> udly.chain.g[1] (the tail) -> L's C A1; datapath uhold$LUT5/O5 (= tp[0]) -> dtap[1] (A1, A2) ->
uz -> L's latch D.  uhold$LUT6/O6 (= the ack the senders see) -> sender top.ulink_s's C node A2; its O6 -> the join A1.
  R   d1 = LUT5 A5 -> O5 100 (MAX), d6 = LUT6 A5 -> O6 100, L = O6 -> sender C 200 + 100 -> join 200 + 100 -> LUT5/A2
      200 = 800, d0 = LUT5 A2 -> O5 100: margin 100 + 800 + 100 - 100 = +900.
  A   wire uz -> D 200, D -> Q 100; tail -> C 200 + 100 = 300, C -> G 150, G -> Q 100: bound 300 - 550 = -250, so
      rule A at top.udiv (given: +500) >= max(0, -250) passes.
  J   joined's sinks: LUT5/A2 (the cone's only entry), LUT6/A2 (a pin O6 ignores: no arc), uor (the request line,
      which ends in L's C node: storage).  X: O5 -> dtap -> uz -> L's latch D: one capture, a D pin of L.
NEGs (the cut must be refused, the reason naming the check):
  NEG-J    + joined -> uz/A2 (uz A2 -> O6 100): joined enters L's D cone at uz, not only through uhold.
  NEG-X    + dtap/O6 -> top.udiv.ff/D (an FDRE's D: no IOPATH): O5's cone has a capture outside L's latch.
  NEG-X2   + dtap/O6 -> another link's latch D (top.ulink_b.lat.odd.u/A1): a capture outside L's latch.
  NEG-R    LUT5 A5 -> O5 = 1100: margin 100 + 800 + 100 - 1100 = -100.
  NEG-RT   (twin, the sign-off's sides) LUT5 A5 -> O5 = 600 and every must-be-later arc at MIN = half its MAX: one SDF
           +400 (passes), twin 50 + 400 + 50 - 600 = -100 (refused).  A check reading d6 / L / d0 at MAX passes it.
  NEG-A0   rule A at top.udiv = -1.
  NEG-AN   no rule A row at top.udiv (fail closed).
  NEG-AB   wire uz -> D = 1000: bound 1100 - 550 = +550 > rule A +500.
  NEG-AT   (twin) wire uz -> D = 400, rule A +100: one SDF bound 500 - 550 = -50 (passes); twin 500 - 275 = +225 > 100.
  NEG-AP   + top.udiv.uq -> uor's second input and -> L's latch D: uq reaches the chain's head, so it is not one of rule
           A's peers (tighten.site_peers) and rule A says nothing about it: the bound cannot be formed.
  NEG-H    rule H at L = -1 (the check ack_cut() already had).
  NEG-EXC  tighten.downstream_of (read by the A check) raises: the check did not run -> refused (fail closed), the
           reason saying it raised.
  POS-T    the POS design under the twin (MIN = half): R 50 + 400 + 50 - 100 = +400, A bound 300 - 275 = +25 <= 500: cut.
Exit 0 iff every case passes.  On R1's divack_recut_noknob rebased without these checks, every NEG but NEG-H cuts
(FAIL), RT-1SDF / AT-1SDF / NEG-H pass and POS / POS-T fail on the note alone: 3 / 16 (divack4, 12-23)."""
import inspect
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
L_, U = "top.ulink_a", "top.udiv"
C = L_ + ".ctl.u.u"
LAT = L_ + ".lat.odd.u"
ACK = L_ + ".uack.chain.g[0].u"
H5, H6 = U + ".uhold$LUT5", U + ".uhold$LUT6"
J = U + ".ujoin.u.g2.u.u"
SND = "top.ulink_s.ctl.u.u"


def design(neg=None):
    E = defaultdict(list)

    def a(s, d, w):
        E[s].append((d, w))
    for cell in (C, SND, J):                 # C-elements: the storage loop O6 -> A3
        a(cell + "/A3", cell + "/O6", LUT)
        a(cell + "/O6", cell + "/A3", 50)
    a(C + "/A1", C + "/O6", LUT)
    a(SND + "/A2", SND + "/O6", LUT)
    a(J + "/A1", J + "/O6", LUT)
    a(LAT + "/A1", LAT + "/O6", LUT)         # latch: D, G, loop
    a(LAT + "/A2", LAT + "/O6", LUT)
    a(LAT + "/A3", LAT + "/O6", LUT)
    a(LAT + "/O6", LAT + "/A3", 50)
    a(C + "/O6", LAT + "/A2", 150)           # enable
    a(C + "/O6", ACK + "/A1", WIRE)
    a(ACK + "/A1", ACK + "/O6", LUT)
    a(ACK + "/O6", H5 + "/A5", WIRE)
    a(ACK + "/O6", H6 + "/A5", WIRE)
    a(H5 + "/A5", H5 + "/O5", {"R": 1100, "RT": 600}.get(neg, LUT))
    a(H5 + "/A2", H5 + "/O5", LUT)
    a(H6 + "/A5", H6 + "/O6", LUT)
    a(H6 + "/O6", SND + "/A2", WIRE)
    a(SND + "/O6", J + "/A1", WIRE)
    a(J + "/O6", H5 + "/A2", WIRE)
    a(J + "/O6", H6 + "/A2", WIRE)           # a pin O6's function ignores: no IOPATH, a dead end
    a(J + "/O6", U + ".uor/A1", WIRE)
    a(U + ".uor/A1", U + ".uor/O6", LUT)
    a(U + ".uor/O6", U + ".udly.chain.g[0].u/A1", WIRE)
    a(U + ".udly.chain.g[0].u/A1", U + ".udly.chain.g[0].u/O6", LUT)
    a(U + ".udly.chain.g[0].u/O6", U + ".udly.chain.g[1].u/A1", WIRE)
    a(U + ".udly.chain.g[1].u/A1", U + ".udly.chain.g[1].u/O6", LUT)
    a(U + ".udly.chain.g[1].u/O6", C + "/A1", WIRE)
    a(H5 + "/O5", U + ".dtap[1].u/A1", WIRE)
    a(H5 + "/O5", U + ".dtap[1].u/A2", WIRE)
    a(U + ".dtap[1].u/A1", U + ".dtap[1].u/O6", LUT)
    a(U + ".dtap[1].u/A2", U + ".dtap[1].u/O6", LUT)
    a(U + ".dtap[1].u/O6", U + ".uz/A1", WIRE)
    a(U + ".uz/A1", U + ".uz/O6", LUT)
    a(U + ".uz/O6", LAT + "/A1", {"AB": 1000, "AT": 400}.get(neg, WIRE))
    if neg == "AP":
        a(U + ".uq/A1", U + ".uq/O6", LUT)
        a(U + ".uq/O6", U + ".uor/A2", WIRE)
        a(U + ".uor/A2", U + ".uor/O6", LUT)
        a(U + ".uq/O6", LAT + "/A1", WIRE)
    if neg == "J":
        a(J + "/O6", U + ".uz/A2", WIRE)
        a(U + ".uz/A2", U + ".uz/O6", LUT)
    if neg == "X":
        a(U + ".dtap[1].u/O6", U + ".ff/D", WIRE)
    if neg == "X2":
        lb = "top.ulink_b.lat.odd.u"
        a(U + ".dtap[1].u/O6", lb + "/A1", WIRE)
        a(lb + "/A1", lb + "/O6", LUT)
        a(lb + "/A3", lb + "/O6", LUT)
        a(lb + "/O6", lb + "/A3", 50)
    edges = dict(E)
    stops = T.storage_nodes(edges)
    back = defaultdict(set)
    for s, lst in edges.items():
        for d, _ in lst:
            back[d].add(s)
    return edges, back, stops


JCELLS = {H5: {"attributes": {"NEXTPNR_BEL": "SLICE_X2Y3/B5LUT"}, "connections": {"A5": [7], "A2": [9]}},
          H6: {"attributes": {"NEXTPNR_BEL": "SLICE_X2Y3/B6LUT"}, "connections": {"A5": [7], "A2": [9]}}}
CTYPES = {U + ".ff": "FDRE"}


def run(neg=None, twin=False, arows=None, hrows=None):
    edges, back, stops = design(neg)
    if hasattr(CA, "_CTYPES"):
        CA._CTYPES[0] = dict(CTYPES, **{T.pin_split(p)[0]: "SLICE_LUTX" for p in back if T.pin_split(p)[0] != U + ".ff"})
    o_al, o_st, o_sp = T.arc_later, T.shortest_to, T.downstream_of
    if twin:                                  # the sign-off's twin: a must-be-later term at MIN = half of MAX
        half = {s: [(d, w // 2) for d, w in lst] for s, lst in edges.items()}
        T.arc_later = lambda s_, d_, w_: w_ // 2
        T.shortest_to = lambda e_, a_, b_, limit=200000: o_st(half, a_, b_, limit)
    if neg == "EXC":
        def boom(*a, **k):
            raise RuntimeError("injected")
        T.downstream_of = boom
    try:
        hr = {L_: 300} if hrows is None else hrows
        ar = {U: 500} if arows is None else arows
        kw = {"arows": ar} if "arows" in inspect.signature(CA.ack_cut).parameters else {}
        return CA.ack_cut(T, edges, back, stops, L_, C + "/O6", hr, JCELLS, **kw)
    finally:
        T.arc_later, T.shortest_to, T.downstream_of = o_al, o_st, o_sp


CASES = [  # name, kwargs, expect cut?, a word the refusal must contain
    ("POS", {}, True, None),
    ("POS-T", {"twin": True}, True, None),
    ("NEG-J", {"neg": "J"}, False, "J at"),
    ("NEG-X", {"neg": "X"}, False, "X at"),
    ("NEG-X2", {"neg": "X2"}, False, "X at"),
    ("NEG-R", {"neg": "R"}, False, "R at"),
    ("NEG-RT", {"neg": "RT", "twin": True}, False, "R at"),
    ("RT-1SDF", {"neg": "RT"}, True, None),
    ("NEG-A0", {"arows": {U: -1}}, False, "A at"),
    ("NEG-AN", {"arows": {}}, False, "A at"),
    ("NEG-AB", {"neg": "AB"}, False, "A at"),
    ("NEG-AT", {"neg": "AT", "arows": {U: 100}, "twin": True}, False, "A at"),
    ("NEG-AP", {"neg": "AP"}, False, "peers"),
    ("AT-1SDF", {"neg": "AT", "arows": {U: 100}}, True, None),
    ("NEG-H", {"hrows": {L_: -1}}, False, "rule H"),
    ("NEG-EXC", {"neg": "EXC"}, False, "raised"),
]


def main():
    bad = 0
    for name, kw, want, word in CASES:
        cut, why = run(**kw)
        if want:
            ok = bool(cut) and cut == frozenset({(ACK + "/O6", H5 + "/A5")})
            if ok and name.startswith("POS"):
                exp = "R margin %d" % (900 if name == "POS" else 400)
                ok = exp in why
                why += "  [expect %s]" % exp
        else:
            ok = not cut and word in (why or "")
        bad += not ok
        print("%-8s %-4s %s: %s" % (name, "PASS" if ok else "FAIL", "cut" if cut else "refused", why))
    print("TEST %s (%d / %d)" % ("PASS" if not bad else "FAIL", len(CASES) - bad, len(CASES)))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
