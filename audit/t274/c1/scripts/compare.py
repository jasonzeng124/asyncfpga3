#!/usr/bin/env python3
"""compare.py RS OUTDIR: (a) my per-kernel ratios vs research's printed rows (full_v30 table_s / table_best);
(b) the 37 row by row: table_v30s/best.txt (committed 12-22, before the join) vs full_v30's h37 rows and sub_h37 tables."""
import re, sys, csv
RS, OUT = sys.argv[1:3]
H = RS + "/research/data/headline38/"
def rows(p):
    d = {}
    for l in open(p):
        if l.startswith("| ") and not l.startswith("| kernel") and "**" in l:
            c = [x.strip() for x in l.strip().strip("|").split("|")]
            d[c[0]] = c
    return d
mine = {}
for r in csv.DictReader(open(OUT + "/recompute/per_kernel.tsv"), delimiter="\t"):
    mine[(r["column"], r["kernel"])] = r
o = open(OUT + "/compare.txt", "w")
def P(s): print(s); o.write(s + "\n")
for col, f in (("fm", "table_s.txt"), ("best", "table_best.txt")):
    R = rows(H + "full_v30/" + f); bad = 0; n = 0
    for k, c in R.items():
        m = mine.get((col, k))
        if not m:
            P("%s %s: research row %s, no ratio of mine" % (col, k, c[4])); bad += 1; continue
        n += 1
        theirs = float(re.sub(r"[^0-9.]", "", c[4].split()[0]))
        ro, rd = c[1].split(" / ")
        if "%.3f" % float(m["ratio"]) != "%.3f" % theirs or (int(ro), int(rd)) != (int(m["n_ours"]), int(m["n_dyn"])):
            P("%s %s: research %s routes %s, mine %.4f routes %s / %s" % (col, k, c[4], c[1], float(m["ratio"]), m["n_ours"], m["n_dyn"])); bad += 1
    extra = [k for (cc, k) in mine if cc == col and k not in R]
    P("%s (%s): %d kernel rows with a ratio compared, %d mismatches (ratio at 3 dec. or route counts); mine not in theirs: %s" % (col, f, n, bad, extra or "-"))
# (b) the 37
for v in ("s", "best"):
    A = rows(H + "table_v30%s.txt" % v); B = rows(H + "full_v30/table_%s.txt" % v); C = rows(H + "full_v30/sub_h37_table_%s.txt" % v)
    diff = []
    for k in A:
        a = A[k][:6] + A[k][7:]  # handshake column absent in the 12-22 table? compare the common prefix
        for name, X in (("full", B), ("sub_h37", C)):
            x = X.get(k)
            if x is None:
                diff.append("%s missing in %s" % (k, name)); continue
            # the 12-22 table has 12 columns (no handshake column); the new one 13: drop column 7 ('with the bench's handshake')
            xa = x[:7] + x[8:] if len(x) == len(A[k]) + 1 else x
            if xa != A[k]:
                diff.append("%s %s: %s | %s" % (name, k, A[k], xa))
    P("the 37 (%s): table_v30%s.txt %d kernel rows vs full_v30/table_%s.txt and sub_h37_table_%s.txt: %d differences %s" % (
        v, v, len(A), v, v, len(diff), diff[:5]))
    ga = [l for l in open(H + "table_v30%s.txt" % v) if l.startswith("geomean")]
    gc = [l for l in open(H + "full_v30/sub_h37_table_%s.txt" % v) if l.startswith("geomean")]
    P("  geomean line before: %s  after (sub_h37): %s" % (ga[0].strip(), gc[0].strip()))
o.close()
