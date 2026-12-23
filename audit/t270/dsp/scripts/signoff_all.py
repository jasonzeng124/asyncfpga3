#!/usr/bin/env python3
"""signoff_all.py AN_DIR [n] -- sign-off margins (no guard) of EVERY constraint row with a data and a capture/req value:
SLOW = cap(c2) - data(c3), FAST = cap(c0) - data(c1) (suffix n: the false-arc-free column runs c0n..c3n). Rows whose
margin moves between the a and b runs (a DSP on the path) are flagged DSP. Prints counts of negative rows and the worst."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from parse_report import rows
A = sys.argv[1]; n = sys.argv[2] if len(sys.argv) > 2 else ""
c = [rows(os.path.join(A, "c%d%s" % (i, n), "rule_0.31", "report.txt")) for i in range(4)]
a, b = rows(os.path.join(A, "a/rule_0.31/report.txt")), rows(os.path.join(A, "b/rule_0.31/report.txt"))
dsp = {k for k in a if k in b and a[k]["margin"] != b[k]["margin"]}
for name, lo, hi in (("SLOW", 2, 3), ("FAST", 0, 1)):
    out = []
    for k, v in c[hi].items():
        r = c[lo].get(k)
        if r and r["cap"] is not None and v["data"] is not None:
            out.append((r["cap"] - v["data"], v["rule"], k in dsp, k[:100]))
    out.sort()
    neg = [x for x in out if x[0] < 0]
    print("%s%s: %d rows, %d negative (%d with a DSP on the path); worst:" % (name, n, len(out), len(neg), sum(1 for x in neg if x[2])))
    for x in out[:6]: print("   %6d  %s  %s  %s" % (x[0], x[1], "DSP" if x[2] else "   ", x[3]))
