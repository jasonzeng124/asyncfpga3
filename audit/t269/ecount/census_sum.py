#!/usr/bin/env python3
"""T269 ecount part A summary: census_routes.tsv + census_lines.tsv -> the numbers quoted in README.md."""
import csv, collections, sys
R = list(csv.DictReader(open(sys.argv[1]), delimiter="\t"))
L = list(csv.DictReader(open(sys.argv[2]), delimiter="\t"))
rec = [r for r in R if r["sdf_check"] == "match" and r["lines_020"] != "-"]
print("rows in the two tables (deduplicated by spec): %d" % len(R))
print("  no spec (validation builds that did not ship): %d" % sum(1 for r in R if "NO SPEC" in r["note"]))
print("  shipped, no build record on this disk: %d" % sum(1 for r in R if "NO RECORD" in r["note"]))
print("  record found but its sdf is not the spec's: %d" % sum(1 for r in R if r["sdf_check"].startswith("MISMATCH")))
print("  record, sdf = spec, but no lines file of the shipped state: %d" %
      sum(1 for r in R if r["sdf_check"] == "match" and r["lines_020"] == "-"))
print("  record, sdf = spec, lines of the shipped state: %d" % len(rec))
key = lambda r: (r["kernel"], r["seed"], r["form"])
byr = collections.defaultdict(list)
for l in L:
    byr[(l["kernel"], l["seed"], l["form"])].append(l)
recs = {key(r) for r in rec}
assert len(recs) == len(rec), "duplicate (kernel, seed, form)"
eb = [k for k in recs if byr.get(k)]
ats = [k for k in recs if any(int(l["proposed"]) >= int(l["size"]) for l in byr.get(k, []))]
print("routes with >= 1 line bound by E (either band): %d of %d" % (len(eb), len(recs)))
print("routes with >= 1 E-bound line AT ITS SHIPPED LENGTH (proposed = size, so 'ps left' is the shipped margin): %d" % len(ats))
for thr in (25, 50, 100, 200):
    n = sum(1 for k in ats if min(int(l["ps_left"]) for l in byr[k] if int(l["proposed"]) >= int(l["size"])) <= thr)
    print("  ... whose smallest at-length E margin (0.90/1.10, its band) is <= %d ps: %d" % (thr, n))
mins = sorted(min(int(l["ps_left"]) for l in byr[k] if int(l["proposed"]) >= int(l["size"])) for k in ats)
print("  per-route smallest at-length E margin: min %d, median %d, p90 %d, max %d" %
      (mins[0], mins[len(mins) // 2], mins[int(len(mins) * 0.9)], mins[-1]))
neg = [k for k in recs if any(int(l["ub_skewguard_1.05m-0.173D"]) < 0 for l in byr.get(k, []))]
print("routes with an E-bound row whose 0.772/1.155 margin at its band is < 0 with R >= D_ps (ub < 0): %d" % len(neg))
rows_at = [l for k in ats for l in byr[k] if int(l["proposed"]) >= int(l["size"])]
print("at-length E-bound rows (line x band): %d; with D_ps > 6.07 x left (=> negative at 0.772/1.155 if R >= D): %d" %
      (len(rows_at), sum(1 for l in rows_at if int(l["D_ps"]) > 6.07 * int(l["ps_left"]))))
f = collections.Counter(r["form"] for r in rec)
fe = collections.Counter(k[2] for k in eb)
fn = collections.Counter(k[2] for k in neg)
print("by form (records / E-bound / ub<0): " + ", ".join("%s %d/%d/%d" % (x, f[x], fe[x], fn[x]) for x in sorted(f)))
s1 = [k for k in recs if k[1] == "1"]
print("seed-1 routes with records: %d; E-bound: %d; ub<0: %d" % (len(s1), sum(1 for k in s1 if k in eb),
                                                                 sum(1 for k in s1 if k in neg)))
