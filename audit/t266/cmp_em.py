#!/usr/bin/env python3
"""T266: compare emit1.sh lines (TAG = NAME|CFG|SIDE).  fixtures: flow|old vs flow|new (v29 vs v30 default),
e128|old vs flow|new and n128|new vs flow|new (the caps in ENV, the A/B's way, vs v30's default), n64|new vs flow|old;
specs: spec|old vs spec|new, spec_nocaps|new vs spec|new.  A pair equal in status, fb, dut, auto counts "same"
(a refusal's log differs only in traceback paths).  usage: cmp_em.py RES... -> counts per comparison + every DIFF"""
import collections, sys
R = collections.defaultdict(dict)
for f in sys.argv[1:]:
    for line in open(f):
        p = [x.strip() for x in line.rstrip("\n").split(" | ")]
        if len(p) < 6: continue
        n, c, s = p[0].split("|"); R[n][f"{c}|{s}"] = p[1:]
PAIRS = [("flow|old", "flow|new"), ("e128|old", "flow|new"), ("n128|new", "flow|new"), ("n64|new", "flow|old"),
         ("spec|old", "spec|new"), ("spec_nocaps|new", "spec|new")]
cnt = collections.Counter(); diffs = []
for n, d in sorted(R.items()):
    for a, b in PAIRS:
        if a in d and b in d:
            x, y = d[a], d[b]
            st = x[0].split()[0]
            same = x[:4] == y[:4] if not st.startswith("REFUSED") else (x[0].split()[0] == y[0].split()[0] and x[1:4] == y[1:4])
            cnt[(f"{a} vs {b}", "same" if same else "DIFF", st)] += 1
            if not same:
                diffs.append(f"{a:16s} vs {b:9s} {n:50s} {x[0][:10]}/{y[0][:10]} {x[1]}/{y[1]} {x[2]} / {y[2]}")
print("items:", len(R))
for k, v in sorted(cnt.items()): print("  %-34s %-5s %-8s %d" % (k[0], k[1], k[2], v))
print("DIFF:"); [print(" ", x) for x in diffs]
