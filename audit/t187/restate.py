#!/usr/bin/env python3
"""T187: the v10 headline's ours / Dynamatic ratio restated with Dynamatic at OUR column's corner, from the audit's
own STA of Dynamatic's own routes (summarize.py's per-kernel means), and nothing else changed.

  restate.py HEADLINE_README T187_SUMMARY_TSV

Our column (research/data/fifteen/README.md, flow v10) is P at research's P convention (chains 0.21, LUT / routing
0.288, CARRY4 / F7F8 / FF / RAMB 1.0: fullstack_dump.sh). Dynamatic's figure there = nextpnr's routed period (mean of
the recorded routes) x simulated cycles per iteration. Restated: Dynamatic's period re-timed at the same convention
(bandP column of the summary), x the same cycles per iteration (= the table's figure / nextpnr's mean period, read
from the table and research/data/suite/dynamatic/routed/K/route.txt). Also: Dynamatic at meas, at prjxray SLOW_MAX.
"""
import math
import re
import sys

readme, summ = sys.argv[1], sys.argv[2]
NORATIO = set(sys.argv[3].split(",")) if len(sys.argv) > 3 else set()   # the headline command's --no-ratio list
tab = {}
lines = open(readme).read().split("\n")
start = next(i for i, l in enumerate(lines) if l.startswith("| kernel | status |"))
for l in lines[start + 2:]:
    if not l.startswith("|"):
        break
    c = [x.strip() for x in l.strip("|").split("|")]
    k, status, pcol, dcol, rcol = c[0], c[1], c[4], c[7], c[8]
    m = re.match(r"(?:fit )?([0-9.]+)", pcol)
    d = re.match(r"([0-9.]+) \(measured", dcol)
    r = re.match(r"([0-9.]+)", rcol)
    if status.startswith("PASS") and m and d and r and k not in NORATIO:
        tab[k] = dict(ours=float(m.group(1)), dyn=float(d.group(1)), ratio=float(r.group(1)), fit=pcol.startswith("fit"))
own = {}
hdr = None
for l in open(summ):
    if l.startswith("#"):
        continue
    f = l.rstrip("\n").split("\t")
    if hdr is None:
        hdr = f
        continue
    own[f[0]] = dict(zip(hdr, f))
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v))
rows = []
print("kernel\tours_P_ns\tdyn_table_ns\tratio_table\tdyn_npr_period\tcyc_per_iter\tdyn_bandP_ns\tratio_bandP\tdyn_meas_ns\tratio_vs_dyn_meas\tdyn_xmax_ns\tratio_vs_dyn_xmax")
for k in sorted(tab):
    t = tab[k]
    if k not in own:
        print("%s\t(no own STA)" % k)
        continue
    o = own[k]
    npr = float(o["npr_ns"])
    cyc = t["dyn"] / npr
    bp, ms, xm = float(o["bandP_ns"]) * cyc, float(o["meas_ns"]) * cyc, float(o["xmax_ns"]) * cyc
    rows.append((k, t["ours"] / t["dyn"], t["ours"] / bp, t["ours"] / ms, t["ours"] / xm, t["ratio"]))
    print("%s\t%.2f\t%.2f\t%.2f\t%.3f\t%.3f\t%.2f\t%.3f\t%.2f\t%.3f\t%.2f\t%.3f" % (
        k, t["ours"], t["dyn"], t["ratio"], npr, cyc, bp, t["ours"] / bp, ms, t["ours"] / ms, xm, t["ours"] / xm))
if rows:
    print("# %d kernels. geomean ours/Dynamatic: as tabled %.3f (recomputed from the columns %.3f); Dynamatic at our column's "
          "corner (bandP) %.3f; [mixed corners, for scale only: ours at P convention vs Dynamatic at meas %.3f, at prjxray "
          "SLOW_MAX %.3f]" % (len(rows), gm([r[5] for r in rows]), gm([r[1] for r in rows]), gm([r[2] for r in rows]),
                              gm([r[3] for r in rows]), gm([r[4] for r in rows])))
