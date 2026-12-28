#!/usr/bin/env python3
"""refused.py RUNS TREE ROUTE... -- per route and corner, the A'j sibling credits of the sign-off twin: candidate
inputs (aj_dip[parent]["S"][launch]["ips"]) offered, granted (ok and a candidate), and refused by formal A115 Q2's all-paths test
(aj_dip[parent]["refused"], patched tree only), from <corner>/twin/result.json."""
import json, os, sys
runs, tree, routes = sys.argv[1], sys.argv[2], sys.argv[3:]
for r in routes:
    for c in ("slow", "fast"):
        p = os.path.join(runs, tree, r, c, "twin", "result.json")
        if not os.path.exists(p):
            print("%s %s %s: no twin result" % (tree, r, c))
            continue
        d = json.load(open(p))["r"].get("aj_dip") or {}
        nref = sum(len(v.get("refused", [])) for v in d.values())
        offered = granted = 0
        for v in d.values():
            for srec in v.get("S", {}).values():
                for ci in srec.get("ips") or []:
                    offered += 1
                    granted += bool(ci[3])
        print("%s %s %s: A'j rows with a dip record %d; credit inputs offered %d, granted %d; refused by the all-paths test %d%s" % (
            tree, r, c, len(d), offered, granted, nref,
            "".join("\n    %s: %s" % (k.replace("bridge_i.udut.", ""), x) for k, v in d.items() for x in v.get("refused", []))))
