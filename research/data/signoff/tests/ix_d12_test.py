#!/usr/bin/env python3
"""ix_d12_test.py [TREE] -- row Ix's data leg takes ack_cut()'s cut (formal A119 D12, `cut_q_label`; helper divack4,
2026-12-23): corner_audit.rule_i_cross(cuts=...) on ix_onedge_test.py's RIGHT design (10-stage gated line; its close
5350 ps, data 3600 ps, guard 720, margin +1030: that file's docstring) plus an acknowledge branch from u's C node into
u's own latch D, the shape of the divider's ack -> uhold -> tap chain -> u's latch: u.ctl.u.u/O6 -> uk 200 + 100, then
20 LUT1s (200 + 100 each) and 200 into u's latch D: u's latch output at 6500 + 100 = 6600 instead of its enable's 250.
Hand arithmetic (LUT 100, wire 200, D arc 100, loop wire 50, guard 0.2 x data):
  BRANCH   no cuts: data 6600 + 10 x 300 + 200 + 100 + 50 = 9950, guard 1990, close 5350: margin -6590.
  CUT      cuts {u's C node: (the arc u -> uk, note)}: the data leg walks without it: data 3600, margin +1030, the note
           saying "data leg: the ack cut at u.ctl.u.u/O6".
  REFUSED  cuts {u's C node: (None, why)} (ack_cut refused): as BRANCH, -6590, no such note.
  OTHER    a cut at another C node (v's): as BRANCH.
Exit 0 iff all four hold.  A tree without D12 (no `cuts` argument) FAILS (CUT cannot be taken)."""
import inspect
import os
import sys

TREE = sys.argv[1] if len(sys.argv) > 1 else os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                           "../../../.."))
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.argv = [sys.argv[0], TREE]
import ix_onedge_test as IX   # noqa: E402  (imports TREE's tighten / corner_audit)
T, CA = IX.T, IX.CA

U = "u.ctl.u.u/O6"


def run(cuts="absent"):
    edges, back, stops, rj = IX.design(10)
    first = IX.P("uk.u/I0")

    def a(s, d, w):
        edges[s].append((d, w))
        back[d].add(s)
    a(U, first, IX.WIRE)
    a(first, "uk.u/O6", IX.LUT)
    prev = "uk.u/O6"
    for j in range(20):
        i0 = IX.P("ak%d.u/I0" % j)
        a(prev, i0, IX.WIRE)
        a(i0, "ak%d.u/O6" % j, IX.LUT)
        prev = "ak%d.u/O6" % j
    a(prev, IX.P("u.lat.pair[0].u$LUT5/I0"), IX.WIRE)
    stops = T.storage_nodes(edges)
    timing = T.Timing(edges, stops)
    ctl = "w.ctl.u.u/O6"
    en = {p for p, _ in T.latch_enables(edges, ctl)}
    d_pins = T.latch_data_pins(back, {T.pin_split(p)[0] for p in en}, en)
    ks = {s for dp in d_pins for s in T.starts_reaching(back, dp, stops) if s in stops}
    lat_ctl = {}
    for c in stops:
        for p, _ in T.latch_enables(edges, c):
            lat_ctl.setdefault(T.pin_split(p)[0], c)
    import json
    import tempfile
    with tempfile.TemporaryDirectory(prefix="ixd") as td:
        jp = os.path.join(td, "soak_routed.json")
        with open(jp, "w") as fh:
            json.dump(rj, fh)
        waits = CA._waiting_pins(T, jp)
    kw = {"waits": waits}
    if cuts != "absent":
        if "cuts" not in inspect.signature(CA.rule_i_cross).parameters:
            return "no cuts argument (a tree without D12)"
        kw["cuts"] = {"cut": {U: (frozenset({(U, first)}), "cut 1 arc")},
                      "refused": {U: (None, "refused: A at x")},
                      "other": {"v.ctl.u.u/O6": (frozenset({(U, first)}), "cut 1 arc")}}[cuts]
    return CA.rule_i_cross(T, timing, edges, stops, ctl, d_pins, ks, lat_ctl, **kw)


def main():
    T.SLACK = 0
    bad = 0
    for name, cuts, margin, data, cutnote in (("BRANCH", "absent", -6590, 9950, False),
                                              ("CUT", "cut", 1030, 3600, True),
                                              ("REFUSED", "refused", -6590, 9950, False),
                                              ("OTHER", "other", -6590, 9950, False)):
        r = run(cuts)
        ok = isinstance(r, tuple) and r[0] == margin and r[3] == data and r[2] == 5350 and r[4] == U and \
            (("data leg: the ack cut at %s" % U) in r[5]) == cutnote
        bad += not ok
        print("%-8s %s: %s" % (name, "PASS" if ok else "FAIL", IX.show(r) if isinstance(r, tuple) else r))
    print("TEST %s" % ("PASS" if not bad else "FAIL"))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
