#!/usr/bin/env python3
"""s_unit_test.py TREE -- rule S's arithmetic (research/tools/station_row.py) on a hand-built station graph whose every
arc is written below, against the margin worked out by hand from the row's definition (station_row.py's docstring;
research/data/signoff/README.md "Designs, not implemented"), not from a run.

The graph: a load station u.ld (udone, ucapen, capture latch ucap) on one RAM (u.mem.umem0: clock buffer, 2-link uco
line), feeding a Muller link u.L (controller u.L.ctl.u.u, latch u.L.lat.odd.u). Rule C's best is given as tighten
prints it (3000 ps). T_CO 2454; guard max(10 % of the data leg after DOADO, 50).
Hand arithmetic (ps):
  t_done   = best 3000 + tail -> udone/I0 300 + udone arc 120                          = 3420
  capture  close = t_done + done -> ucapen 200 + ucapen 110 + -> ucap EN 150 + EN arc 130 = 4010
           data  = T_CO 2454 + DO -> ucap D 400 + D arc 140 + loop 60                  = 3054, guard 60   -> cap +896
  L's node rises at t_done + done -> ctl 250 + ctl arc 115                             = 3785
  L open   enable at Q = 3785 + ctl -> L EN 170 + EN -> Q 125                          = 4080
           data at Q   = 2454 + 400 + 140 (ucap D -> Q) + Q -> L D 500 + D -> Q 145    = 3639, guard 118  -> L-open +323
  L close  = 3785 + [ctl -> uhold 310 -> ujoin 390 -> udone 300 = 1000] + [done falls -> ctl 365] + 170 + 125 = 5445
           data = 3639 + loop 55                                                       = 3694, guard 124  -> L-close +1627
  row S u.L.ctl.u.u = min(896, 323, 1627) = +323, bound by L's open (the latch-OPEN contract).
Checks: (1) the row and its three terms as above; (2) NEG-a: the DO -> ucap D wire +1000 ps -> cap 4010 - 4054 - 160
= -204, L-open 4080 - 4639 - 218 = -777, L-close 5445 - 4694 - 224 = +527: the row reads -777; (3) NEG-b: the rule C
row missing from tighten's log -> no row, status "no" naming the missing rule C row (fail closed); (4) L as a
bd_link_dc (worked at the check).
Exit 0 iff all four hold."""
import os, sys
tree = sys.argv[1]
sys.argv = [sys.argv[0]]
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.path.insert(0, os.path.join(tree, "research", "tools"))
import tighten as T                                         # noqa: E402
try:
    import station_row                                      # noqa: E402
except ImportError as e:
    print("FAIL: no rule S (%s)" % e)
    sys.exit(1)

ARCS = [
    ("u.mem.umem0.ubuf/O", "u.mem.umem0.uram/CLKARDCLK", 100),
    ("u.mem.umem0.ubuf/O", "u.mem.umem0.uco.chain.g[0].u/I0", 50),
    ("u.mem.umem0.uco.chain.g[0].u/I0", "u.mem.umem0.uco.chain.g[0].u/O", 100),
    ("u.mem.umem0.uco.chain.g[0].u/O", "u.mem.umem0.uco.chain.g[1].u/I0", 50),
    ("u.mem.umem0.uco.chain.g[1].u/I0", "u.mem.umem0.uco.chain.g[1].u/O", 100),
    ("u.mem.umem0.uram/CLKARDCLK", "u.mem.umem0.uram/DOADO0", 2000),
    ("u.mem.umem0.uco.chain.g[1].u/O", "u.ld.udone/I0", 300),
    ("u.ld.udone/I0", "u.ld.udone/O6", 120),
    ("u.ld.udone/O6", "u.ld.udone/I2", 40), ("u.ld.udone/I2", "u.ld.udone/O6", 120),
    ("u.ld.udone/O6", "u.ld.ucapen/I0", 200), ("u.ld.ucapen/I0", "u.ld.ucapen/O", 110),
    ("u.ld.ucapen/O", "u.ld.ucap.odd.u/I1", 150), ("u.ld.ucap.odd.u/I1", "u.ld.ucap.odd.u/O6", 130),
    ("u.mem.umem0.uram/DOADO0", "u.ld.ucap.odd.u/I0", 400), ("u.ld.ucap.odd.u/I0", "u.ld.ucap.odd.u/O6", 140),
    ("u.ld.ucap.odd.u/O6", "u.ld.ucap.odd.u/I2", 60), ("u.ld.ucap.odd.u/I2", "u.ld.ucap.odd.u/O6", 140),
    ("u.ld.ucap.odd.u/O6", "u.L.lat.odd.u/I0", 500), ("u.L.lat.odd.u/I0", "u.L.lat.odd.u/O6", 145),
    ("u.L.lat.odd.u/O6", "u.L.lat.odd.u/I2", 55), ("u.L.lat.odd.u/I2", "u.L.lat.odd.u/O6", 145),
    ("u.ld.udone/O6", "u.L.ctl.u.u/I0", 250), ("u.L.ctl.u.u/I0", "u.L.ctl.u.u/O6", 115),
    ("u.L.ctl.u.u/O6", "u.L.ctl.u.u/I2", 30), ("u.L.ctl.u.u/I2", "u.L.ctl.u.u/O6", 115),
    ("u.L.ctl.u.u/O6", "u.L.lat.odd.u/I1", 170), ("u.L.lat.odd.u/I1", "u.L.lat.odd.u/O6", 125),
    ("u.L.ctl.u.u/O6", "u.ld.uhold/I0", 210), ("u.ld.uhold/I0", "u.ld.uhold/O", 100),
    ("u.ld.uhold/O", "u.ld.uhold/I2", 20), ("u.ld.uhold/I2", "u.ld.uhold/O", 100),
    ("u.ld.uhold/O", "u.ld.ujoin/I0", 300), ("u.ld.ujoin/I0", "u.ld.ujoin/O", 90),
    ("u.ld.ujoin/O", "u.ld.ujoin/I1", 25), ("u.ld.ujoin/I1", "u.ld.ujoin/O", 90),
    ("u.ld.ujoin/O", "u.ld.udone/I1", 180), ("u.ld.udone/I1", "u.ld.udone/O6", 120),
]
LOG = ("C. clock-to-out: the acknowledge must trail the read data\n" + "-" * 78 + "\n"
       "  u.mem.umem0.uco: 2 links, ack trails the clock edge by 3000 ps, t_co 2454 -> margin 546 ps  ok\n")


