#!/usr/bin/env python3
"""designs.py GAPBREAK_TSV TABLE_ALL DYN38 [--others] -- the 36 kernels of the 4.2 geomean (gapbreak.tsv rows with ours_over_dyn42
and status CLEAN, as summary.txt's decomposition) and their two staged designs: the on-merges front the pick's factor is
taken against (table_all om_used) and the pick (a "+portb" suffix is the wrapper, not the circuit: cyc_check.py).
Prints kernel, om dir, pick dir, om_cycles, pick_cycles (table_all). --others: instead every other table_all pick with
status OK (rolled / validation / WAITING kernels: a supplementary scope, not in the geomean)."""
import csv
import os
import sys


def rows(p):
    with open(p) as f:
        return list(csv.DictReader((l for l in f if l.strip() and not l.startswith("#")), delimiter="\t"))


gb, ta, D = sys.argv[1:4]
others = "--others" in sys.argv
T = {r["kernel"]: r for r in rows(ta) if r["row"] == "pick"}
n = 0
in36 = [r["kernel"] for r in rows(gb) if r["ours_over_dyn42"] != "NA" and r["status"] == "CLEAN"]
ks = in36 if not others else [k for k, r in sorted(T.items()) if r["status"] == "OK" and k not in in36]
for k in ks:
    t = T[k]
    om = os.path.join(D, t["om_used"].split("+", 1)[0], k)
    pk = os.path.join(D, t["pick"].split("+", 1)[0], k)
    print("\t".join((k, om, pk, t["om_cycles"], t["pick_cycles"])))
    n += 1
print("# %d kernels" % n, file=sys.stderr)
