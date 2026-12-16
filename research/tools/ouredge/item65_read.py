#!/usr/bin/env python3
"""item65_read.py BQROOT [PREDICTION_TSV] -- read board item 65 (research/data/ouredge/ITEM65.md) and say what it showed.

BQROOT holds one board_suite.sh output directory per role (BQ_OUT=BQROOT/ROLE): BQROOT/ROLE/collatz_sS/{judge.txt,
board.log}. Roles (research/data/ouredge/specs/ROLE/collatz_sS.spec; the rung each role is for a seed is in
PREDICTION_TSV, default research/data/ouredge/prediction.tsv):
  ship   flow v16's shipped route (item 63's bits again, in this session: the baseline)
  ke     the sizing rule's knife edge (measured band, no guard)
  edge   the shortest rung the measured-band GLS passes (the GLS's edge)
  fail   the next rung down: the first the GLS fails
  fail2  the rung after that
  all1   every trimmable kernel line at 1 element: the negative control (the GLS fails it on many calls)
Per (role, seed) one line: ITEM65 role= seed= rung= board=<judge.txt's verdict k/n> gls=<predicted verdict>
ns_iter=<research/tools/suite/vec_slope.py on board.log> iter_vs_ship=<that / the same seed's ship> pred_iter_vs_ship=.
With research/tools/ouredge/board_wide.sh (the same bit on col_wide.hex too: BQROOT/ROLE/collatz_sS_wide/) each line
also carries wide=<that judge's verdict> gls_wide=<predicted> ns_iter_wide=.
Last line: ITEM65_PASS (exit 0) iff the bench did what it must: every ship, ke and edge rung PASS (on col_wide too, where
any col_wide directory exists) and every all1 rung FAIL on col18 (the negative control); else ITEM65_FAIL reason=...
(exit 1). The fail / fail2 rungs are the measurement (where silicon's edge is), never part of the pass."""
import os, re, subprocess, sys

R = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
root = sys.argv[1]
pred = sys.argv[2] if len(sys.argv) > 2 else os.path.join(R, "research/data/ouredge/prediction.tsv")
P = {}
for l in open(pred):
    f = l.rstrip("\n").split("\t")
    if f[0] == "role" or len(f) < 6:
        continue
    P[(f[0], f[1])] = {"rung": f[2], "gls": f[3], "gls_iter": f[4], "pred_vs_ship": f[5],
                       "gls_wide": f[6] if len(f) > 6 else "-"}

def slope(log):
    try:
        o = subprocess.run([sys.executable, os.path.join(R, "research/tools/suite/vec_slope.py"), log],
                           capture_output=True, text=True).stdout
        m = re.search(r"([\d.]+) ns per iteration", o)
        return float(m.group(1)) if m else None
    except OSError:
        return None

def judged(d):
    j = os.path.join(d, "judge.txt")
    if not os.path.exists(j):
        return ("NOT-RUN", None)
    v = open(j).read().split("\n")[0].strip()
    k = v.split()[0] + (" " + v.split()[1] if len(v.split()) > 1 and re.match(r"\d+/\d+", v.split()[1]) else "") if v else "NOT RUN"
    return (k, slope(os.path.join(d, "board.log")) if v.startswith("PASS") else None)

rows, bad = {}, []
for (role, s), p in sorted(P.items(), key=lambda kv: (["ship", "ke", "edge", "fail", "fail2", "all1"].index(kv[0][0]), kv[0][1])):
    rows[(role, s)] = judged(os.path.join(root, role, "collatz_s%s" % s)) + judged(os.path.join(root, role, "collatz_s%s_wide" % s))
any_wide = any(os.path.isdir(os.path.join(root, role, "collatz_s%s_wide" % s)) for (role, s) in P)
for (role, s), (k, ns, kw, nsw) in rows.items():
    p = P[(role, s)]
    base = rows.get(("ship", s), (None, None))[1]
    r = "%.4f" % (ns / base) if ns and base else "-"
    print("ITEM65 role=%s seed=%s rung=%s board=%s gls=%s ns_iter=%s iter_vs_ship=%s pred_iter_vs_ship=%s%s"
          % (role, s, p["rung"], k.replace(" ", ":"), p["gls"], "%.3f" % ns if ns else "-", r, p["pred_vs_ship"],
             " wide=%s gls_wide=%s ns_iter_wide=%s" % (kw.replace(" ", ":"), p["gls_wide"], "%.3f" % nsw if nsw else "-")
             if any_wide else ""))
    if role in ("ship", "ke", "edge") and not k.startswith("PASS"):
        bad.append("%s s%s %s (must PASS)" % (role, s, k))
    if any_wide and role in ("ship", "ke", "edge") and not kw.startswith("PASS"):
        bad.append("%s s%s col_wide %s (must PASS)" % (role, s, kw))
    if role == "all1" and not k.startswith("FAIL"):
        bad.append("negative control all1 s%s %s (must FAIL)" % (s, k))
if bad:
    print("ITEM65_FAIL reason=\"%s\"" % "; ".join(bad))
    sys.exit(1)
print("ITEM65_PASS (every ship / ke / edge rung PASS%s, every all1 rung FAIL)"
      % (" on col18 and col_wide" if any_wide else " on col18; no col_wide run"))
