#!/usr/bin/env python3
"""summarize.py OUTDIR -- per kernel/front, from stage2.py's arms_all.tsv / placements.tsv / refused.tsv: arms run, ok,
infeasible, failed (with the first reason), arms whose CBC hit the time limit (T: incumbent used), distinct placements,
model-kind reps, lowest feasible CP per algorithm and where the low / high extension stopped, MILP wall time.
Writes OUTDIR/kernel_summary.tsv and prints totals."""
import collections, os, sys

O = sys.argv[1]
arms = [l.rstrip("\n").split("\t") for l in open(os.path.join(O, "arms_all.tsv")) if l.strip() and not l.startswith("#")]
plc = [l.rstrip("\n").split("\t") for l in open(os.path.join(O, "placements.tsv")) if l.strip() and not l.startswith("#")]
ref = {tuple(l.split("\t")[:2]): l.rstrip("\n").split("\t")[3] for l in open(os.path.join(O, "refused.tsv")) if l.strip() and not l.startswith("#")}
by = collections.defaultdict(list)
for a in arms:
    by[(a[0], a[1])].append(a)
np_ = collections.Counter((p[0], p[1]) for p in plc if p[14] in ("rep", "alt"))
nr = collections.Counter((p[0], p[1]) for p in plc if p[14] == "rep")
rows, tot = [], collections.Counter()
for (k, front), aa in sorted(by.items()):
    form = aa[0][2]
    m = [a for a in aa if a[4] != "on-merges"]
    ok = [a for a in m if a[6] == "ok"]
    inf = [a for a in m if a[6] == "infeasible"]
    bad = [a for a in m if a[6] == "fail"]
    tl = [a for a in ok if "T" in a[11]]
    ws = sum(float(a[10]) for a in ok if a[10] not in ("-", ""))
    lo, hi = {}, {}
    for alg in ("fpga20", "fpl22"):
        cps = sorted(float(a[5]) for a in ok if a[4] == alg)
        ic = sorted(float(a[5]) for a in inf if a[4] == alg)
        lo[alg] = ("%g" % cps[0] if cps else "-") + ("/inf<%g" % ic[-1] if ic else "")
        hi[alg] = "%g" % cps[-1] if cps else "-"
    om = [a for a in aa if a[4] == "on-merges"]
    rows.append((k, front, form, om[0][6] if om else "-", len(m), len(ok), len(inf), len(bad), len(tl), np_[(k, front)], nr[(k, front)],
                 lo["fpga20"], hi["fpga20"], lo["fpl22"], hi["fpl22"], "%.0f" % ws, ref.get((k, front), "-"),
                 (bad[0][3] + ": " + bad[0][16])[:150] if bad else "-"))
    tot.update(arms=len(m), ok=len(ok), inf=len(inf), bad=len(bad), tl=len(tl), plc=np_[(k, front)], rep=nr[(k, front)])
    tot["milp_s"] += ws
with open(os.path.join(O, "kernel_summary.tsv"), "w") as fo:
    fo.write("# kernel\tfront\tform\tom\tmilp_arms\tok\tinfeasible\tfailed\tcbc_timelimit\tplacements\treps\tfpga20_lowCP\t"
             "fpga20_highCP\tfpl22_lowCP\tfpl22_highCP\tmilp_wall_s_sum\trefused\tfirst_failure\n")
    fo.writelines("\t".join(map(str, r)) + "\n" for r in rows)
print("kernel/fronts %d; MILP arms %d: ok %d, infeasible %d, failed %d, CBC time limit %d; placements %d (reps %d); MILP wall %.1f h"
      % (len(rows), tot["arms"], tot["ok"], tot["inf"], tot["bad"], tot["tl"], tot["plc"], tot["rep"], tot["milp_s"] / 3600))
