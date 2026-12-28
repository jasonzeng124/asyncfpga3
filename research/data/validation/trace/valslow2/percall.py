#!/usr/bin/env python3
"""percall.py FARM_RESULTS DYN_EST_DIR -- per call, ours vs Dynamatic, for the kernels of this trace.
Ours: per call latmin x 12 ns of the EDGE rung (results/val_edge_*/<task>/g/<edge>_m0/benchres.txt, the task's
result.txt names the rung), mean over the seeds that landed, then less the bench's fixed 36 ns per call (table38.py).
Dynamatic: dynamatic_est.py's per-call cycles on the shipped form's fixture (DYN_EST_DIR/<K>.est.txt; checked: their sum
equals the farm's cycles= for every kernel here) x the mean of its seeds' edge periods (table/dyn_vals.tsv).
Fit: ours_ns = a + b x dyn_cycles (least squares over the calls).  b / T_dyn is ours per Dynamatic cycle of work
(the incremental ratio: what a call's extra trips cost us against Dynamatic), a against Dynamatic's fixed part."""
import re, sys, os, glob, numpy as np
F, E = sys.argv[1], sys.argv[2]
TASKS = {"test_memory_12": ["val_edge_b2/%d" % t for t in (42, 43, 44, 45)],
         "test_memory_10": ["val_edge_b1/38", "val_edge_b1/39", "val_edge_b2/40", "val_edge_b2/41"],
         "test_memory_18": ["val_edge_b2/%d" % t for t in (46, 47, 48, 49)],
         "fibcall": ["val_edge_b1/%d" % t for t in (30, 31, 32, 33)],
         "bit_count": ["val_edge_b1/%d" % t for t in (22, 23, 24, 25)],
         "countnegative": ["val_edge_a1/11", "val_edge_a2/12", "val_edge_a2/13", "val_edge_a2/14"],
         "ns_search": ["val_edge_a1/8", "val_edge_a1/9", "val_edge_c1/59"]}
FORM = {"fibcall": "u4", "bit_count": "p8"}
dynrows = [l.split("\t") for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "dyn_vals.tsv"))
           ] if os.path.exists(os.path.join(os.path.dirname(os.path.abspath(__file__)), "dyn_vals.tsv")) else None
for K, ts in TASKS.items():
    o = []
    for t in ts:
        p = os.path.join(F, t)
        if not os.path.exists(p + "/result.txt"): continue
        e = re.search(r" edge=(\S+)", open(p + "/result.txt").read()).group(1)
        lat = [int(x) for x in re.findall(r"latmin=(\d+)", open("%s/g/%s_m0/benchres.txt" % (p, e)).read())]
        o.append([12 * x - 36 for x in lat])
    o = np.mean(o, axis=0)
    est = open(os.path.join(E, K + ".est.txt")).read()
    cyc = np.array([int(x) for x in re.findall(r"^\s*call.*?cycles\s+(\d+)", est, re.M)], float)
    edges = [float(r[4]) for r in dynrows if r[0] == K and r[2] == "OK"] if dynrows else []
    T = np.mean(edges) / 1000.0
    d = cyc * T
    X = np.c_[np.ones(len(cyc)), cyc]
    if len(set(cyc)) > 1:
        (a, b), *_ = np.linalg.lstsq(X, o, rcond=None)
        fit = "ours = %.1f ns + %.2f ns x dyn_cycle (Dynamatic: %.2f ns per cycle -> incremental ratio %.2f; fixed: ours %.1f ns at 0 Dynamatic cycles)" % (a, b, T, b / T, a)
    else:
        fit = "one trip count: ours %.1f ns per Dynamatic cycle (Dynamatic %.2f ns: ratio %.2f)" % (o.mean() / cyc.mean(), T, o.mean() / cyc.mean() / T)
    print("%-15s %d calls; %d seeds ours, Dynamatic period %.3f ns (%d seeds); sums: ours %.0f ns (less 36/call), Dynamatic %.0f ns, ratio %.2f"
          % (K, len(cyc), len(ts), T, len(edges), o.sum(), d.sum(), o.sum() / d.sum()))
    print("    " + fit)
    print("    per call (ours ns / dyn cycles): " + " ".join("%.0f/%d" % (x, c) for x, c in zip(o, cyc)))
