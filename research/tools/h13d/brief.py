#!/usr/bin/env python3
"""brief.py JSON... -- one line per row of each s13d_storage.py json: period, gain, floorR, Fu, class, the binding
cycle's top 4 instances by ps (helper h13d's reading aid)"""
import sys, json, os
for j in sys.argv[1:]:
    d = json.load(open(j))
    print("== %s P_meas %d P_graph %.0f check %s fused %s %s" % (os.path.basename(j), d["P_meas"], d["P_graph"], d["check_pass"],
          [(i, n) for i, _, _, n in d.get("fused_on_ring", [])], d.get("split_errors", "")))
    for r in d["rows"]:
        top = sorted(r["cycle"], key=lambda x: -(x[2] + x[3]))[:4]
        print("  %-11s %6.0f %5.3f fR %5.0f Fu %4.2f %-14s tok %s | %s" % (r["row"], r["period"], r["gain"], r["floorR"], r["fu"] or 0,
              r["cls"], r["tokens"], ", ".join("%s(%s) %d/%d" % (x[0], x[1].replace("bdc_", "").replace("bd_", ""), x[2], x[3]) for x in top)))
