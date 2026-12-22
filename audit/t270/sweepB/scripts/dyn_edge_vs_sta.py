#!/usr/bin/env python3
"""For each Dynamatic row (status OK) in a dyn_*.tsv: edge_ps / sta_ps. edge > sta means the static period is shorter
than a simulated passing period, i.e. a path the STA does not see. Prints per-row and per-kernel summary."""
import csv, sys, collections, math
p = sys.argv[1]
rows = [r for r in csv.DictReader(open(p), delimiter="\t") if r["status"] == "OK"]
by = collections.defaultdict(list)
for r in rows:
    try:
        e, s = float(r["edge_ps"]), float(r["sta_ps"])
    except ValueError:
        continue
    by[r["kernel"]].append((int(r["seed"]), e, s, e / s, float(r["nextpnr_ps"]), float(r["sta_dyncorner_ps"]) if r["sta_dyncorner_ps"] not in ("NA","") else float("nan")))
over = [(k, x) for k, v in by.items() for x in v if x[3] > 1.0]
print("file", p, "rows OK", len(rows), "kernels", len(by))
print("rows with edge > STA (STA misses a path):", len(over))
for k, x in sorted(over):
    print("  %-18s s%d edge %6.0f sta %7.1f edge/sta %.3f nextpnr %7.1f" % (k, x[0], x[1], x[2], x[3], x[4]))
print("per kernel edge/STA (min..max), STA/nextpnr:")
allr = []
for k in sorted(by):
    v = by[k]; allr += [x[3] for x in v]
    print("  %-18s n=%d edge/sta %.3f..%.3f  sta/nextpnr %.3f..%.3f" % (k, len(v), min(x[3] for x in v), max(x[3] for x in v),
          min(x[2]/x[4] for x in v), max(x[2]/x[4] for x in v)))
g = math.exp(sum(map(math.log, allr)) / len(allr))
print("geomean edge/sta over rows: %.3f" % g)
