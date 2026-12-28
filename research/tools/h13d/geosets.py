#!/usr/bin/env python3
"""geosets.py TABDIR -- geomean over kernels of each row's per-kernel mean gain and kernel-window gain, for the six
main loop kernels of the brief and for all analysed kernels (kernels.tsv from collect.py); a kernel without the row
counts as gain 1.000 for that row (the fix does not apply to it) in the 'all, absent = 1' column"""
import sys, csv, statistics as st
T = sys.argv[1]
ks = {r["kernel"]: r for r in csv.DictReader(open(T + "/kernels.tsv"), delimiter="\t")}
MAIN = ["dot2", "fir", "gather", "memsum", "share_test_2", "sumi3_mem"]
ROWS = ["flow", "pair_b1000", "pair_b0", "pair_all0", "fifo_all0", "store_best", "split_b1000", "split_all0", "new_all0",
        "nonport_best", "p1_w1000", "p1_w0", "p1_split_all0", "p2", "p2_split_all0", "new_best"]
num = lambda x: float(x) if x not in (None, "", "NA") else None
print("row\tmain6_gain\tmain6_kwin\tmain6_n\tall_gain\tall_kwin\tall_n\tall_absent1_gain\tall_absent1_kwin")
for rn in ROWS:
    out = [rn]
    for sel, absent1 in ((MAIN, False), (sorted(ks), False), (sorted(ks), True)):
        g, w = [], []
        for k in sel:
            if k not in ks: continue
            a, b = num(ks[k].get(rn + "_gain_mean")), num(ks[k].get(rn + "_kwin_gain"))
            if a is None:
                if absent1: g.append(1.0); w.append(1.0)
                continue
            g.append(a); w.append(b)
        if absent1:
            out += ["%.3f" % st.geometric_mean(g) if g else "-", "%.3f" % st.geometric_mean(w) if w else "-"]
        else:
            out += ["%.3f" % st.geometric_mean(g) if g else "-", "%.3f" % st.geometric_mean(w) if w else "-", str(len(g))]
    print("\t".join(out))
