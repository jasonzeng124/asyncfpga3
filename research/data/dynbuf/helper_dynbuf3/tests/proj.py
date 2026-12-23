#!/usr/bin/env python3
"""proj.py ROUTES OM_TIMES GLS_HIST TIME TIME8 -- projected farm core-hours of one wave (2 cores per task):
row = om route time (median om wall of the same kernel and base front, dynbuf_om, no GLS, no controls)
    + GLS image (200 s, x8 400 s) + rounds x one GLS run (rounds: 1 = the controls' P / P/2 pair, run in parallel;
      2 on a GLS sample row, its own P / P/2 check first); one run = dynedge38's slowest PASS run of the kernel (x8 rows
      the u8 history), else 100 s (x8 600 s). Prints projected and upper-bound (TIME) core-hours."""
import statistics, sys
from collections import defaultdict
rt, omf, gh, T, T8 = sys.argv[1:]
om = defaultdict(list)
for l in open(omf):
    k, fr, s, sec, st = l.rstrip("\n").split("\t")[:5]
    if st.startswith("status=OK"):
        om[(k, fr)].append(float(sec))
omk = defaultdict(list)
for (k, fr), v in om.items():
    omk[k] += v
hist = {}
for l in open(gh):
    k, u, s = l.split("\t"); hist[(k, int(u))] = float(s)
tot = up = 0.0; n = n8 = 0; miss = set(); top = []
for l in open(rt):
    if l.startswith("#"):
        continue
    f = l.rstrip("\n").split("\t")
    k, form, front, tab = f[1], f[3], f[4], f[9]
    x8 = form == "u8"
    base = front.split("/")[-1].split("__")[0]
    v = om.get((k, base)) or omk.get(k)
    if not v:
        miss.add(k); v = [300.0]
    run = hist.get((k, 1 if x8 else 0)) or hist.get((k, 0 if x8 else 1)) or (600.0 if x8 else 100.0)
    rounds = 2 if tab.endswith(",gls") else 1
    sec = statistics.median(v) + (400 if x8 else 200) + rounds * run
    tot += 2 * sec / 3600; up += 2 * (int(T8) if x8 else int(T)) / 60; n += 1; n8 += x8
    top.append((sec, k, form, rounds))
top.sort(reverse=True); nx = [t for t in top if t[2] != "u8"]; print("slowest non-x8: %s" % ", ".join("%s/%s%s %.0f" % (k, fm, "/gls" if r == 2 else "", s) for s, k, fm, r in nx[:3])) if nx else None
print("%s: %d rows (%d x8): projected %.0f core-h, upper bound at TIME %s / x8 %s: %.0f core-h; slowest rows (s): %s%s" % (
    rt.split("/")[-1], n, n8, tot, T, T8, up, ", ".join("%s/%s%s %.0f" % (k, fm, "/gls" if r == 2 else "", s) for s, k, fm, r in top[:4]),
    "; no om history: " + " ".join(sorted(miss)) if miss else ""))
