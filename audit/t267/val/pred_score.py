#!/usr/bin/env python3
"""pred_score.py RECOMPUTED_TXT -- audit T267: score research/data/validation/README.md's PREDICTION (cda31b6ec1, unchanged
at HEAD) against the recomputed per-kernel ratios: per-kernel range hits, the set-level claims, and the prediction's own
point values restricted to the kernels that got a ratio (like for like)."""
import math, statistics as st, sys
PRED = {"fibcall": (1.55, 1.30, 1.85), "prime": (0.50, 0.35, 0.75), "usqrt": (1.30, 1.05, 1.60), "bit_count": (1.40, 1.15, 1.70),
        "modul64": (1.50, 1.25, 1.80), "xbingcd": (1.50, 1.25, 1.80), "crcu8": (1.40, 1.10, 1.80), "expint": (0.40, 0.25, 0.65),
        "test_constant_array": (0.65, 0.45, 0.95), "test_memory_10": (1.30, 1.00, 1.60), "test_memory_12": (1.30, 0.95, 1.70),
        "test_memory_18": (0.50, 0.35, 0.75), "matrix": (0.55, 0.40, 0.80), "if_loop_3": (0.35, 0.20, 0.60),
        "crc32buf": (1.00, 0.70, 1.30), "edn_fir": (0.70, 0.50, 0.90), "ns_search": (1.10, 0.85, 1.40),
        "countnegative": (1.15, 0.90, 1.45)}   # the 18 predicted to have a row (matvec predicted refused)
R = {}
sec = None
for l in open(sys.argv[1]):
    if l.startswith("## "):
        sec = l.strip(); continue
    f = l.rstrip("\n").split("\t")
    if sec == "## per kernel, matched" and len(f) > 5 and f[5] not in ("-", "ratio"):
        R[f[0]] = float(f[5])
g = lambda v: math.exp(sum(map(math.log, v)) / len(v))
inr = {k: ("in" if PRED[k][1] <= r <= PRED[k][2] else ("below" if r < PRED[k][1] else "above")) for k, r in R.items()}
for k in sorted(R, key=R.get):
    print("%-15s measured %.3f  predicted %.2f (%.2f-%.2f)  %s" % (k, R[k], *PRED[k], inr[k]))
print("in range: %d of %d (%s); above: %d; below: %d" % (sum(v == "in" for v in inr.values()), len(R),
      ", ".join(k for k in sorted(R) if inr[k] == "in"), sum(v == "above" for v in inr.values()), sum(v == "below" for v in inr.values())))
pa = [PRED[k][0] for k in PRED]
pm = [PRED[k][0] for k in R]
print("PREDICTION's points over its 18 kernels: geomean %.3f median %.3f faster/slower %d/%d (1.00 = %d)" % (
    g(pa), st.median(pa), sum(x < 1 for x in pa), sum(x > 1 for x in pa), sum(x == 1 for x in pa)))
print("PREDICTION's points over the %d kernels that got a ratio: geomean %.3f median %.3f faster/slower %d/%d (1.00 = %d); w/o 4 smallest %.3f" % (
    len(pm), g(pm), st.median(pm), sum(x < 1 for x in pm), sum(x > 1 for x in pm), sum(x == 1 for x in pm), g(sorted(pm)[4:])))
v = sorted(R.values())
print("measured over the same %d: geomean %.3f median %.3f faster/slower %d/%d above1.5 %d w/o 4 smallest %.3f" % (
    len(v), g(v), st.median(v), sum(x < 1 for x in v), sum(x > 1 for x in v), sum(x > 1.5 for x in v), g(v[4:])))
