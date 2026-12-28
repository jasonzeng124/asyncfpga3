#!/usr/bin/env python3
"""percall2.py FARM_RESULTS -- per call, ours (the farm edge rung's latmin x 12 ns, per seed) beside Dynamatic (its
table row per seed: research/data/validation/table/dyn_valbest.tsv cycles x edge_ps, the form its row chose).
Prints per kernel: per seed the call latmins (aclk), sum, sum less 36 ns/call, and Dynamatic's total; then per call
the mean over seeds."""
import re, sys, os
F = sys.argv[1]
R = os.path.join(os.environ["SHARED"], "helpers/valslow2/wt")
TASKS = {"ns_search": ["val_edge_a1/8", "val_edge_a1/9", "val_edge_a1/10", "val_edge_c1/59"],
         "usqrt": ["val_edge_b2/%d" % t for t in (50, 51, 52, 53)],
         "crc32buf": ["val_edge_a2/15", "val_edge_a2/16", "val_edge_a2/17", "val_edge_c1/58"],
         "crcu8": ["val_edge_b1/%d" % t for t in (26, 27, 28, 29)]}
dyn = {}
for l in open(R + "/research/data/validation/table/dyn_valbest.tsv"):
    p = l.rstrip("\n").split("\t")
    if p[0] in TASKS and p[2] == "OK": dyn[(p[0], int(p[1]))] = (int(p[7]), float(p[4]))
for K, ts in TASKS.items():
    print("== %s" % K); allc = []
    for t in ts:
        p = os.path.join(F, t); r = open(p + "/result.txt").read()
        e = re.search(r" edge=(\S+)", r).group(1); s = int(re.search(r"_s(\d+)\.spec", open(p + "/task.txt").read()).group(1))
        lat = [int(x) for x in re.findall(r"latmin=(\d+)", open("%s/g/%s_m0/benchres.txt" % (p, e)).read())]
        cyc, edge = dyn[(K, s)]
        o = 12 * sum(lat); n = len(lat); d = cyc * edge / 1000.0
        print("  s%d %-14s rung %-5s calls %2d sum %7d ns  less 36/call %7d  Dynamatic %4d cyc x %.3f ns = %8.1f ns  ratio %.3f / %.3f"
              % (s, t, e, n, o, o - 36 * n, cyc, edge / 1000.0, d, o / d, (o - 36 * n) / d))
        print("      latmin/call: " + " ".join(map(str, lat)))
        allc.append(lat)
