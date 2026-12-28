#!/usr/bin/env python3
"""s_credit_check.py SIGNOFF_OUT [--neg] -- on a signoff_audit output (DIR/slow.tsv, DIR/fast.tsv): every S row's CRPR
credit must be its line's rule C credit (station_row.station_credit mirrors signoff_audit main()'s rule C branch; this
catches the two drifting apart). For each S row: the line named in its crpr_how ("rule C's credit for <base>"), the C
row "C <base>" in the same file: PASS iff S's crpr_credit == C's crpr_credit and S's b_crpr - a_nocrpr == that credit
(the binding part's line). --neg: every S credit read +1 ps (the check must FAIL). Exit 0 iff every S row passes and
there is at least one."""
import csv, pathlib, re, sys
d = pathlib.Path(sys.argv[1]); neg = "--neg" in sys.argv
n = bad = 0
for corner in ("slow", "fast"):
    rows = {r["key"]: r for r in csv.DictReader(open(d / ("%s.tsv" % corner)), delimiter="\t")}
    for k, r in sorted(rows.items()):
        if r["rule"] != "S":
            continue
        n += 1
        m = re.search(r"rule C's credit for (\S+) \(", r["crpr_how"])
        c = rows.get("C %s" % m.group(1)) if m else None
        sc = int(r["crpr_credit"]) + (1 if neg else 0)
        ok = c is not None and sc == int(c["crpr_credit"]) and int(r["b_crpr"]) - int(r["a_nocrpr"]) == int(c["crpr_credit"])
        bad += not ok
        print("%s %s %s: S credit %d, C %s credit %s; S b - a = %d" % (
            "PASS" if ok else "FAIL", corner, k[:60], sc, m.group(1).rsplit(".", 3)[-3] if m else "?",
            c["crpr_credit"] if c else "none", int(r["b_crpr"]) - int(r["a_nocrpr"])))
print("RESULT", "PASS" if n and not bad else "FAIL", "(%d S rows)" % n)
sys.exit(0 if n and not bad else 1)
