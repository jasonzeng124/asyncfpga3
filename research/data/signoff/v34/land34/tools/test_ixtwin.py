#!/usr/bin/env python3
"""test_ixtwin.py TREE ROUTE_DIR CORNER OUT [--neg] -- part 9 (ixtwin: signoff_audit.install_twin twins corner_audit._leg_pins'
search) on a real route: TREE's signoff_size.py --no-size at CORNER (rule()'s knobs from the caller's env) on ROUTE_DIR, in
this process, then its verdict.tsv's Ix rows. Row Ix's one-edge chain check (ixrow v2, formal A116) re-derives each leg's pin
chain by a shortest search that must equal the walk's own table; under the sign-off's twin the table is on the corner's MIN
arcs, so the search must be too.
PASS iff no Ix row fell back because "its chain could not be rebuilt pin by pin" and at least one leg pair was accepted
("wait at every step"): on parts 1-8 every Ix row of digitdiv s1 falls back that way (FAIL); on 1-9 none does (PASS).
--neg (the check still compares): after install_twin, corner_audit._leg_pins is wrapped so that whenever it accepts a chain,
ONE arc of that chain (its first pin -> pin step with an arc in the searched dict) is raised by 50 ps in a copy of the
searched arc dict only -- the walk's table is untouched -- and the call is repeated: that chain must now fail to rebuild,
the row falls back, and the test FAILS. Prints one line per Ix row (status, margin, key, accepted / fell back) and a summary."""
import os, re, sys, types
tree, rd, corner, out = sys.argv[1:5]; neg = "--neg" in sys.argv
sys.path.insert(0, os.path.join(tree, "research", "tools")); sys.path.insert(0, os.path.join(tree, "cells", "verify"))
import signoff_size  # noqa: E402  (imports signoff_audit as SO)
SO = signoff_size.SO
if neg:
    o_it = SO.install_twin
    NEG = {"perturbed": 0}

    def it(T, skew, CA, *a, **k):
        r = o_it(T, skew, CA, *a, **k)
        if getattr(it, "hook_e", None) is None:      # install_twin sets install_twin.hook_e by its global name (= it)
            it.hook_e = getattr(o_it, "hook_e", None)
        lp = CA._leg_pins

        def neg_lp(timing, nodes, falls):
            pins = lp(timing, nodes, falls)
            if not pins:
                return pins
            eds = timing.fall_edges if falls else timing.early_edges
            for p, q in zip(pins, pins[1:]):
                lst = eds.get(p)
                if lst and any(d == q for d, _ in lst):
                    new = dict(eds)
                    new[p] = [(d, w + 50 if d == q else w) for d, w in lst]
                    P = types.SimpleNamespace(early_edges=timing.early_edges, fall_edges=timing.fall_edges,
                                              early=timing.early, early_fall=timing.early_fall, stops=timing.stops)
                    setattr(P, "fall_edges" if falls else "early_edges", new)
                    NEG["perturbed"] += 1
                    return lp(P, nodes, falls)
            return pins
        CA._leg_pins = neg_lp
        return r
    SO.install_twin = it
sys.argv = [os.path.join(tree, "research", "tools", "signoff_size.py"), rd, "--corner", corner, "--prefix", "bridge_i.udut.",
            "--out", os.path.join(out, "rule"), "--no-size"]
try:
    rc = signoff_size.main()
except SystemExit as e:
    rc = e.code
v = os.path.join(out, "rule", "verdict.tsv")
if not os.path.exists(v):
    print("test_ixtwin%s %s: FAIL -- signoff_size left no verdict.tsv (rc %s)" % (" NEG" if neg else "", corner, rc)); sys.exit(1)
rows = [l.rstrip("\n").split("\t") for l in open(v)][2:]
ix = [r for r in rows if len(r) > 4 and r[1] == "Ix"]
nrb = acc = fb = 0
for r in ix:
    w = r[4]
    a = "wait at every step" in w
    b = "could not be rebuilt pin by pin" in w
    f = "FELL BACK" in w
    nrb += b; acc += a; fb += f
    print("  %-8s %8s  %-60s %s" % (r[0], r[2], r[3][:60], "accepted" if a else ("FELL BACK: not rebuilt" if b else ("FELL BACK: " + re.sub(r"bridge_i\S*|INIT \d+", "", w.split("FELL BACK", 1)[1])[:90] if f else "-"))))
ok = nrb == 0 and acc > 0
print("test_ixtwin%s %s (%s): %s -- Ix rows %d, accepted %d, fell back %d (not rebuilt pin by pin: %d)%s; %s" % (
    " NEG" if neg else "", corner, tree, "PASS" if ok else "FAIL", len(ix), acc, fb, nrb,
    "; chains perturbed %d" % NEG["perturbed"] if neg else "", open(v).readline().strip()))
sys.exit(0 if ok else 1)
