#!/usr/bin/env python3
"""clean_frac.py RS FARM: per validation kernel, the re-judge status (rj_ship_a then rj_ship_ar, last wins) of the 60 shipped
routes (routes_rj_a.tsv set v), against ours_val.tsv's (kernel, seed, form)."""
import re, sys, os, collections, csv
RS, FARM = sys.argv[1:3]
def last(p):
    try:
        L = [x for x in open(p).read().splitlines() if "status=" in x]; return dict(re.findall(r"(\w+)=(\S+)", L[-1])) if L else None
    except OSError:
        return None
st = {}
for part, routes in (("rj_ship_a", "routes_rj_a.tsv"), ("rj_ship_ar", "routes_rj_ar.tsv")):
    for l in open(RS + "/research/data/reaudit/" + routes):
        if l.startswith("#") or not l.strip():
            continue
        c = l.rstrip("\n").split("\t")
        n, sett, k, s, f = c[:5]
        if sett != "v":
            continue
        d = last("%s/%s/%s/result.txt" % (FARM, part, n))
        if d:
            if (d.get("kernel"), d.get("seed")) != (k, s):
                print("WARN", part, n, d.get("kernel"), d.get("seed"), k, s)
            st[(k, s, f)] = (d["status"], part, n, d.get("worst", "-"))
ov = list(csv.DictReader(open(RS + "/research/data/validation/table/ours_val.tsv"), delimiter="\t"))
per = collections.defaultdict(list)
for r in ov:
    x = st.get((r["kernel"], r["seed"], r["form"]), ("NOT-JUDGED", "-", "-", "-"))
    per[r["kernel"]].append((r["seed"], r["form"], x[0], x[3]))
tot = collections.Counter()
for k in sorted(per):
    c = collections.Counter(x[2] for x in per[k]); tot.update(c)
    print("%-16s %s  %s" % (k, dict(c), " ".join("s%s:%s:%s" % (s, f, v) for s, f, v, w in sorted(per[k]))))
print("TOTAL", dict(tot))
