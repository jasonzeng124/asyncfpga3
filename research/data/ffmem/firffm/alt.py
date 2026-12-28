#!/usr/bin/env python3
"""alt.py WORK HOPS T0 T1 [REF] -- where the two halves of the alternating inner trip differ. For every net that the
hop walk HOPS (calltrace/rawhops output) passes through, plus every bridge_i.udut.*_req net, take its rises and falls in
[T0, T1] ps, assign each to the inner trip that starts at the last rise of REF (default bridge_i.udut.n20_req, mux3's
output = the trip's index), and print per net the offset from its trip's REF rise for even and odd trips (median of
the window) and the odd-even difference. Read-only; trace.py from $REPO (default the arm worktree)."""
import sys, os, bisect, statistics
REPO = os.environ.get("REPO", "/tmp/bot/tmp/firffm/wt_ffm")
sys.path.insert(0, os.path.join(REPO, "research/tools/itercost"))
from trace import Net  # noqa: E402

W, HOPS, T0, T1 = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
REF = sys.argv[5] if len(sys.argv) > 5 else "bridge_i.udut.n20_req"
N = Net(W, os.path.join(REPO, "cells/gls/prims.v"))
want = set()
for l in open(HOPS):
    p = l.split()
    if len(p) >= 6 and not l.startswith("#"): want.add(p[5])
want.add(REF)
ids = {}
for nid, nm in N.name.items():
    if nm in want or (nm.startswith("bridge_i.udut.") and nm.endswith("_req") and ".uport." not in nm
                      and "_uport." not in nm):
        ids[nid] = nm
ev = {}
codes = {}
with open(W + "/dump.vcd") as f:
    for line in f:
        if line.startswith("$var"):
            p = line.split()
            if p[4] in ids: codes.setdefault(p[3], []).append(ids[p[4]])
        elif line.startswith("$enddefinitions"): break
    t = 0
    for line in f:
        c = line[:1]
        if c == "#":
            t = int(line[1:])
            if t > T1: break
            continue
        if t < T0: continue
        if c in "01":
            for nm in codes.get(line[1:].strip(), ()): ev.setdefault(nm, []).append((t, c))
ref = [t for t, c in ev.get(REF, []) if c == "1"]
print(f"# REF {REF}: {len(ref)} rises in [{T0}, {T1}]; intervals {[b - a for a, b in zip(ref, ref[1:])]}")
print(f"# REF rises (ps): {ref}")
rows = []
for nm, e in ev.items():
    for edge in "10":
        off = {0: [], 1: []}
        for t, c in e:
            if c != edge: continue
            k = bisect.bisect_right(ref, t) - 1
            if k < 1 or k >= len(ref) - 1: continue
            off[k % 2].append(t - ref[k])
        if len(off[0]) < 2 or len(off[1]) < 2: continue
        a, b = statistics.median(off[0]), statistics.median(off[1])
        n0, n1 = len(off[0]), len(off[1])
        rows.append((a, nm, "R" if edge == "1" else "F", a, b, b - a, n0, n1, nm in want))
rows.sort()
print(f"{'net':70s} edge  even_off  odd_off  odd-even  n_even n_odd  on_walk")
for _, nm, ed, a, b, d, n0, n1, w in rows:
    print(f"{nm.replace('bridge_i.udut.', ''):70s} {ed}  {a:8.0f} {b:8.0f} {d:9.0f}  {n0:6d} {n1:5d}  {'*' if w else ''}")
