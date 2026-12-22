#!/usr/bin/env python3
"""score_fixed.py [REQ] -- the fixed-spec cycle-weight A/Bs (np_cw_a/b, np_cwv_a/b): each task's arms.txt
("NAME sdf=.. P=.. lat=.. verdict=..") on origin/claude/cluster results/np_np_REQ{a,b}/T/. Every weighted arm against
the same task's base: ratio of P and of call latency (lat); geomean over the pairs where both arms have the value and
both are EQUIVALENT; per kernel; how many pairs faster / slower; seed 1's base against the v29 spec's sdf."""
import math, subprocess, sys
from collections import defaultdict
REQ = sys.argv[1] if len(sys.argv) > 1 else "np_np_cw_"
KS = "collatz collatz64 countloop fold64 horner iterative_division lfsrfind quadrec sqrtsub twoloops varshift xorshift".split()
show = lambda ref: subprocess.run(["git", "show", ref], capture_output=True, text=True).stdout
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
arms, notes, repro = {}, [], []
for part, off in (("a", 0), ("b", 24)):
    for i in range(1, 25):
        T = off + i; K = KS[(T - 1) % 12]; S = (T - 1) // 12 + 1
        txt = show("origin/claude/cluster:results/%s%s/%d/arms.txt" % (REQ, part, i))
        res = show("origin/claude/cluster:results/%s%s/%d/result.txt" % (REQ, part, i)).strip()
        if not txt:
            if res:
                notes.append("%-18s s%d %s" % (K, S, res[:150]))
            continue
        for line in txt.splitlines():
            if line.startswith("repro:"):
                repro.append("%-18s %s" % (K, line)); continue
            if "skipped" in line:
                notes.append("%-18s s%d %s" % (K, S, line[:150])); continue
            f = line.split(); d = dict(t.split("=", 1) for t in f[1:] if "=" in t)
            arms[(K, S, f[0])] = d
num = lambda d, k: float(d[k]) if d.get(k, "NA") not in ("NA", "") else None
names = sorted({a for (_, _, a) in arms if a != "base"})
print("%s: %d tasks with arms" % (REQ, len({(k, s) for (k, s, _) in arms})))
for a in names:
    rp, rl, per, nf, ns, ne = [], [], defaultdict(list), 0, 0, 0
    for (K, S, n), d in arms.items():
        if n != a or (K, S, "base") not in arms:
            continue
        b = arms[(K, S, "base")]
        if d.get("verdict") != "EQUIVALENT" or b.get("verdict") != "EQUIVALENT":
            ne += 1; notes.append("%-18s s%d %s verdict %s / base %s" % (K, S, a, d.get("verdict"), b.get("verdict"))); continue
        if num(d, "P") and num(b, "P"):
            rp.append(num(d, "P") / num(b, "P"))
        if num(d, "lat") and num(b, "lat"):
            r = num(d, "lat") / num(b, "lat"); rl.append(r); per[K].append(r)
            nf += r < 0.995; ns += r > 1.005
    print("\n== %s vs base: P geomean %.3f over %d pairs; latency geomean %.3f over %d (faster %d, slower %d, even %d); not EQUIVALENT %d"
          % (a, gm(rp), len(rp), gm(rl), len(rl), nf, ns, len(rl) - nf - ns, ne))
    for K in KS:
        if per[K]:
            print("   %-18s lat %.3f  (%s)" % (K, gm(per[K]), " ".join("%.3f" % r for r in per[K])))
if repro:
    print("\nseed 1 base vs the v29 spec:"); print("\n".join("   " + r for r in repro))
if notes:
    print("\nnotes:"); print("\n".join("   " + n for n in notes))
