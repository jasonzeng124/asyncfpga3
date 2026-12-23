#!/usr/bin/env python3
"""tieorder.py CPY_DIR CAN_DIR -- the tie-order experiment: rulec's rows with S in CPython 3.12's set order
(PYTHONHASHSEED=1, the reference's) against S in canonical (pin name) order, per (round, band) TSV pair.  Counts, per
rule family, the rows whose margin moved (> 0 and > 1 ps), whose text moved (launch / divergence / paths), and keys
present in one run only.  The margin moves > 1 ps are the size of the order hazard (SPEC 30 hazard 1)."""
import glob, os, sys
from collections import Counter

A, B = sys.argv[1:3]
tot, moved0, moved1, textd, only, worst = Counter(), Counter(), Counter(), Counter(), Counter(), {}
n = 0


def load(p):
    rows = {}
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if f[2] == "ok":
            rows[f[0]] = (float(f[3]), f[5] if len(f) > 5 else "")
    return rows


for pa in sorted(glob.glob(os.path.join(A, "*.tsv"))):
    pb = os.path.join(B, os.path.basename(pa))
    if not os.path.exists(pb):
        continue
    n += 1
    ra, rb = load(pa), load(pb)
    for k in set(ra) | set(rb):
        fam = k.split(" ", 1)[0]
        tot[fam] += 1
        if k not in ra or k not in rb:
            only[fam] += 1
            continue
        d = abs(ra[k][0] - rb[k][0])
        if d > 0:
            moved0[fam] += 1
        if d > 1:
            moved1[fam] += 1
            if d > worst.get(fam, (0,))[0]:
                worst[fam] = (d, os.path.basename(pa), k)
        if ra[k][1] != rb[k][1]:
            textd[fam] += 1
print("tie order: %d band audits; rows per family: total / margin moved > 0 / > 1 ps / text moved / one run only"
      % n)
for fam in sorted(tot):
    print("  %-4s %6d %5d %5d %5d %5d  %s" % (fam, tot[fam], moved0[fam], moved1[fam], textd[fam], only[fam],
                                          ("worst %.1f ps %s %s" % worst[fam]) if fam in worst else ""))
