#!/usr/bin/env python3
"""ab_a18.py AB_DIR... -- 23:16 item 3c's A/B: the same Dynamatic netlist routed by the image's nextpnr (6e5d) and by
ours (npnr_a18, arms 'a18' as is and 'a18off' = NEXTPNR_ROUTER_CRITW=0 NEXTPNR_ASYNC_PREDICT=0), seed for seed.
AB_DIR/r<N>_<arm>/ are dynsta_route.sh outputs (result.txt + cols.tsv). The 6e5d side per (kernel, seed): dynsta_cols
rows (--cols: sta_meas / sta_smax WITH the DSP fill) where re-timed, else the recorded tables (--meas-tsv sta_ps at the
GLS band, --smax-tsv sta_ps at SLOW_MAX: valid only for routes without a registered DSP, flagged 'rec').
Prints per route and per kernel x arm: mean and range of a18 / 6e5d at the GLS band and at SLOW_MAX."""
import argparse
import collections
import csv
import glob
import os
import re
import sys


def rows(p):
    with open(p) as f:
        return list(csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t"))


ap = argparse.ArgumentParser()
ap.add_argument("ab", nargs="+")
ap.add_argument("--cols", action="append", default=[])
ap.add_argument("--meas-tsv", action="append", default=[])
ap.add_argument("--smax-tsv", action="append", default=[])
a = ap.parse_args()
ref = {}
for p in a.meas_tsv:
    for r in rows(p):
        if r.get("status") == "OK":
            ref.setdefault((r["kernel"], r["seed"]), {}).setdefault("meas", (float(r["sta_ps"]), "rec"))
for p in a.smax_tsv:
    for r in rows(p):
        if r.get("status") == "OK":
            ref.setdefault((r["kernel"], r["seed"]), {}).setdefault("smax", (float(r["sta_ps"]), "rec"))
for p in a.cols:
    for r in rows(p):
        if r.get("nextpnr", "6e5d224472232d5d") not in ("6e5d224472232d5d", "-"):
            continue
        d = ref.setdefault((r["kernel"], r["seed"]), {})
        d["meas"] = (float(r["sta_meas"]), "fill")
        d["smax"] = (float(r["sta_smax"]), "fill")
res = []
for ab in a.ab:
    for d in sorted(glob.glob(os.path.join(ab, "r*_*"))):
        rp, cp = os.path.join(d, "result.txt"), os.path.join(d, "cols.tsv")
        if not (os.path.exists(rp) and os.path.exists(cp)):
            continue
        t = open(rp).read()
        if not t.startswith("status=OK"):
            continue
        arm = "a18off" if "critw=0" in t else "a18"
        c = rows(cp)[-1]
        res.append((c["kernel"], c["seed"], arm, float(c["sta_meas"]), float(c["sta_smax"]),
                    c.get("sta_so_slow", "-")))
print("kernel\tseed\tarm\t6e5d_meas\ta18_meas\tratio_meas\t6e5d_smax\ta18_smax\tratio_smax\ta18_so_slow\tref")
agg = collections.defaultdict(lambda: collections.defaultdict(list))
for k, s, arm, m, x, so in sorted(res):
    r = ref.get((k, s), {})
    rm, rx = r.get("meas"), r.get("smax")
    qm = m / rm[0] if rm else None
    qx = x / rx[0] if rx else None
    if qm:
        agg[(k, arm)]["meas"].append(qm)
    if qx:
        agg[(k, arm)]["smax"].append(qx)
    print("%s\t%s\t%s\t%s\t%.1f\t%s\t%s\t%.1f\t%s\t%s\t%s" % (
        k, s, arm, ("%.1f" % rm[0]) if rm else "-", m, ("%.3f" % qm) if qm else "-", ("%.1f" % rx[0]) if rx else "-",
        x, ("%.3f" % qx) if qx else "-", so, "/".join(sorted({v[1] for v in r.values()})) or "-"))
print()
print("kernel\tarm\tn\tmean a18/6e5d meas\trange\tmean a18/6e5d smax\trange")
for (k, arm), v in sorted(agg.items()):
    m, x = v["meas"], v["smax"]
    print("%s\t%s\t%d\t%.3f\t%.3f..%.3f\t%s\t%s" % (
        k, arm, len(m), sum(m) / len(m), min(m), max(m), ("%.3f" % (sum(x) / len(x))) if x else "-",
        ("%.3f..%.3f" % (min(x), max(x))) if x else "-"))
