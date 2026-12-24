#!/usr/bin/env python3
"""per kernel: per-vector run-1 window (mean over seeds), rtz, from kwin_ship meas tables"""
import sys, os, collections, statistics as st
R = sys.argv[1]; KW = sys.argv[2]
rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(R, "research/data/kwin/routes_kw.tsv")) if not l.startswith("#")]
per = collections.defaultdict(list)
for r in rows:
    n, s, k, seed, form = r[0], r[1], r[2], r[3], r[4]
    if n == "-": continue
    f = os.path.join(KW, n + ".meas.tsv")
    if not os.path.exists(f): continue
    v = [l.split("\t") for l in open(f) if not l.startswith("#") and l.strip()]
    if not v: continue
    per[(s, k)].append((seed, form, [int(x[3]) for x in v], [int(x[5]) if x[5].isdigit() else 0 for x in v]))
print("set\tkernel\tforms\tnseeds\tncalls\tcall_mean_ns\tcall_min_ns\tcall_max_ns\tminmax_ratio\trtz_mean_ns\tsum_mean_ns")
for (s, k), L in sorted(per.items()):
    nc = min(len(x[2]) for x in L)
    vm = [st.mean(x[2][i] for x in L) / 1000 for i in range(nc)]
    rz = st.mean(st.mean(x[3][:nc]) for x in L) / 1000
    forms = ",".join(sorted(set(x[1] for x in L)))
    print("%s\t%s\t%s\t%d\t%d\t%.1f\t%.1f\t%.1f\t%.3f\t%.2f\t%.1f" % (s, k, forms, len(L), nc, st.mean(vm), min(vm), max(vm), min(vm)/max(vm), rz, sum(vm)))
