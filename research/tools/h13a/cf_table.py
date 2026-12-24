#!/usr/bin/env python3
"""cf_table.py DESIGNS_TSV RUN_DIR CF_DIR LOOPS_TSV OUT_DIR -- PROGRAM 13 a (helper h13a): the slack-FIFO counterfactuals
(cf.py nofifo / fifo1 on every pick, run through loops.py into CF_DIR/<k>.<mode>.json) per kernel (cf.tsv: cycles om,
pick, pick without its FIFO_BREAK_NONE buffers, pick with them cut to 1 slot; the share of ln(om / pick) the FIFOs carry)
and per loop with iterations in flight in the pick (hold.tsv: what ours must hold: Fu in om / nofifo / fifo1 / pick, the
pick's registers per iteration D and its buffer slots on the loop). Prints totals."""
import csv
import json
import math
import os
import sys

DES, RUN, CF, LT, OUT = sys.argv[1:6]


def lq(js, h):
    A = {k: sum(c["loops"][h][k] for c in js["calls"]) for k in ("backs", "excl", "rr_sum", "lat_n")}
    if not A["backs"]:
        return None
    II = A["excl"] / A["backs"]
    RR = A["rr_sum"] / A["lat_n"]
    D = max(js["loops"][h]["iter_depth"], RR)
    return II, D, max(1.0, D / II)


ks = [l.split("\t")[0] for l in open(DES) if not l.startswith("#")]
loops = {(r["kernel"], r["header"]): r for r in csv.DictReader(open(LT), delimiter="\t")}
L = Ln = Lf = 0.0
with open(os.path.join(OUT, "cf.tsv"), "w") as f:
    f.write("kernel\tom\tpick\tnofifo\tfifo1\tln_om_pick\tln_nofifo_pick\tln_fifo1_pick\n")
    for k in ks:
        c = {t: sum(json.load(open(os.path.join(RUN if t in ("om", "pick") else CF, "%s.%s.json" % (k, t))))["cycles"])
             for t in ("om", "pick", "nofifo", "fifo1")}
        l, ln, lf = math.log(c["om"] / c["pick"]), math.log(c["nofifo"] / c["pick"]), math.log(c["fifo1"] / c["pick"])
        L, Ln, Lf = L + l, Ln + ln, Lf + lf
        f.write("%s\t%d\t%d\t%d\t%d\t%.4f\t%.4f\t%.4f\n" % (k, c["om"], c["pick"], c["nofifo"], c["fifo1"], l, ln, lf))
    f.write("# sums over %d kernels: ln(om/pick) %.3f; ln(nofifo/pick) %.3f (%.1f %%); ln(fifo1/pick) %.3f (%.1f %%)\n" % (
        len(ks), L, Ln, 100 * Ln / L, Lf, 100 * Lf / L))
print("cf: sum ln(om/pick) %.3f; without the slack FIFOs ln(nofifo/pick) %.3f = %.1f %%; FIFOs cut to 1 slot %.3f = %.1f %%"
      % (L, Ln, 100 * Ln / L, Lf, 100 * Lf / L))
H = ["kernel", "header", "iters", "II_om", "II_pick", "D_pick", "Fu_om", "Fu_nofifo", "Fu_fifo1", "Fu_pick",
     "II_nofifo", "II_fifo1", "slots_pick", "c_ii", "census"]
tot_ii = 0.0
with open(os.path.join(OUT, "hold.tsv"), "w") as f:
    f.write("\t".join(H) + "\n")
    for k in ks:
        J = {t: json.load(open(os.path.join(RUN, "%s.%s.json" % (k, t)))) for t in ("om", "pick")}
        for t in ("nofifo", "fifo1"):
            J[t] = json.load(open(os.path.join(CF, "%s.%s.json" % (k, t))))
        for h in sorted(J["pick"]["loops"], key=int):
            r = loops.get((k, h))
            if not r or r["Fu_pick"] in ("-", "") or float(r["Fu_pick"]) < 1.2 or r["has_inner"] == "1":
                continue
            q = {t: lq(J[t], h) for t in J}
            tot_ii += float(r["c_ii"])
            f.write("\t".join([k, h, r["iters"], "%.2f" % q["om"][0], "%.2f" % q["pick"][0], "%.1f" % q["pick"][1],
                               "%.2f" % q["om"][2], "%.2f" % q["nofifo"][2], "%.2f" % q["fifo1"][2],
                               "%.2f" % q["pick"][2], "%.2f" % q["nofifo"][0], "%.2f" % q["fifo1"][0],
                               r["slots_pick"], "%.4f" % float(r["c_ii"]), r["census"]]) + "\n")
print("hold.tsv: loops with Fu_pick >= 1.2 carry (ii) = %.3f" % tot_ii)
