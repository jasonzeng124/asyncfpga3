#!/usr/bin/env python3
"""shipped_cover.py REPO RAW_ALL.tsv -- auditor's coverage check: every route listed in research's kwin routes files
(kw, x8, cmp, cpl; set h/v; not '-' / neg) vs the rj waves' routes (routes_rj_a/ar/x8 at the checkout) and their raw
verdicts.  Keys: (kernel, seed, form) AND the spec's SDF md5 (the route's identity), so a re-judge of another spec
with the same (kernel, seed, form) is flagged."""
import csv, os, sys, collections

R, RAW = sys.argv[1:3]


def spec_kv(p):
    d = {}
    fp = os.path.join(R, p)
    if not os.path.isfile(fp):
        return None
    for l in open(fp):
        if "=" in l:
            k, v = l.rstrip("\n").split("=", 1)
            d.setdefault(k, v)
    return d


ship = collections.OrderedDict()   # (src, n) -> row
for src in ("kw", "x8", "cmp", "cpl"):
    for l in open(os.path.join(R, "research/data/kwin/routes_%s.tsv" % src)):
        c = l.rstrip("\n").split("\t")
        if l.startswith("#") or len(c) < 7 or c[1] not in ("h", "v"):
            continue
        ship[(src, c[0])] = dict(src=src, n=c[0], set=c[1], kernel=c[2], seed=c[3], form=c[4], spec=c[5], ref=c[6])

raw = list(csv.DictReader(open(RAW), delimiter="\t"))
rj = collections.defaultdict(list)   # (k, s, f) -> raw rows in order a, ar, x8
for r in raw:
    rj[(r["kernel_rt"], r["seed_rt"], r["form_rt"])].append(r)

print("\t".join(["src", "n", "set", "kernel", "seed", "form", "spec", "spec_sdf", "spec_fasm", "rj_rows", "last_req_task",
                 "last_status", "rj_spec", "rj_spec_sdf", "rj_used_sdf", "same_route"]))
for (src, n), s in ship.items():
    kv = spec_kv(s["spec"]) if s["spec"] != "-" else None
    sdf = kv.get("SDF", "?") if kv else "NOSPEC"
    fa = kv.get("FASM", "?") if kv else "NOSPEC"
    rows = rj.get((s["kernel"], s["seed"], s["form"]), [])
    last = rows[-1] if rows else None
    if last:
        rkv = spec_kv(last["spec_rt"])
        rsdf = rkv.get("SDF", "?") if rkv else "NOSPEC"
        same = "yes" if (rsdf == sdf and last["spec_rt"] == s["spec"]) else ("same-sdf-other-spec" if rsdf == sdf else "NO")
        print("\t".join([src, n, s["set"], s["kernel"], s["seed"], s["form"], s["spec"], sdf, fa, str(len(rows)),
                         "%s/%s" % (last["req"], last["task"]), last["status"], last["spec_rt"], rsdf, last["sdf"], same]))
    else:
        print("\t".join([src, n, s["set"], s["kernel"], s["seed"], s["form"], s["spec"], sdf, fa, "0", "-", "NOT-REJUDGED",
                         "-", "-", "-", "-"]))
