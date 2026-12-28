#!/usr/bin/env python3
"""cmp_b.py NEW_SO_DIR OLD_RESULTS_DIR ROUTE... -- A113 re-run against stage B (keep/signoff_results) and today's rule:
per route and corner, gating rows below 0 under (a) / (b), today's two bands; the rows whose verdict changed
(a: old vs new; b: old critical-pair credit vs new bridge credit; today: stage B's today column (HEAD's rule) vs the new
today column (the rule with A113 fix 1, which changes rule C's clock leg in plain runs too))."""
import csv, os, sys
new, old, routes = sys.argv[1], sys.argv[2], sys.argv[3:]
iv = lambda x: None if x in (None, "", "None") else int(x)
print("| route | corner | rows | today 0.20 / 0.31 < 0 (HEAD -> A113) | (a) < 0 B -> A113 | (b) < 0 B -> A113 | (b) worst B -> A113 |")
print("|---|---|---|---|---|---|---|")
changes = []
for r in routes:
    for c in ("slow", "fast"):
        pn, po = os.path.join(new, r, c + ".tsv"), os.path.join(old, r, c + ".tsv")
        if not os.path.exists(pn):
            print("| %s | %s | (not run) |" % (r, c)); continue
        N = {x["key"]: x for x in csv.DictReader(open(pn), delimiter="\t") if x["status"] == "gate"}
        O = {x["key"]: x for x in csv.DictReader(open(po), delimiter="\t") if x["status"] == "gate"} if os.path.exists(po) else {}
        def cnt(D, k):
            v = [iv(x[k]) for x in D.values() if iv(x[k]) is not None]
            return sum(1 for y in v if y < 0), min(v, default=None)
        t20o, t31o = cnt(O, "today_0.20")[0], cnt(O, "today_0.31")[0]
        t20n, t31n = cnt(N, "today_0.20")[0], cnt(N, "today_0.31")[0]
        print("| %s | %s | %d | %d / %d -> %d / %d | %d -> %d | %d -> %d | %s -> %s |" % (
            r, c, len(N), t20o, t31o, t20n, t31n, cnt(O, "a_nocrpr")[0], cnt(N, "a_nocrpr")[0],
            cnt(O, "b_crpr")[0], cnt(N, "b_crpr")[0], cnt(O, "b_crpr")[1], cnt(N, "b_crpr")[1]))
        for k in sorted(set(N) | set(O)):
            for col, tag in (("a_nocrpr", "a"), ("b_crpr", "b"), ("today_0.20", "today0.20"), ("today_0.31", "today0.31")):
                vo, vn = iv(O.get(k, {}).get(col)), iv(N.get(k, {}).get(col))
                if vo is None and vn is None:
                    continue
                if (vo is not None and vo < 0) != (vn is not None and vn < 0) or (vo is None) != (vn is None):
                    changes.append("%s %s %s %s: %s -> %s (%s)" % (r, c, tag, k.replace("bridge_i.udut.", ""), vo, vn,
                                                                   N.get(k, O.get(k, {})).get("crpr_how", "")[:70]))
print()
print("verdict changes (%d):" % len(changes))
for x in changes:
    print("  " + x)
