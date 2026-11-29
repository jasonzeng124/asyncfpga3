#!/usr/bin/env python3
"""T187 summary: Dynamatic's routed period per kernel at each corner, from the audit's own rebuilds and own STA.

  summarize.py OUTROOT RESEARCH_WT [--meas]   (--meas: also time every xray SDF at item 36's band, cached)

Seeds: those in research's route.txt for the kernel (the routes behind the headline's Dynamatic figure).
Corners (own STA, audit/tools/sta_band.py, on the route's xray_delay.py SDF unless noted):
  nextpnr = nextpnr's own SDF (must equal 1e6 / Fmax);  xmax = prjxray SLOW_MAX;  bandP = research's P convention
  (LUT + wire 0.288, CARRY4 / F7F8 / FF / RAMB 1.0);  meas = item 36 tonight (LUT / wire / FF 0.2305, CARRY4 0.365,
  MUXF7/F8 0.32);  u288 = everything 0.288;  fmin = prjxray FAST_MIN.
"""
import glob
import os
import re
import statistics as st
import subprocess
import sys

OUT, RW = sys.argv[1], sys.argv[2]
MEAS = "--meas" in sys.argv
A = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
STA = os.path.join(A, "tools", "sta_band.py")
rows = []
for d in sorted(glob.glob(os.path.join(OUT, "*", "summary.txt"))):
    k = os.path.basename(os.path.dirname(d))
    txt = open(d).read()
    rec = os.path.join(RW, "research/data/suite/dynamatic/routed", k, "route.txt")
    if not os.path.exists(rec):
        continue
    rseeds = {int(s): float(f) for s, f in re.findall(r"seed (\d+) Fmax ([0-9.]+)", open(rec).read())}
    per = {}
    for m in re.finditer(r"^seed (\d+) Fmax ([0-9.]+) \(research ([0-9.]*)\) nextpnr_period_ps (\d+) own_sta_nextpnr ([0-9.]+) "
                         r"xray_max ([0-9.]+) band_P ([0-9.]+) uniform288 ([0-9.]+) fastmin ([0-9.]+)", txt, re.M):
        s = int(m.group(1))
        if s not in rseeds:
            continue
        f = float(m.group(2))
        v = dict(fmax=f, fmax_r=rseeds[s], npr=1e6 / f, sta=float(m.group(5)), xmax=float(m.group(6)),
                 bandP=float(m.group(7)), u288=float(m.group(8)), fmin=float(m.group(9)))
        if MEAS:
            cache = os.path.join(OUT, k, "route", "meas_%d.txt" % s)
            if not os.path.exists(cache):
                r = subprocess.run(["python3", "-I", STA, os.path.join(OUT, k, "route", "xray_%d.sdf" % s), "--corner", "band",
                                    "--band", "0.2305", "--cell", "CARRY4=0.365,SELMUX2_1=0.32", "--quiet"],
                                   capture_output=True, text=True)
                open(cache, "w").write(r.stdout)
            v["meas"] = float(open(cache).read().split()[1])
        per[s] = v
    if not per:
        continue
    done = "DONE" in txt
    rows.append((k, per, set(rseeds) - set(per), done))

cols = ["npr", "sta", "xmax", "bandP"] + (["meas"] if MEAS else []) + ["u288", "fmin"]
print("kernel\tseeds\tfmax_eq\tsta_eq\t" + "\t".join(c + "_ns" for c in cols) + "\tbandP/npr\txmax/npr" + ("\tmeas/npr" if MEAS else ""))
g_bp, g_xm, g_ms = [], [], []
for k, per, missing, done in rows:
    fe = all(abs(v["fmax"] - v["fmax_r"]) < 0.005 for v in per.values())
    se = max(abs(v["sta"] - v["npr"]) for v in per.values())
    mean = {c: st.mean(v[c] for v in per.values()) for c in cols}
    r_bp, r_xm = mean["bandP"] / mean["npr"], mean["xmax"] / mean["npr"]
    g_bp.append(r_bp); g_xm.append(r_xm)
    line = "%s\t%d%s\t%s\t%.1f\t" % (k, len(per), "" if not missing else "(-%s)" % ",".join(map(str, sorted(missing))),
                                      "yes" if fe else "NO", se)
    line += "\t".join("%.3f" % (mean[c] / 1000) for c in cols) + "\t%.3f\t%.3f" % (r_bp, r_xm)
    if MEAS:
        r_ms = mean["meas"] / mean["npr"]; g_ms.append(r_ms); line += "\t%.3f" % r_ms
    print(line)
gm = lambda v: __import__("math").exp(st.mean(__import__("math").log(x) for x in v))
print("# %d kernels; geomean bandP/nextpnr %.3f (range %.3f-%.3f), xmax/nextpnr %.3f (%.3f-%.3f)%s" % (
    len(rows), gm(g_bp), min(g_bp), max(g_bp), gm(g_xm), min(g_xm), max(g_xm),
    ("; meas/nextpnr %.3f (%.3f-%.3f)" % (gm(g_ms), min(g_ms), max(g_ms))) if MEAS else ""))
