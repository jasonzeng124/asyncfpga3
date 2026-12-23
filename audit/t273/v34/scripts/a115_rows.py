#!/usr/bin/env python3
"""a115_rows.py ROUTE... -- post (a115_raw in) vs qa (a115_raw reversed), J mode: every signoff_rows.tsv row (both corners)
whose (a)/(b) values differ, by rule; checks that only Ch rows move and post <= qa (raw arcs: delta can only shrink)."""
import sys, os
V = "/tmp/bot/t273/v34/runs"
for r in sys.argv[1:]:
    for c in ("slow", "fast"):
        rows = {}
        for arm in ("post", "qa"):
            g = [os.path.join(dp, "signoff_rows.tsv") for dp, dn, fn in os.walk(os.path.join(V, "J_%s_%s" % (r, arm)))
                 if dp.endswith("rule_" + c) and "signoff_rows.tsv" in fn]
            d = {}
            for l in open(g[0]):
                f = l.rstrip("\n").split("\t")
                if len(f) > 3 and f[0] != "key": d[f[0]] = (f[1], f[2], f[3])
            rows[arm] = d
        a, b = rows["post"], rows["qa"]
        ch = [(k, a.get(k), b.get(k)) for k in sorted(set(a) | set(b)) if a.get(k) != b.get(k)]
        bad = [x for x in ch if not x[0].startswith("Ch ") or x[1] is None or x[2] is None
               or int(x[1][1]) > int(x[2][1]) or int(x[1][2]) > int(x[2][2])]
        print("%s %s: rows %d/%d, changed %d (%s), violations (non-Ch or post > qa) %d" % (
            r, c, len(a), len(b), len(ch), ", ".join("%s %s->%s" % (x[0].split()[-1].split(".")[-2] if "." in x[0] else x[0],
            x[2][2] if x[2] else None, x[1][2] if x[1] else None) for x in ch), len(bad)))
        for x in bad: print("   VIOLATION", x)
