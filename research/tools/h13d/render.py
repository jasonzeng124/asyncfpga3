#!/usr/bin/env python3
"""render.py TABDIR -- markdown tables for REPORT.md from collect.py's seeds.tsv / kernels.tsv / geomean.tsv"""
import sys, csv
T = sys.argv[1]
rd = lambda f: list(csv.DictReader(open(T + "/" + f), delimiter="\t"))
seeds, ks, gm = rd("seeds.tsv"), rd("kernels.tsv"), rd("geomean.tsv")
f = lambda x: x if x not in (None, "", "NA") else "-"
print("### Per kernel (mean over seeds; gain = base P / row P; kwin = predicted kernel-window gain from the loop share f)\n")
print("| kernel | n | base P ns | floorR ns | f | Fu base | Fu_pick (h13a) | buildable storage, wire 1000 (pair_b1000) | storage bound (store_best) | split + storage bound (split_all0) | all NEW + storage (new_best) | Fu after new_best | kwin: buildable / bound / new_best |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
for r in ks:
    rng = lambda rn: "%s (%s-%s)" % (f(r.get(rn + "_gain_mean")), f(r.get(rn + "_gain_min")), f(r.get(rn + "_gain_max")))
    print("| %s | %s | %.1f | %.1f | %s | %s | %s | %s | %s | %s | %s | %s | %s / %s / %s |" % (
        r["kernel"], r["n"], float(r["base_P_mean"]) / 1000, float(r["floorR_mean"]) / 1000, f(r["f_loop"]), f(r["base_Fu_mean"]),
        f(r["Fu_pick"]), rng("pair_b1000"), rng("store_best"), rng("split_all0"), rng("new_best"),
        f(r.get("new_best_Fu_mean")), f(r.get("pair_b1000_kwin_gain")), f(r.get("store_best_kwin_gain")), f(r.get("new_best_kwin_gain"))))
print("\n### Geomean over kernels\n")
print("| row | kernels | gain geomean | kernel-window gain geomean |")
print("|---|---|---|---|")
for r in gm:
    print("| %s | %s | %s | %s |" % (r["row"], r["n_kernels"], r["gain_geomean"], r["kwin_gain_geomean"]))
print("\n### Per kernel x seed (P in ps; class of the binding cycle after the row's edits)\n")
print("| kernel | seed | P meas | check | farm search | base cls | pair_b1000 (gain) | knobs (pair_b1000) | store_best (gain) | new_best (gain) | new_best from / cls |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
for r in seeds:
    print("| %s | %s | %s | %s | %s | %s | %s (%s) | %s | %s (%s) | %s (%s) | %s / %s |" % (
        r["kernel"], r["seed"], f(r["P_meas"]), r["check"], f(r["farm_search"]), r["base_cls"],
        f(r.get("pair_b1000")), f(r.get("pair_b1000_gain")), f(r.get("pair_b1000_knobs")) or "-", f(r.get("store_best")), f(r.get("store_best_gain")),
        f(r.get("new_best")), f(r.get("new_best_gain")), f(r.get("new_best_knobs", "")).split(" ")[1] if r.get("new_best_knobs") else "-", f(r.get("new_best_cls"))))

# memory-port fixes (main session's P1 / P2, 12-25): per kernel and per seed, from seeds.tsv / binding.tsv
import collections, statistics as st
bind = {(r["kernel"], r["seed"], r["row"]): r for r in rd("binding.tsv")}
print("\n### Memory-port fixes (P1 decoupled load port, P2 two loads on the RAMB18's two ports): gain mean (range) over seeds; class binding after; Fu after\n")
print("| kernel | P1 alone, wire 1000 | P1 alone, wire 0 | P1 at ram_clk (bd_mem change), wire 1000 | P1 + split + storage bound | P2 alone | P2 + split + storage bound | P1 + P2 + split + bound | split + storage bound, no port fix (split_all0) |")
print("|---|---|---|---|---|---|---|---|---|")
byk = collections.OrderedDict()
for r in seeds:
    if r["check"] != "True": continue
    byk.setdefault(r["kernel"], []).append(r)
ok = lambda r, rn: r.get(rn + "_gain") not in (None, "", "NA")
def cell(rs, rn):
    g = [float(r[rn + "_gain"]) for r in rs if ok(r, rn)]
    if not g: return "-"
    cl = collections.Counter(r[rn + "_cls"] for r in rs if ok(r, rn)).most_common(1)[0][0]
    fu = [float(r[rn + "_Fu"]) for r in rs if r.get(rn + "_Fu") not in (None, "", "NA")]
    return "%.3f (%.3f-%.3f) n%d; %s; Fu %s" % (st.mean(g), min(g), max(g), len(g), cl, "%.2f" % st.mean(fu) if fu else "-")
PR = ["p1_w1000", "p1_w0", "p1clk_w1000", "p1_split_all0", "p2", "p2_split_all0", "p12_split_all0", "split_all0"]
for k, rs in byk.items():
    if not any(ok(r, rn) for r in rs for rn in PR[:-1]): continue
    print("| %s | %s |" % (k, " | ".join(cell(rs, rn) for rn in PR)))
print("\n### Memory-port fixes per seed (P ps (gain); class; Fu; the binding cycle's three largest instances, rise/fall ps)\n")
print("| kernel | seed | base P | split_all0 | P1 alone (w1000) | P1 + split + bound | P2 alone | P2 + split + bound |")
print("|---|---|---|---|---|---|---|---|")
def pc(r, rn):
    if not ok(r, rn): return "-"
    b = bind.get((r["kernel"], r["seed"], rn), {})
    el = [x for x in b.get("cycle", "").split(", ") if x]
    rf = lambda x: sum(int(v) for v in x.rsplit(" ", 1)[1].split("/")) if "/" in x else 0
    top = ", ".join(sorted(el, key=lambda x: -rf(x))[:3])
    return "%s (%s); %s; Fu %s; %s" % (f(r[rn]), f(r[rn + "_gain"]), f(r[rn + "_cls"]), f(r.get(rn + "_Fu")), top)
for k, rs in byk.items():
    for r in rs:
        if not any(ok(r, rn) for rn in PR[:-1]): continue
        print("| %s | %s | %s | %s | %s | %s | %s | %s |" % (k, r["seed"], f(r["P_graph"]), pc(r, "split_all0"), pc(r, "p1_w1000"),
              pc(r, "p1_split_all0"), pc(r, "p2"), pc(r, "p2_split_all0")))
