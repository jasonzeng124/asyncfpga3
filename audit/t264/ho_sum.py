#!/usr/bin/env python3
"""T264: held-out draw summary: ho_sum.py LABEL=DIR ... (DIR = heldout.sh's OUT: K.txt lines).
Per form: own verdicts, then lat_call_sum_ns as suite_one.sh computes it (per vector the median over the draws of latmin x
12 ns, summed) over the choice's draws (K mod 100 in 1..4) and over the held-out draws (5..8), and the x4 / x2 ratios."""
import glob, re, statistics as st, sys
forms = {}
for a in sys.argv[1:]:
    lab, d = a.split("=", 1)
    rows = {}
    for f in sorted(glob.glob(d + "/1*.txt")):
        l = open(f).read().strip()
        k = int(re.match(r"K=(\d+)", l).group(1))
        own = re.search(r"own-oracle (\S+ \S+)", l)
        lat = re.search(r"lat_ns=(\S*)", l).group(1)
        rows[k] = (own.group(1) if own else "NO-VERDICT", [int(x) for x in lat.split(",")] if lat else [])
    forms[lab] = rows
def lsum(rows, js):
    per = [rows[k][1] for k in sorted(rows) if k % 100 in js and rows[k][1]]
    if not per: return None, 0
    return sum(st.median(x) for x in zip(*per)), len(per)
out = {}
for lab, rows in forms.items():
    for k in sorted(rows): print(lab, k, rows[k][0], "sum=%d" % sum(rows[k][1]) if rows[k][1] else "")
    a, na = lsum(rows, range(1, 5)); b, nb = lsum(rows, range(5, 100))
    out[lab] = (a, b)
    print(lab, "choice draws (%d): lat_call_sum_ns=%s | held-out draws (%d): %s" % (na, a, nb, b))
labs = list(out)
if len(labs) == 2 and all(out[l][0] for l in labs):
    (a2, b2), (a4, b4) = out[labs[0]], out[labs[1]]
    print("ratio %s/%s: choice draws %.3f | held-out draws %s" % (labs[1], labs[0], a4 / a2, "%.3f" % (b4 / b2) if b2 and b4 else "NA"))
