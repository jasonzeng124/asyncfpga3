#!/usr/bin/env python3
"""mktasks.py RAW_PKL OUTDIR -- one directory per recorded Dynamatic edge task (every results/{dynedge38*,val_dyn*}/T with
sweep_sorted.tsv + edge.txt): rec.tsv (the recorded rows), edge_row.txt (edge.txt's TSV row), sta (edge.txt columns
3-7), J (the DYN38_J today's replay reproduces it with, from replay.py; 4 if none), and B/, the fake build dir
edge38.sh reads (route.txt, pnr.log giving the recorded nextpnr_ps, vec.exp with the recorded call count, est.txt
giving the recorded cycles_sum)."""
import os, pickle, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)) + "/..")
os.environ.setdefault("REPLAY_RAW", sys.argv[1])
from replay import load_dyn, dyn_policy
RAW = pickle.load(open(sys.argv[1], "rb"))["files"]
out = sys.argv[2]
n = 0
for t in load_dyn():
    p = "results/%s/%s/" % (t["req"], t["tid"])
    row = RAW[p + "edge.txt"].strip().splitlines()[-1].split("\t")
    J = None
    for j in (4, 8, 2, 6, 3, 5, 1):
        r = dyn_policy(t, j, "today", "today")
        if not r["unknown"] and set(r["r"].tested) == set(t["rec"]) and r["E"] == t["E"] and r["FF"] == t["FF"]:
            J = j; break
    d = os.path.join(out, "%s_%s" % (t["req"], t["tid"]))
    os.makedirs(d + "/B/route", exist_ok=True); os.makedirs(d + "/B/gls", exist_ok=True)
    open(d + "/rec.tsv", "w").write("".join(l + "\n" for l in RAW[p + "sweep_sorted.tsv"].splitlines() if l.strip()))
    open(d + "/edge_row.txt", "w").write("\t".join(row) + "\n")
    open(d + "/sta", "w").write(" ".join(row[2:7]) + "\n")
    open(d + "/J", "w").write("%d\n" % (J or 4))
    open(d + "/reproduced", "w").write("yes\n" if J else "no\n")
    pn = float(row[2]); F = 1e6 / pn
    assert "%.1f" % (1e6 / float(repr(F))) == row[2], (d, row[2])
    open(d + "/B/route/route.txt", "w").write("%s seed %s\n" % (row[0], row[1]))
    open(d + "/B/route/pnr.log", "w").write("Info: Max frequency for clock 'clk': %r MHz (PASS at 1.00 MHz)\n" % F)
    open(d + "/B/route/dynsil_top.sdf", "w").write("")
    open(d + "/B/gls/xray.sdf", "w").write("")
    open(d + "/B/vec.exp", "w").write("0\n" * int(row[10]))
    open(d + "/B/est.txt", "w").write("  call 0 args stub cycles %s\n" % row[16])
    n += 1
print(n, "tasks written to", out)
