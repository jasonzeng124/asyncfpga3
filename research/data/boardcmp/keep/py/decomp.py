#!/usr/bin/env python3
"""decomp.py -- die / kernel / route shares of the board-vs-model ratio.
Basis K: kwin_board.tsv (board kernel-only estimate / kwin_meas; and / kwin_smax), routes OK only.
Basis E: research/data/boardtool/board_vs_model_rows.txt b/meas (bench-inclusive, edge ship rung at the measured band)."""
import csv, collections, math, statistics as st, sys
B = "/tmp/bot/tmp/boardcmp/"
def summ(x):
    l = [math.log(v) for v in x]
    return dict(n=len(x), gm=math.exp(st.mean(l)), lo=min(x), hi=max(x), sd=st.pstdev(l) if len(l) > 1 else 0.0)
def decomp(groups, label):
    """groups: {key: [ratios]}; returns text"""
    allv = [v for g in groups.values() for v in g]
    s = summ(allv)
    multi = {k: g for k, g in groups.items() if len(g) >= 2}
    # pooled within-group variance of log (route share, includes session noise)
    num = sum(sum((math.log(v) - st.mean([math.log(u) for u in g])) ** 2 for v in g) for g in multi.values())
    dof = sum(len(g) - 1 for g in multi.values())
    sw = math.sqrt(num / dof) if dof else float("nan")
    means = [st.mean([math.log(v) for v in g]) for g in groups.values()]
    sb2 = st.pvariance(means) if len(means) > 1 else 0.0
    nbar = len(allv) / len(groups)
    sk = math.sqrt(max(0.0, sb2 - (sw ** 2 if dof else 0) / nbar))
    return (f"{label}: {s['n']} routes in {len(groups)} kernel groups; overall geomean {s['gm']:.4f} (die + model offset), range "
            f"{s['lo']:.4f}..{s['hi']:.4f}, total sd(log) {s['sd']:.4f}; route share sd(log) {sw:.4f} (pooled over {len(multi)} "
            f"groups with >= 2 seeds, {dof} dof); kernel share sd(log) {sk:.4f}")
# basis K
K = [r for r in csv.DictReader(open(B + "kwin_board.tsv"), delimiter="\t") if r["r_konly_meas"] != "NA" and r["check_sum_kwin"] == "ok" and not r["table"].startswith("replaced")]
same = {"digitsum": "digitdiv"}
for col in ("r_konly_meas", "r_bench_meas", "r_konly_smax", "r_bench_smax"):
    g = collections.defaultdict(list)
    for r in K: g[same.get(r["kernel"], r["kernel"]) + "/" + r["form"]].append(float(r[col]))
    print("K", decomp(g, col))
# basis E
E = collections.defaultdict(list); Es = collections.defaultdict(list)
fam = {"67s1": "v20", "67s2": "v20", "73": "v28", "73b-s2": "v28", "74": "tf", "68a": "v22", "69": "v24", "71": "u4", "75": "v29", "68b": "tree"}
for l in open("/tmp/bot/repo/research/data/boardtool/board_vs_model_rows.txt"):
    if l.startswith("#") or l.startswith("item\t"): continue
    f = l.rstrip("\n").split("\t")
    if len(f) < 13: continue
    item, route, form = f[0], f[1], f[2]
    k = route.rsplit("_s", 1)[0]
    if f[8] != "NA": E[(fam[item], same.get(k, k), form)].append(float(f[8]))
    if f[12] != "NA": Es[(fam[item], same.get(k, k), form)].append(float(f[12]))
print("E", decomp(E, "b/meas (bench-incl., edge ship rung)"))
print("E", decomp(Es, "b/smax (bench-incl., smax_ours)"))
# per family
for fm in sorted(set(k[0] for k in E)):
    g = {k: v for k, v in E.items() if k[0] == fm}
    print("E", decomp(g, "b/meas family " + fm))
# groups with >= 3 seeds
for k, v in sorted(E.items()):
    if len(v) >= 3: print("E group", k, ["%.3f" % x for x in v])
# basis M: research/data/corner/measband_v16/cmp.txt (item 63, flow v16 s1-4) and measband_v14s234/cmp.txt (item 62, v14 s2-4)
for lab, p in (("M16 item63 v16 s1-4", "/tmp/bot/repo/research/data/corner/measband_v16/cmp.txt"),
               ("M14 item62 v14 s2-4", "/tmp/bot/repo/research/data/corner/measband_v14s234/cmp.txt")):
    g = collections.defaultdict(list)
    for l in open(p):
        f = l.split()
        if len(f) == 3 and f[1].isdigit():
            g[same.get(f[0], f[0])].append(float(f[2]))
    print("M", decomp(g, lab + " b/GLS meas (bench-incl., cycles=)"))
