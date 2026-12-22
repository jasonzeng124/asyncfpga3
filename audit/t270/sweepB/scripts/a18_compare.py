#!/usr/bin/env python3
"""Pair a18 rebuilds of Dynamatic's rolled routes (a18test/results*.txt, this helper's) with the image binary's
farm rows of the same (kernel, seed) on the same input (research/data/headline38/dyn.tsv: flow v16, $SHARED/dyn38/front;
two of them rebuilt here byte-equal in sta_ps). Ratio = dyn_sta period at the measured band, a18 / image."""
import re, sys, csv, math, statistics as st, collections, glob
ref = {(r["kernel"], r["seed"]): float(r["sta_ps"]) for r in csv.DictReader(open(sys.argv[1]), delimiter="\t") if r["status"] == "OK"}
a18, img = {}, {}
for f in sys.argv[2:]:
    for l in open(f):
        m = re.match(r"(\S+) s(\d) (\S+) \|.*meas: period_ps ([\d.]+).*smax: period_ps ([\d.]+)", l)
        if not m: continue
        k, s, t, meas, smax = m.group(1), m.group(2), m.group(3), float(m.group(4)), float(m.group(5))
        (a18 if t == "a18" else img)[(k, s)] = (meas, smax)
chk = [(k, img[k][0], ref.get(k)) for k in img]
print("image rebuilds vs farm rows (must be equal):", ["%s s%s %.1f/%s" % (k[0], k[1], a, b) for k, a, b in chk])
by = collections.defaultdict(list)
for k, (meas, smax) in sorted(a18.items()):
    if k in ref:
        by[k[0]].append(meas / ref[k])
allr = []
for k, v in sorted(by.items()):
    allr += v
    print("%-18s seeds %d  a18/image STA at the band: %s  geomean %.3f" % (k, len(v), " ".join("%.3f" % x for x in v), math.exp(st.mean(map(math.log, v)))))
g = [math.exp(st.mean(map(math.log, v))) for v in by.values()]
if g:
    print("kernels %d, routes %d: geomean over kernels %.3f (range %.3f-%.3f); routes faster on a18: %d of %d" % (
        len(g), len(allr), math.exp(st.mean(map(math.log, g))), min(g), max(g), sum(x < 1 for x in allr), len(allr)))
