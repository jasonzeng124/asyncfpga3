#!/usr/bin/env python3
"""cmp_report.py PY_TSV C_TSV -- research's hold_fast.py per endpoint (hold_dump.py) against nextpnr's in-process check
(NEXTPNR_HOLD_REPORT): the same endpoints, |exact difference| per endpoint, the failing sets.  Exit 1 if an endpoint is
missing on either side, differs by more than 1 ps, or the failing sets differ."""
import sys
def load(p):
    rows = {}
    with open(p) as f:
        h = f.readline().rstrip("\n").split("\t")
        for line in f:
            r = dict(zip(h, line.rstrip("\n").split("\t")))
            rows[r["capture"]] = r
    return rows
a, b = load(sys.argv[1]), load(sys.argv[2])
only_a, only_b = sorted(set(a) - set(b)), sorted(set(b) - set(a))
diffs = []
for k in set(a) & set(b):
    for col in ("exact_ps", "same_ps", "data_ps", "hold_ps", "clk_fmin", "clk_crpr", "clk_fmax"):
        dv = abs(float(a[k][col]) - float(b[k][col]))
        if dv > 0:
            diffs.append((dv, k, col, a[k][col], b[k][col]))
fa = sorted(k for k in a if float(a[k]["exact_ps"]) < 0)
fb = sorted(k for k in b if float(b[k]["exact_ps"]) < 0)
big = [x for x in diffs if x[0] > 1]
print("endpoints: python %d, nextpnr %d, common %d; only python %d, only nextpnr %d" % (len(a), len(b), len(set(a) & set(b)), len(only_a), len(only_b)))
print("values differing (any column): %d; by more than 1 ps: %d; max |diff| %s" % (len(diffs), len(big), max([x[0] for x in diffs]) if diffs else 0))
for x in sorted(diffs, reverse=True)[:10]:
    print("  diff %.3f %s %s: python %s nextpnr %s" % x)
print("failing (exact < 0): python %d, nextpnr %d, same set: %s" % (len(fa), len(fb), fa == fb))
for k in fa:
    print("  FAIL python %s <- %s %s | nextpnr %s" % (k, a[k]["launch"], a[k]["exact_ps"], (b[k]["exact_ps"] + " <- " + b[k]["launch"]) if k in b else "-"))
for k in fb:
    if k not in fa:
        print("  FAIL nextpnr only %s %s" % (k, b[k]["exact_ps"]))
sys.exit(1 if only_a or only_b or big or fa != fb else 0)