def run(arcs, log):
    edges, back = {}, {}
    for s, d, w in arcs:
        edges.setdefault(s, []).append((d, w))
        back.setdefault(d, set()).add(s)
    for p in set(edges) | set(back):  # the outputs, as the SDF's IOPATHs would name them (DOADO is not "O*")
        (T.SDF_OUT_PINS if T.pin_split(p)[1][:1] == "O" or "/DOADO" in p else T.SDF_IN_PINS).add(p)
    stops = T.storage_nodes(edges)
    T.routed_graph = lambda sdf: (edges, back, stops)
    T.T_CO = 2454
    T.req_guard = lambda p, t: max(int(0.1 * t), 50) + T.SLACK
    return station_row.rows(T, "unused.sdf", log, "")


ok = True
cons, st = run(ARCS, LOG)
c = cons.get("S u.L.ctl.u.u")
print("row:", c and c["margin"], c and c["text"])
want = {"cap": 896, "L-open": 323, "L-close": 1627}
if not c or c["margin"] != 323 or c.get("terms") != want:
    print("FAIL (1): expected S u.L.ctl.u.u at +323 with terms %s, got %s %s (status %s)"
          % (want, c and c["margin"], c and c.get("terms"), st))
    ok = False
else:
    print("PASS (1): +323 (terms %s) as worked by hand" % c["terms"])
arcs2 = [(s, d, w + 1000 if (s, d) == ("u.mem.umem0.uram/DOADO0", "u.ld.ucap.odd.u/I0") else w) for s, d, w in ARCS]
c2 = run(arcs2, LOG)[0].get("S u.L.ctl.u.u")
want2 = {"cap": -204, "L-open": -777, "L-close": 527}
if not c2 or c2["margin"] != -777 or c2.get("terms") != want2:
    print("FAIL (2): NEG-a expected -777 with terms %s, got %s %s" % (want2, c2 and c2["margin"], c2 and c2.get("terms")))
    ok = False
else:
    print("PASS (2): NEG-a (DO -> ucap D +1000 ps) reads -777 (terms %s): the row fails" % c2["terms"])
cons3, st3 = run(ARCS, LOG.replace("by 3000 ps", "by ? ps"))
if cons3 or st3.get("u.L.ctl.u.u", ("",))[0] != "no" or "rule C" not in st3["u.L.ctl.u.u"][1]:
    print("FAIL (3): NEG-b expected no row and a 'no rule C row' status, got %s %s" % (cons3, st3))
    ok = False
else:
    print("PASS (3): NEG-b (no rule C row) -> no row, status: %s" % st3["u.L.ctl.u.u"][1])
# (4) L as a bd_link_dc: capture node u.L.ctl.ub closes the latch on its RISE through its own ult (b -> ult 60, ult 100,
# ult -> EN 120 = 280, folded by latch_enables); L's node rises at 3785 as above: open = close = 3785 + 280 + EN arc 125
# = 4190 -> L-open 4190 - 3639 - 118 = +433, L-close 4190 - 3694 - 124 = +372; cap +896 -> row +372 (L-close)
DC = {"u.L.ctl.u.u/I0": "u.L.ctl.ub/I0", "u.L.ctl.u.u/O6": "u.L.ctl.ub/O6", "u.L.ctl.u.u/I2": "u.L.ctl.ub/I2"}
arcs4 = [(DC.get(s, s), DC.get(d, d), w) for s, d, w in ARCS if (s, d) != ("u.L.ctl.u.u/O6", "u.L.lat.odd.u/I1")]
arcs4 += [("u.L.ctl.ub/O6", "u.L.ctl.ult/I0", 60), ("u.L.ctl.ult/I0", "u.L.ctl.ult/O", 100),
          ("u.L.ctl.ult/O", "u.L.lat.odd.u/I1", 120)]
c4 = run(arcs4, LOG)[0].get("S u.L.ctl.ub")
want4 = {"cap": 896, "L-open": 433, "L-close": 372}
if not c4 or c4["margin"] != 372 or c4.get("terms") != want4:
    print("FAIL (4): bd_link_dc expected +372 with terms %s, got %s %s" % (want4, c4 and c4["margin"], c4 and c4.get("terms")))
    ok = False
else:
    print("PASS (4): bd_link_dc L closes on b's rise: +372 (terms %s) as worked by hand" % c4["terms"])
print("RESULT", "PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
