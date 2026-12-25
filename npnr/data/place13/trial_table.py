#!/usr/bin/env python3
"""trial_table.py [RUNDIR] -- markdown table of the place13 trials from RUNDIR/out/trial_*.summary.txt (eval_trial.sh)
and RUNDIR/trials/*/ (RUNDIR: runs/place13)"""
import glob
import os
import re
import sys

P = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.abspath(__file__))
BASE = {"countloop_s1": (47103, 20246), "varshift_s1": (51370, 18603), "countloop_s2": (46206, 21916),
        "varshift_s2": (49649, 20445)}
KN = {"ctrl": "none (control)", "cnen": "CNODE=1 EN_C=0.5", "cstar": "CNODE=1 EN_C=0.5 HEAP_CSTAR=1",
      "cnode": "CNODE=1", "enc": "EN_C=0.5", "cn25": "CNODE=1 EN_C=0.25", "cn0": "CNODE=1 EN_C=0", "gpo": "GRAPH=<route's flow graph> GRAPH_PLACE_ONLY=1",
      "graph": "GRAPH=<route's flow graph>", "gx2": "GRAPH=<the seed-2 route's flow graph> GRAPH_PLACE_ONLY=1"}
KK = {"cl1": "countloop_s1", "vs1": "varshift_s1", "cl2": "countloop_s2", "vs2": "varshift_s2"}
order = ["cl1_ctrl", "cl1_cnode", "cl1_enc", "cl1_cnen", "cl1_cn25", "cl1_cn0", "cl1_cstar", "cl1_graph", "cl1_gpo", "cl1_gx2", "cl2_cnen", "cl2_cstar",
         "vs1_cnen", "vs1_cstar", "vs1_graph", "vs1_gpo", "vs1_gx2", "vs2_cnen", "vs2_cstar"]
print("| trial | route | knobs | P ps (vs base) | binding loop hs wire (% of P) | rest of P: matched line + cells (vs base) "
      "| base loop's arcs here, like for like | 10 worst cycles: mean hs wire (vs base) | binding stages now | sdf |")
print("|---|---|---|---|---|---|---|---|---|---|")
def top10(f):
    rows = [l.split("\t") for l in open(f).read().strip().split("\n")[1:]]
    rows.sort(key=lambda r: -int(r[1]))
    return sum(int(r[4]) for r in rows[:10]) / min(10, len(rows))


ALLB = {k: top10(os.path.join(P, "out", k + ".channels.tsv")) for k in BASE}
for t in order:
    d = os.path.join(P, "trials", t)
    if not os.path.isdir(d):
        continue
    k = KK[t[:3]]
    kn = KN.get(t[4:], t[4:])
    f = os.path.join(P, "out", "trial_%s.summary.txt" % t)
    if not os.path.exists(f):
        why = "build failed" if os.path.exists(os.path.join(d, "rebuild.log")) and "FAILED" in open(
            os.path.join(d, "rebuild.log")).read() else "not run"
        if os.path.exists(os.path.join(d, "pnr_tail.log")) and "dumped core" in open(os.path.join(d, "pnr_tail.log")).read():
            why = "nextpnr dumped core in router2's second route (after the in-place sizer)"
        if t == "cl1_graph":
            why = "build failed after 128 s, as vs1_graph's (its pnr log was overwritten before trial.sh kept it)"
        print("| %s | %s | %s | %s | | | | | | |" % (t, k, kn, why))
        continue
    s = open(f).read()
    per = int(re.search(r"period (\d+) ps", s).group(1))
    hs = re.search(r"handshake wire (\d+) ps \(([\d.]+) % of P\)", s)
    ref = re.search(r"(\d+) ps here \(([-+\d.]+) % like for like\)", s)
    allc = top10(os.path.join(P, "out", "trial_%s.channels.tsv" % t))
    ch = open(os.path.join(P, "out", "trial_%s.channels.tsv" % t)).read().split("\n")[1].split("\t")
    md5 = open(os.path.join(d, "md5.txt")).read()[:8] if os.path.exists(os.path.join(d, "md5.txt")) else ""
    b = BASE[k]
    rest, rb = per - int(hs.group(1)), b[0] - b[1]
    print("| %s | %s | %s | %d (%+.1f %%) | %s (%s %%) | %d (%+.1f %%) | %s (%s %%) | %d (%+.1f %%) | %s | %s |" % (
        t, k, kn, per, 100.0 * (per - b[0]) / b[0], hs.group(1), hs.group(2), rest, 100.0 * (rest - rb) / rb,
        ref.group(1), ref.group(2), allc,
        100.0 * (allc - ALLB[k]) / ALLB[k], ch[8].replace(",", ", "), md5))
