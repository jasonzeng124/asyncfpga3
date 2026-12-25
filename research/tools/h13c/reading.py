#!/usr/bin/env python3
"""reading.py TABLE.tsv [EVSPLIT.tsv] -- the decision rule of keep/PREDICTION.txt per kernel, and P1-P5 scored, from
agg.py's table.  Rule (fixed 2026-12-24T20:18:27Z): (a) both time / floor > 2.5 -> 13 (d); (b) ours / F_ours > 1.5 x
Dyn / F_dyn -> overheads (2 / 11 / 14) first; (c) otherwise neither dominates.  A kernel with one side only gets that
side's ratio and no verdict."""
import csv, math, statistics, sys

T = list(csv.DictReader(open(sys.argv[1]), delimiter="\t"))


def f(x):
    try:
        v = float(x)
        return v if v == v else None
    except (TypeError, ValueError):
        return None


def gm(v):
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


print("kernel          n_o n_d  ours/Fo  Dyn/Fd  Fo/Fd  ours/Dyn  F/P(ours,meas)  ours/Fc Dyn/Fc  verdict")
both, ro, rd, fofd, fp = [], [], [], [], []
for r in T:
    o, d, q = f(r["ours_over_Fours"]), f(r["dyn_over_Fdyn"]), f(r["Fours_over_Fdyn"])
    P, Fm = f(r["evcyc_P_meas"]), f(r["dom_F_iter_meas"])
    v = "-"
    if o is not None and d is not None:
        both.append(r["kernel"])
        v = "(a) 13(d)" if (o > 2.5 and d > 2.5) else ("(b) overheads 2/11/14" if o > 1.5 * d else "(c) neither")
        fofd.append(q)
    if o is not None:
        ro.append(o)
    if d is not None:
        rd.append(d)
    if P and Fm:
        fp.append(Fm / P)
    oc, dc = f(r.get("ours_over_Fours_cond")), f(r.get("dyn_over_Fdyn_cond"))
    print("%-15s %3s %3s  %7s %7s %6s %9s %14s  %6s %6s  %s" % (
        r["kernel"][:15], r["n_ours"], r["n_dyn"], "%.2f" % o if o else "-", "%.2f" % d if d else "-",
        "%.2f" % q if q else "-", r["ours_over_dyn"], "%.0f %%" % (100 * Fm / P) if P and Fm else "-",
        "%.2f" % oc if oc else "-", "%.2f" % dc if dc else "-", v))
po = [f(r["ours_over_Fours"]) for r in T if r["kernel"] in both]
pd = [f(r["dyn_over_Fdyn"]) for r in T if r["kernel"] in both]
print()
print("geomean ours/F_ours: all %d kernels with ours %.2f; paired %d %.2f" % (len(ro), gm(ro), len(po), gm(po)))
print("geomean Dyn/F_dyn:   all %d kernels with Dyn %.2f; paired %d %.2f" % (len(rd), gm(rd), len(pd), gm(pd)))
print("geomean F_ours/F_dyn paired %d: %.3f (per kernel %s)" % (len(fofd), gm(fofd), " ".join("%.2f" % x for x in fofd)))
print("suite-wide rule: paired ours/F_ours %.2f vs 1.5 x Dyn/F_dyn = %.2f -> %s" % (
    gm(po), 1.5 * gm(pd), "our overhead above the floor is the larger part" if gm(po) >= 1.5 * gm(pd)
    else "not decided by overhead alone (ratio %.2f < 1.5)" % (gm(po) / gm(pd))))
print()
pc = [(f(r["ours_over_Fours_cond"]), f(r["dyn_over_Fdyn_cond"])) for r in T if r["kernel"] in both]
print("with branch conditions (F_cond, side report): paired %d ours/F_cond %.2f, Dyn/F_cond %.2f" % (
    len(pc), gm([a for a, b in pc if a]), gm([b for a, b in pc if b])))
ins = lambda x, lo, hi: "inside" if lo <= x <= hi else "OUTSIDE"
print("P1 geomean ours/F_ours 3.0-6.0: %.2f (all %d) %s; %.2f (paired %d) %s" % (gm(ro), len(ro), ins(gm(ro), 3, 6),
                                                                              gm(po), len(po), ins(gm(po), 3, 6)))
print("P2 geomean Dyn/F_dyn 1.5-3.0: %.2f (all %d) %s; %.2f (paired %d) %s" % (gm(rd), len(rd), ins(gm(rd), 1.5, 3),
                                                                            gm(pd), len(pd), ins(gm(pd), 1.5, 3)))
if fp:
    print("P3 data (dominant loop's F_iter, meas band) / event-graph cycle 25-45 %%: median %.0f %% (%d kernels, %.0f-%.0f %%) %s" % (
        100 * statistics.median(fp), len(fp), 100 * min(fp), 100 * max(fp), ins(statistics.median(fp), .25, .45)))
print("P4 F_ours/F_dyn 0.7-1.5 per kernel: %d / %d inside; geomean 0.8-1.25: %.3f %s" % (
    sum(1 for x in fofd if 0.7 <= x <= 1.5), len(fofd), gm(fofd), ins(gm(fofd), 0.8, 1.25)))
p5 = [(r["kernel"], 1 / f(r["dyn_over_Fdyn"])) for r in T if f(r["dyn_over_Fdyn"])]
print("P5 Dyn F/time 40-80 %%: %d / %d inside (%s)" % (sum(1 for k, x in p5 if .4 <= x <= .8), len(p5),
                                                     ", ".join("%s %.0f %%" % (k, 100 * x) for k, x in p5)))
