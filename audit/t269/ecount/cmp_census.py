#!/usr/bin/env python3
"""T269 ecount: part A's prediction (census_routes.tsv: E-bound rows whose 0.772/1.155 upper bound at their band is
< 0) against part B's measurement (b_sum.tsv: negative kernel E rows under 0.772/1.155 at each corner)."""
import csv, sys
C = {(r["kernel"], r["seed"], r["form"]): r for r in csv.DictReader(open(sys.argv[1]), delimiter="\t")}
S = list(csv.DictReader(open(sys.argv[2]), delimiter="\t"))
rt = [x.split(":") for x in open(sys.argv[3]).read().split()]
print("| route | census: E-bound lines | census: smallest E-bound ps left (either band) | census: rows with ub < 0 | "
      "measured 0.772/1.155 FAST_MIN \\| meas \\| SLOW_MAX (rows/instances) |")
print("|---|---|---|---|---|")
for name, k, s, f in rt:
    ss = {x["corner"]: x for x in S if x["route"] == name}
    if len(ss) < 3:
        continue
    c = C.get((k, s, f), {})
    lo = [v for v in (c.get("min_E_left_020"), c.get("min_E_left_031")) if v not in (None, "-")]
    print("| %s | %s | %s | %s | %s |" % (name, c.get("n_E_routes_lines", "?"), min(map(int, lo)) if lo else "-",
                                         c.get("n_E_ub_neg_skewguard", "?"),
                                         " \\| ".join(ss[x]["neg_0.772/1.155"] for x in ("fastmin", "meas", "slowmax"))))
