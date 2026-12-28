#!/usr/bin/env python3
"""so_tables.py SO_DIR ROUTE... -- markdown tables from signoff_audit.py's TSVs (SIGNOFF.md section 3)"""
import collections, csv, os, sys
so, routes = sys.argv[1], sys.argv[2:]
print("| route | corner | gating rows | today 0.20 < 0 | today 0.31 < 0 | (a) < 0, worst | (b) < 0, worst | (c) < 0, worst | (c) worst vertex | CRPR > 0 rows (max) |")
print("|---|---|---|---|---|---|---|---|---|---|")
negs = []
crpr = collections.Counter()
for r in routes:
    for c in ("slow", "fast"):
        p = os.path.join(so, r, c + ".tsv")
        if not os.path.exists(p):
            print("| %s | %s | (missing) |" % (r, c)); continue
        rows = [x for x in csv.DictReader(open(p), delimiter="\t") if x["status"] == "gate"]
        def iv(x, k):
            return None if x.get(k) in (None, "", "None") else int(x[k])
        def stat(k):
            v = [iv(x, k) for x in rows if iv(x, k) is not None]
            return sum(1 for y in v if y < 0), min(v, default=None)
        vc = collections.Counter(x["c_worst_vertex"] for x in rows if iv(x, "c_onevalue") is not None
                                 and iv(x, "c_onevalue") == min(iv(y, "c_onevalue") for y in rows if iv(y, "c_onevalue") is not None))
        cr = [iv(x, "crpr_credit") or 0 for x in rows]
        print("| %s | %s | %d | %d | %d | %d, %s | %d, %s | %d, %s | %s | %d (%d) |" % (
            r, c, len(rows), stat("today_0.20")[0], stat("today_0.31")[0], *stat("a_nocrpr"), *stat("b_crpr"),
            *stat("c_onevalue"), "/".join(vc) or "-", sum(1 for y in cr if y > 0), max(cr, default=0)))
        for x in rows:
            if (iv(x, "a_nocrpr") or 0) < 0 or (iv(x, "c_onevalue") or 0) < 0:
                negs.append((r, c, x))
            how = x["crpr_how"].split(":")[0]
            crpr[(x["rule"], how if how in ("E", "check()", "arb_fork estimate c") else "none")] += 1
print()
print("rows below 0 under (a) or (c): route corner | key | rule | (a) | (b) | (c) | today 0.20 | today 0.31 | knob")
for r, c, x in sorted(negs, key=lambda t: (t[0], t[1], int(t[2]["a_nocrpr"]) if t[2]["a_nocrpr"] not in ("", "None") else 0)):
    print("  %s %s | %s | %s | %s | %s | %s | %s | %s | %s" % (r, c, x["key"].replace("bridge_i.udut.", ""), x["rule"],
          x["a_nocrpr"], x["b_crpr"], x["c_onevalue"], x.get("today_0.20"), x.get("today_0.31"), x.get("knob")))
print()
print("CRPR coverage of gating rows (rule, how): " + ", ".join("%s %s %d" % (k[0], k[1], v) for k, v in sorted(crpr.items())))
