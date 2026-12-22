#!/usr/bin/env python3
"""Seed-to-seed scatter in the headline TSVs (table38.py's inputs).
ours: lat_edge, lat_ship per route (status EDGE*); dyn: edge_ps*cycles, sta_ps*cycles, nextpnr_ps*cycles (status OK).
Prints per kernel: CV of each side, the per-kernel ratio's relative SE (from the two sides' SE of the mean),
then bootstraps the geomean (resample seeds within kernel on each side; and resample kernels)."""
import csv, sys, math, random, statistics as st, collections
ours_p, dyn_p = sys.argv[1], sys.argv[2]
same = {"digitsum": "digitdiv"}
O = collections.defaultdict(dict); D = collections.defaultdict(dict)
for r in csv.DictReader(open(ours_p), delimiter="\t"):
    if r["status"] in ("EDGE", "EDGE-AT-FLOOR"):
        k = same.get(r["kernel"], r["kernel"])
        O[k].setdefault(r["seed"], (float(r["lat_edge"]), float(r["lat_ship"])))
for r in csv.DictReader(open(dyn_p), delimiter="\t"):
    if r["status"] == "OK":
        k = same.get(r["kernel"], r["kernel"]); c = float(r["cycles"])
        D[k].setdefault(r["seed"], (float(r["edge_ps"]) * c / 1e3, float(r["sta_ps"]) * c / 1e3, float(r["nextpnr_ps"]) * c / 1e3))
ks = sorted(k for k in O if k in D)
def cv(v): return st.stdev(v) / st.mean(v) if len(v) > 1 else float("nan")
def gm(v): return math.exp(sum(map(math.log, v)) / len(v))
print("%-18s %2s %2s %7s %7s %7s %7s %8s %8s %8s" % ("kernel", "no", "nd", "cvO_ed", "cvO_sh", "cvD_ed", "cvD_sta", "ratio_e", "relSE_e", "ratio_st"))
rs = []
for k in ks:
    oe = [x[0] for x in O[k].values()]; os_ = [x[1] for x in O[k].values()]
    de = [x[0] for x in D[k].values()]; ds = [x[1] for x in D[k].values()]
    re_ = st.mean(oe) / st.mean(de); rst = st.mean(os_) / st.mean(ds)
    se = math.sqrt((cv(oe) ** 2) / len(oe) + (cv(de) ** 2) / len(de))
    rs.append((k, re_, rst, se))
    print("%-18s %2d %2d %7.3f %7.3f %7.3f %7.3f %8.3f %8.3f %8.3f" % (k, len(oe), len(de), cv(oe), cv(os_), cv(de), cv(ds), re_, se, rst))
print("median CV: ours edge %.3f ours ship %.3f dyn edge %.3f dyn sta %.3f" % (
    st.median([cv([x[0] for x in O[k].values()]) for k in ks]), st.median([cv([x[1] for x in O[k].values()]) for k in ks]),
    st.median([cv([x[0] for x in D[k].values()]) for k in ks]), st.median([cv([x[1] for x in D[k].values()]) for k in ks])))
print("median per-kernel ratio relative SE (4 seeds each side): %.3f" % st.median(x[3] for x in rs))
print("geomean edge-vs-edge %.4f ; ours ship / dyn STA (both sides' own figure, bench-incl ours) %.4f" % (gm([x[1] for x in rs]), gm([x[2] for x in rs])))
random.seed(1)
B = 4000
def boot(idx_kernel):
    out = []
    for _ in range(B):
        kk = [random.choice(ks) for _ in ks] if idx_kernel else ks
        vals = []
        for k in kk:
            oo = list(O[k].values()); dd = list(D[k].values())
            if idx_kernel == 2:   # kernels only
                vals.append(st.mean(x[0] for x in oo) / st.mean(x[0] for x in dd)); continue
            o = [random.choice(oo)[0] for _ in oo]; d = [random.choice(dd)[0] for _ in dd]
            vals.append(st.mean(o) / st.mean(d))
        out.append(gm(vals))
    out.sort()
    return out[int(0.025 * B)], out[int(0.5 * B)], out[int(0.975 * B)]
print("bootstrap 95%% CI of the geomean, seeds resampled within kernel: %.3f %.3f %.3f" % boot(0))
print("bootstrap 95%% CI of the geomean, kernels resampled (seed means fixed): %.3f %.3f %.3f" % boot(2))
print("bootstrap 95%% CI of the geomean, kernels and seeds resampled: %.3f %.3f %.3f" % boot(1))
