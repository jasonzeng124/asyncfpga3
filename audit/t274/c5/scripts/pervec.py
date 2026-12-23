#!/usr/bin/env python3
"""pervec.py RESULTS/REQ SELTASK CTLTASK: per-vector run-1 kernel window (median over draws), sel / ctl, with the vector."""
import glob, re, statistics as st, sys
from collections import defaultdict
def load(d):
    per, vec = defaultdict(list), {}
    for f in sorted(glob.glob(f"{d}/kwinlog_*.txt")):
        pend = []
        for l in open(f):
            x = dict(re.findall(r"(\w+)=(\S+)", l))
            if l.startswith("KWIN "): pend.append(int(x["win"]))
            elif l.startswith("BENCHRES "):
                b = int(x["batch"]); per[b].append(pend[0]); vec[b] = (x["op0"], x["op1"], x["latmin"]); pend = []
    return {b: st.median(v) for b, v in per.items()}, vec
R = sys.argv[1]
for sa, ca in zip(sys.argv[2::2], sys.argv[3::2]):
    a, va = load(f"{R}/{sa}"); c, vc = load(f"{R}/{ca}")
    print(f"tasks {sa}/{ca}")
    for b in sorted(a):
        print(f"  b{b} op0={va[b][0]} op1={va[b][1]} sel {a[b]:.0f} ctl {c[b]:.0f} ratio {a[b]/c[b]:.3f} latmin {va[b][2]}/{vc[b][2]}")
