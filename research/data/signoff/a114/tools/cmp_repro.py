#!/usr/bin/env python3
"""cmp_repro.py NEW_DIR OLD_DIR -- the a113 re-run on my rebuilt routes against a113's committed results: per corner,
rows (key, rule, status, a, b, credit, c, the four vertices) identical? Prints differences."""
import csv, os, sys
new, old = sys.argv[1:3]
COLS = ("rule", "status", "a_nocrpr", "b_crpr", "crpr_credit", "c_onevalue", "v_min", "v_max", "v_cmin_wmax", "v_cmax_wmin")
tot = diff = 0
for c in ("slow", "fast"):
    N = {r["key"]: r for r in csv.DictReader(open(os.path.join(new, c + ".tsv")), delimiter="\t")}
    O = {r["key"]: r for r in csv.DictReader(open(os.path.join(old, c + ".tsv")), delimiter="\t")}
    for k in sorted(set(N) | set(O)):
        tot += 1
        a, b = N.get(k), O.get(k)
        if a is None or b is None or any(a[x] != b[x] for x in COLS):
            diff += 1
            if diff <= 8:
                print("  %s %s: new %s / old %s" % (c, k[:70], None if a is None else [a[x] for x in COLS[2:6]],
                                                    None if b is None else [b[x] for x in COLS[2:6]]))
print("%s: %d rows, %d differ" % (new, tot, diff))
