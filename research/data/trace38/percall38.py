#!/usr/bin/env python3
"""percall38.py -- trace37's percall37.py for varshift / quadrec / countloop (farm edge tasks of ours_v30.tsv, all 4 seeds):
per call, ours (the edge rung's latmin x 12 ns, per seed) beside Dynamatic (dyn_v30s.tsv: per seed its edge_ps; per call
its cycles from dynamatic_est.py on the form-matched fixture, dyn/K_u4.est.txt, whose sum must equal the row's cycles).
fold64 (s1 edge a local rerun without per-call files; Dynamatic s1 only) and collatz64 (local p8 edges) are not here."""
import re, os, statistics as st
WD = os.path.join(os.environ["SHARED"], "helpers/trace38"); F = WD + "/farm/results"; H = WD + "/wt/research/data/headline38"
EST = {"varshift": "varshift_u4", "quadrec": "quadrec_u4", "countloop": "countloop_u4"}
tasks = {}
for l in open(H + "/ours_v30.tsv"):
    p = l.rstrip("\n").split("\t")
    if p[3] in EST: tasks.setdefault(p[3], []).append((int(p[4]), "tfedge_%s/%s" % (p[0], p[1]), p[5], p[17]))
dyn = {}
for l in open(H + "/dyn_v30s.tsv"):
    p = l.rstrip("\n").split("\t")
    if p[0] in EST and p[2] == "OK": dyn[(p[0], int(p[1]))] = (int(p[7]), float(p[4]))
for K in ["varshift", "quadrec", "countloop"]:
    cyc = [int(x) for x in re.findall(r"^\s+call .*?cycles\s+(\d+)", open("%s/dyn/%s.est.txt" % (WD, EST[K])).read(), re.M)]
    print("== %s (form %s; Dynamatic cycles per call %s, sum %d)" % (K, tasks[K][0][3], cyc, sum(cyc)))
    per = []; R = []; RL = []
    for s, t, e, form in sorted(tasks[K]):
        lat = [int(x) for x in re.findall(r"latmin=(\d+)", open("%s/%s/g/%s_m0/benchres.txt" % (F, t, e)).read())]
        dc, dp = dyn[(K, s)]; assert dc == sum(cyc), (K, s, dc, sum(cyc))
        o = 12 * sum(lat); n = len(lat); d = dc * dp / 1000.0
        R.append(o / d); RL.append((o - 36 * n) / d)
        print("  s%d %-16s rung %-4s calls %2d ours %6d ns, less 36/call %6d | Dynamatic %4d cyc x %.3f ns = %7.1f | ratio %.3f, less 36 %.3f"
              % (s, t, e, n, o, o - 36 * n, dc, dp / 1000.0, d, o / d, (o - 36 * n) / d))
        per.append(lat)
    print("  4 seeds: ratio mean %.3f range %.3f-%.3f; less 36/call mean %.3f range %.3f-%.3f" % (st.mean(R), min(R), max(R), st.mean(RL), min(RL), max(RL)))
    mp = st.mean(dyn[(K, s)][1] for s, _, _, _ in tasks[K]) / 1000.0
    print("  per call (mean of 4 seeds; Dynamatic at the mean edge %.3f ns):" % mp)
    for i in range(len(cyc)):
        o = st.mean(12 * l[i] for l in per); d = cyc[i] * mp
        print("    call %2d ours %7.1f ns (seeds %s aclk)  less 36 %7.1f | Dynamatic %4d cyc = %7.1f ns | %.2f / %.2f"
              % (i, o, ",".join(str(l[i]) for l in per), o - 36, cyc[i], d, o / d, (o - 36) / d))
