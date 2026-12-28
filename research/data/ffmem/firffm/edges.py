#!/usr/bin/env python3
"""edges.py WORK T0_ps T1_ps NET... -- every edge (rise R / fall F) of the named nets (routed names from nets.map, without
the bridge_i.udut. prefix) in [T0, T1] ps of the dump, merged in time order: which events of one trip come when."""
import sys, os
R = os.environ.get("REPO", "/tmp/bot/tmp/firffm/wt_ffm")   # firffm: the arm worktree (flow v30 tools), was trace37's wt
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, t0, t1 = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]); want = sys.argv[4:]
names = {}
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) >= 2 and not l.startswith("#"):
        nm = p[1][len("bridge_i.udut."):] if p[1].startswith("bridge_i.udut.") else p[1]
        if nm in want: names[p[0]] = nm
ev = load_vcd(W + "/dump.vcd"); out = []
for n, nm in names.items():
    for t, v in ev.get(n, []):
        if t0 <= t <= t1 and v in "01": out.append((t, nm, "R" if v == "1" else "F"))
for t, nm, e in sorted(out): print("%12d %+9d  %s %s" % (t, t - t0, e, nm))
