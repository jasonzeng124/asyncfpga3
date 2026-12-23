#!/usr/bin/env python3
"""tally.py DIR -- recount land34's committed v3 re-judge (results/rj/s11/<task>/{result.txt,gating.tsv}): status per
route, rows per class. (b) = fix 'unfixable' or rule in Q R R! Ix G X U J! Q! (or no fix column); (c) = a route whose
status is RULE-FAILED / NO-CHECK or whose result lacks either corner's verdict; (a) = every other gating row (fix=line)."""
import os, sys, collections
D = sys.argv[1]
B = {"Q", "R", "R!", "Ix", "G", "X", "U", "J!", "Q!"}
tot = collections.Counter(); nclean = 0
for t in sorted(os.listdir(D), key=lambda x: int(x) if x.isdigit() else 0):
    p = os.path.join(D, t)
    if not os.path.isdir(p): continue
    res = open(os.path.join(p, "result.txt")).read().strip()
    tok = dict(x.split("=", 1) for x in res.split() if "=" in x)
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(p, "gating.tsv"))][1:]
    cnt = collections.Counter(); bylet = collections.Counter()
    for r in rows:
        rule, fix = r[0], (r[3] if len(r) > 3 else "")
        c = "b" if (fix != "line" or rule in B) else "a"
        cnt[c] += 1; bylet[rule] += 1
    if tok.get("status") not in ("CLEAN", "NOT-CLEAN") or "vslow" not in tok or "vfast" not in tok:
        cnt["c"] += 1
    nclean += tok.get("status") == "CLEAN"
    tot.update(cnt)
    print("%-4s %-14s status=%-9s rows=%-3d %s  letters=%s  tok_rows=%s worst=%s code=%s" % (
        t, tok.get("kernel"), tok.get("status"), len(rows), dict(cnt), dict(sorted(bylet.items())), tok.get("rows"),
        tok.get("worst"), tok.get("rule_code")))
print("TOTAL routes CLEAN %d; classes %s; all rows %d" % (nclean, dict(tot), tot["a"] + tot["b"]))
