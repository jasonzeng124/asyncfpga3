#!/usr/bin/env python3
"""guard_ratio.py DB -- how much later the 'must be later' path has to be than the 'must be earlier' one, as a ratio,
under (a) the flow's sizing rule today and (b) the owner's 22:47 sign-off, for one homogeneous arc class at a time
(medians over prjxray-db's arcs of that class; the RC term, equal in all four columns, left out).

(a) the rule (research/tools/auto/auto_size.sh rule(); corner_audit.py; corner_sdf.py), corners merged by max:
    corner 0.31: request delay CHAIN at band 0.20, the data ('rest') at 0.31, guard x1.03 (A-family, a_frac 0.03);
    corner 0.20: both at 0.20, guard x1.03.  Non-chain parts of a request path (C-elements, joins, their wires) are
    'rest': at the SAME band as the data in each corner, so only the 1.03 applies to them.
    rule E: request x0.90 against select x1.10 at one band -> 1.10 / 0.90 = 1.222 (AUTO_GUARD_E=0.90,1.10).
    race_kappa (latch-fed steers): F_min / S_max >= (1 + 0.13) / (1 - 0.13) = 1.299, per prjxray corner.
(b) sign-off: at each corner the later path at the corner's MAX, the earlier at its MIN: SLOW_MAX/SLOW_MIN, FAST_MAX/FAST_MIN.
"""
import json, os, re, statistics as st, sys
db = sys.argv[1]
def v(q, b):
    return q[0] + b * (q[3] - q[0])
cls = {}
ct = None
for f in ("CLBLL_L.sdf", "CLBLM_L.sdf"):
    for ln in open(os.path.join(db, "timings", f)):
        m = re.search(r'CELLTYPE "([^"]+)"', ln)
        if m: ct = m.group(1)
        m = re.search(r'IOPATH (\S+) (\S+) \(([\d.]+)::([\d.]+)\)\(([\d.]+)::([\d.]+)\)', ln)
        if m and ct in ("LUT6", "LUT5"):
            cls.setdefault("LUT", []).append([float(x) for x in m.groups()[2:]])
d = json.load(open(os.path.join(db, "tile_type_INT_L.json")))
for n, p in d["pips"].items():
    if p.get("is_pseudo") != "1":
        cls.setdefault("pip", []).append([float(x) for x in p["src_to_dst"]["delay"]])
print("%-5s %-34s %-34s %-22s" % ("class", "rule: chain-request vs data (max)", "rule: non-chain request vs data",
                                  "sign-off fast / slow"))
for c, qs in cls.items():
    q = [st.median(x[i] for x in qs) for i in range(4)]
    r_chain = max(1.03 * v(q, 0.31) / v(q, 0.20), 1.03)
    r_rest = 1.03
    print("%-5s %-34s %-34s %.3f / %.3f" % (c, "%.3f" % r_chain, "%.3f" % r_rest, q[1] / q[0], q[3] / q[2]))
print("rule E: %.3f   race_kappa 0.13: %.3f   skew.py GUARD_HI/GUARD_LO: %.3f" % (1.10 / 0.90, 1.13 / 0.87, 1.155 / 0.772))
