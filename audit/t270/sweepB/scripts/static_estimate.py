#!/usr/bin/env python3
"""Rough static-vs-static figure from table_u8ms's inputs (NOT the re-based table; that needs kernel-only windows):
ours ship (bench-inclusive, and less 36 ns per call) over Dynamatic cycles x sta_ps (measured band, dyn_sta.py),
with Dynamatic's STA bare and x1.155; also the same with each DSP kernel's Dynamatic STA raised to its own GLS edge
where the edge is above it (the proven-miss floor)."""
import csv, math, statistics as st, collections, sys
H = sys.argv[1]
calls = {l.split()[0]: int(l.split()[1]) for l in open(sys.argv[2]) if l.strip() and not l.startswith("#")}
same = {"digitsum": "digitdiv"}
O = collections.defaultdict(dict); D = collections.defaultdict(dict)
for r in csv.DictReader(open(H + "/ours_u8m.tsv"), delimiter="\t"):
    if r["status"] in ("EDGE", "EDGE-AT-FLOOR"):
        O[same.get(r["kernel"], r["kernel"])].setdefault(r["seed"], float(r["lat_ship"]))
for r in csv.DictReader(open(H + "/dyn_u8ms.tsv"), delimiter="\t"):
    if r["status"] == "OK":
        c = float(r["cycles"]); s = float(r["sta_ps"]); e = float(r["edge_ps"])
        D[same.get(r["kernel"], r["kernel"])].setdefault(r["seed"], (s * c / 1e3, max(s, e) * c / 1e3))
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v))
ks = sorted(k for k in O if k in D)
a, b, c_, d = [], [], [], []
for k in ks:
    o = st.mean(O[k].values()); ok = o - 36.0 * calls[k]
    ds = st.mean(x[0] for x in D[k].values()); df = st.mean(x[1] for x in D[k].values())
    a.append(o / ds); b.append(ok / ds); c_.append(ok / (1.155 * ds)); d.append(ok / (1.155 * df))
print("kernels %d" % len(ks))
print("ours ship (bench-incl) / Dyn cycles x STA(meas band): %.3f" % gm(a))
print("ours ship less 36 ns/call / Dyn STA: %.3f ; / (Dyn STA x 1.155): %.3f ; same with STA floored at its own GLS edge: %.3f" % (gm(b), gm(c_), gm(d)))
