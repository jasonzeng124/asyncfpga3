#!/usr/bin/env python3
"""neg_cmp.py CLEAN.json NEG.json SUBSTR [SUBSTR...] -- cov34's route NEG readout: every row (cons) and every gap of two
cens_run.py results whose key / label / text contains one of the SUBSTRs, clean -> NEG (rule, margin; gap kind,
disposition, margin), and the gating gaps of each."""
import json, sys
a, b = (json.load(open(p)) for p in sys.argv[1:3])
subs = sys.argv[3:]
hit = lambda s: any(x in (s or "") for x in subs)
for k in sorted(set(a["cons"]) | set(b["cons"])):
    ca, cb = a["cons"].get(k), b["cons"].get(k)
    if hit(k) or hit((ca or [None] * 4)[3]) or hit((cb or [None] * 4)[3]):
        print("row %-4s %-60s %8s -> %8s" % ((ca or cb)[0], k[:60], ca[1] if ca else "-", cb[1] if cb else "-"))
ga = {(g[0], g[1]): g for g in a["gaps"]}; gb = {(g[0], g[1]): g for g in b["gaps"]}
for k in sorted(set(ga) | set(gb)):
    x, y = ga.get(k), gb.get(k)
    if hit(k[1]) or hit((x or y)[4]):
        print("gap %-10s %-55s %s %s -> %s %s" % (k[0], k[1][:55], x[2] if x else "-", x[3] if x else "-",
                                                y[2] if y else "-", y[3] if y else "-"))
for n, r in (("clean", a), ("NEG", b)):
    g = [x for x in r["gaps"] if x[2] not in ("COVERED", "MEASURED")]
    print("%s: rc %s, %d gating gap(s)%s" % (n, r["rc"], len(g), (": " + "; ".join("%s %s" % (x[0], x[1]) for x in g[:6])) if g else ""))
