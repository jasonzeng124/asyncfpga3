#!/usr/bin/env python3
"""Split the u8m headline move (table_v30s 0.829 -> table_u8ms 0.782) into our side and Dynamatic's side, per kernel,
using table38.py's per-kernel means (ours lat_edge mean, Dynamatic edge_ps*cycles mean). Also the same with Dynamatic at
its faster form (dyn_u8mbest)."""
import csv, math, statistics as st, collections, sys
H = sys.argv[1]
def load_o(p):
    d = collections.defaultdict(dict)
    for r in csv.DictReader(open(p), delimiter="\t"):
        if r["status"] in ("EDGE", "EDGE-AT-FLOOR"):
            d["digitdiv" if r["kernel"] == "digitsum" else r["kernel"]].setdefault(r["seed"], float(r["lat_edge"]))
    return d
def load_d(p):
    d = collections.defaultdict(dict)
    for r in csv.DictReader(open(p), delimiter="\t"):
        if r["status"] == "OK":
            d["digitdiv" if r["kernel"] == "digitsum" else r["kernel"]].setdefault(r["seed"], float(r["edge_ps"]) * float(r["cycles"]) / 1e3)
    return d
o30, o8 = load_o(H + "/ours_v30.tsv"), load_o(H + "/ours_u8m.tsv")
d30, d8, d8b, d30b = load_d(H + "/dyn_v30s.tsv"), load_d(H + "/dyn_u8ms.tsv"), load_d(H + "/dyn_u8mbest.tsv"), load_d(H + "/dyn_v30best.tsv")
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v))
ks = sorted(k for k in o8 if k in d8)
lo, ld, lr = [], [], []
print("%-16s %8s %8s %8s %8s %8s" % ("kernel", "ours8/30", "dyn8/30", "r30", "r_u8m", "r_u8m_dynbest"))
for k in ks:
    m = lambda d: st.mean(d[k].values())
    ro, rd = m(o8) / m(o30), m(d8) / m(d30)
    lo.append(ro); ld.append(rd)
    if abs(ro - 1) > 1e-9 or abs(rd - 1) > 1e-9:
        print("%-16s %8.3f %8.3f %8.3f %8.3f %8.3f" % (k, ro, rd, m(o30) / m(d30), m(o8) / m(d8), m(o8) / m(d8b)))
print("geomean over %d kernels: ours u8m/v30 %.4f ; Dynamatic (form-matched) u8m/v30 %.4f ; ratio move %.4f" % (len(ks), gm(lo), gm(ld), gm(lo) / gm(ld)))
print("headline v30 %.4f u8m %.4f ; with Dynamatic's faster form: v30best %.4f u8mbest %.4f" % (
    gm([st.mean(o30[k].values()) / st.mean(d30[k].values()) for k in ks]), gm([st.mean(o8[k].values()) / st.mean(d8[k].values()) for k in ks]),
    gm([st.mean(o30[k].values()) / st.mean(d30b[k].values()) for k in ks if k in d30b]), gm([st.mean(o8[k].values()) / st.mean(d8b[k].values()) for k in ks if k in d8b])))
