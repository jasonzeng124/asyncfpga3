#!/usr/bin/env python3
"""cmp.py DIR -- per route, the board's summed per-call cycles (item 62's board.log BENCHRES cycles=, board_sums.tsv)
over the measured-band GLS's (mb_v14s234 rows.tsv, bench_gate.sh's `cycles N` = the same sum over the same batches)."""
import re, statistics as st, collections, sys
d = sys.argv[1] if len(sys.argv) > 1 else "."
g = {}
for l in open(f"{d}/gls_rows.tsv"):
    f = l.rstrip("\n").split("\t"); m = re.search(r"cycles (\d+)", f[2])
    if m: g[(f[0], f[1])] = int(m.group(1))
b = {}
for l in open(f"{d}/board_sums.tsv"):
    ks, s = l.split("\t"); s = s.strip()
    if s: k, se = ks.rsplit("_s", 1); b[(k, se)] = int(s)
r = {k: b[k] / g[k] for k in g if k in b}
v = sorted(r.values())
print("routes %d: board / GLS median %.4f mean %.4f quartiles %.4f / %.4f range %.4f .. %.4f; board faster on %d"
      % (len(v), st.median(v), st.mean(v), v[len(v) // 4], v[3 * len(v) // 4], v[0], v[-1], sum(x < 1 for x in v)))
byk = collections.defaultdict(list)
for (k, s), x in r.items(): byk[k].append(x)
sp = sorted(max(x) - min(x) for x in byk.values() if len(x) >= 2)
print("kernels with >= 2 seeds: %d; spread across seeds median %.4f, under 0.015 on %d" % (len(sp), st.median(sp), sum(x < 0.015 for x in sp)))
for (k, s), x in sorted(r.items()): print(f"{k}\t{s}\t{x:.4f}")
