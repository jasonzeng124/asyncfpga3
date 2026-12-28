#!/usr/bin/env python3
"""rises.py WORK NETNAME_REGEX [T0_ps T1_ps] -- rise times (ps) of every dumped net whose routed name (nets.map) matches
the regex, in the window, with the interval to the previous rise: the period of a recurring event (a loop trip)."""
import sys, os, re
R = os.path.join(os.environ.get("SHARED", ""), "helpers/prefetch/wt")
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, rx = sys.argv[1], re.compile(sys.argv[2])
t0, t1 = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (0, 10**15)
names = {}
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) >= 2 and not l.startswith("#") and rx.search(p[1]): names[p[0]] = p[1]
ev = load_vcd(W + "/dump.vcd")
for n, nm in sorted(names.items(), key=lambda kv: kv[1]):
    r = [t for t, v in ev.get(n, []) if v == "1" and t0 <= t <= t1]
    if not r: continue
    d = [b - a for a, b in zip(r, r[1:])]
    print("%s (%s): %d rises at %s; intervals ps: %s" % (nm, n, len(r), " ".join(str(t - t0) for t in r[:40]), " ".join(map(str, d[:400]))))
