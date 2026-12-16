#!/usr/bin/env python3
"""mkpred.py LADDER_TSV ROLES_TSV [RUNS] > prediction.tsv -- item 65's prediction per (role, seed), from the measured-band GLS
(collect.py's ladder.tsv) of the rung the role is for (ROLES_TSV: "SEED ROLE RUNG" lines): the GLS verdict, its ns per
iteration and that over the same seed's ship (the silicon prediction for iter_vs_ship: the GLS's board / GLS factor,
0.959-0.987 per iteration on these four shipped routes, item 63, is taken to be the same for every rung of a route).
With RUNS (/tmp/bot/runs/ouredge), a last column gls_wide: the GLS's verdict of the rung on col_wide.hex at META 0
(RUNS/sS/RUNG/gls_wide/verdict.txt; NOT-RUN where there is none)."""
import os, sys
RUNS = sys.argv[3] if len(sys.argv) > 3 else None
def wide(s, rung):
    v = os.path.join(RUNS, "s%s/%s/gls_wide/verdict.txt" % (s, rung)) if RUNS else None
    if not v:
        return ""
    if not os.path.exists(v):
        return "\tNOT-RUN"
    f = open(v).read().split()
    return "\t%s:%s" % (f[0], f[1]) if len(f) > 1 else "\tNOT-RUN"
L = {}
for l in open(sys.argv[1]):
    f = l.rstrip("\n").split("\t")
    if f[0] == "seed":
        continue
    L[(f[0], f[1])] = f
print("role\tseed\trung\tgls\tgls_ns_iter\tpred_iter_vs_ship" + ("\tgls_wide" if RUNS else ""))
for l in open(sys.argv[2]):
    f = l.split()
    if len(f) < 3 or f[0].startswith("#"):
        continue
    s, role, rung = f
    r = L.get((s, rung))
    if not r:
        print("%s\t%s\t%s\tNOT-RUN\t-\t-%s" % (role, s, rung, wide(s, rung))); continue
    print("%s\t%s\t%s\t%s\t%s\t%s" % (role, s, rung, r[3].replace(" ", ":"), r[7] if r[3].startswith("PASS") else "-",
                                      r[10] if r[3].startswith("PASS") else "-") + wide(s, rung))
