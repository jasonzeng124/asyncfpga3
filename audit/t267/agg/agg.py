#!/usr/bin/env python3
"""agg.py OURS_TSV DYN_TSV [--dyn-override K:S:EDGE_PS ...] [--ours-override K:S:LAT_EDGE ...]
Audit's own headline aggregation (T267): per kernel, mean over its routes on each side (ours: status EDGE /
EDGE-AT-FLOOR, lat_edge ns; Dynamatic: status OK, edge_ps x cycles / 1000 ns), ratio ours / Dynamatic, geomean over
the kernels that have both sides. digitsum joins digitdiv. A (kernel, seed) MISSING on one side is left out on the
other (UNPAIRED). Written from the PROGRAM's definition; table38.py was read only to confirm the definition."""
import csv, math, sys, argparse
ap = argparse.ArgumentParser(); ap.add_argument("ours"); ap.add_argument("dyn")
ap.add_argument("--dyn-override", nargs="*", default=[]); ap.add_argument("--ours-override", nargs="*", default=[])
ap.add_argument("--quiet", action="store_true")
ap.add_argument("--dyn-drop", nargs="*", default=[])
a = ap.parse_args()
SAME = {"digitsum": "digitdiv"}
rd = lambda p: list(csv.DictReader(open(p), delimiter="\t"))
O, D = rd(a.ours), rd(a.dyn)
dov = {(x.split(":")[0], x.split(":")[1]): float(x.split(":")[2]) for x in a.dyn_override}
oov = {(x.split(":")[0], x.split(":")[1]): float(x.split(":")[2]) for x in a.ours_override}
miss_o = {(r["kernel"], r["seed"]) for r in O if r["status"] == "MISSING"}
miss_d = {(r["kernel"], r["seed"]) for r in D if r["status"] == "MISSING"}
ours, dyn = {}, {}
for r in O:
    ks = (r["kernel"], r["seed"])
    if r["status"] in ("EDGE", "EDGE-AT-FLOOR") and ks not in miss_d:
        v = oov.get(ks, float(r["lat_edge"]))
        ours.setdefault(SAME.get(ks[0], ks[0]), {}).setdefault(ks[1], v)
for r in D:
    ks = (r["kernel"], r["seed"])
    if r["status"] == "OK" and ks not in miss_o and "%s:%s" % ks not in a.dyn_drop:
        e = dov.get(ks, float(r["edge_ps"]))
        dyn.setdefault(SAME.get(ks[0], ks[0]), {}).setdefault(ks[1], e * float(r["cycles"]) / 1000.0)
R = {}
for k in sorted(set(ours) & set(dyn)):
    o = list(ours[k].values()); d = list(dyn[k].values())
    R[k] = (sum(o) / len(o)) / (sum(d) / len(d))
g = math.exp(sum(math.log(x) for x in R.values()) / len(R))
if not a.quiet:
    for k, v in R.items():
        print("%-20s %d/%d %.3f" % (k, len(ours[k]), len(dyn[k]), v))
print("kernels %d geomean %.4f" % (len(R), g))
