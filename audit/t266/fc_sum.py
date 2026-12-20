#!/usr/bin/env python3
"""T266: summary of fc_all.sh output (fusion_caps.py lines): runs by status; fixtures whose fusion differs at caps 64 vs
128 under some of the 64 flag combinations (and under the flow's own: cd0.ff1.cf1.dd0.rf2.sf1); fallbacks at 64 / 128.
usage: fc_sum.py FILE"""
import collections, gzip, sys
op = gzip.open if sys.argv[1].endswith(".gz") else open
R = collections.defaultdict(list); st = collections.Counter()
for l in op(sys.argv[1], "rt"):
    p = [x.strip() for x in l.split(" | ")]
    if len(p) < 7: continue
    n, c = p[0].split("|"); s = p[1].split()[0]; st[s] += 1
    R[n].append((c, s, int(p[4].split()[1]), int(p[5].split()[1]), int(p[6].split()[1])))
print("runs", sum(st.values()), dict(st), "fixtures", len(R))
FLOWC = "cd0.ff1.cf1.dd0.rf2.sf1"
for n in sorted(n for n, v in R.items() if any(x[2] for x in v)):
    v = R[n]; fl = [x for x in v if x[0] == FLOWC]
    print(f"  DIFF {n:34s} combos {sum(1 for x in v if x[2])}/{len(v)}: {' '.join(x[0] for x in v if x[2])}; flow combo diff={fl[0][2] if fl else '-'}")
print("fallback at 128, not at 64:", [(n, c) for n, v in R.items() for c, s, d, a, b in v if b and not a])
print("fallback at 64 and 128:", sorted({(n, c) for n, v in R.items() for c, s, d, a, b in v if a and b}))
print("fallback at 64 only:", sorted({n for n, v in R.items() for c, s, d, a, b in v if a and not b}))
