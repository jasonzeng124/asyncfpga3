#!/usr/bin/env python3
"""vcdtx.py VCD [T0_PS T1_PS] -- audit T261: every transition of every dumped signal (name, time ps, value), optionally
only inside [T0, T1]; plus per-signal counts and, for each pulse (a 1 lasting < 20 ns), its width."""
import sys, collections
f = sys.argv[1]; t0 = int(sys.argv[2]) if len(sys.argv) > 2 else None; t1 = int(sys.argv[3]) if len(sys.argv) > 3 else None
ids, scale, t = {}, 1, 0; tx = collections.defaultdict(list)
lines = open(f).read().split("\n"); i = 0
for l in lines:
    s = l.strip()
    if s.startswith("$var"):
        p = s.split(); ids[p[3]] = p[4]
    elif s.startswith("#"):
        t = int(s[1:])
    elif s and s[0] in "01xzXZ" and s[1:] in ids:
        tx[ids[s[1:]]].append((t, s[0]))
    elif s.startswith("b") and " " in s:
        v, k = s.split()
        if k in ids: tx[ids[k]].append((t, v[1:]))
for n, ev in sorted(tx.items()):
    ev2 = [e for e in ev if (t0 is None or e[0] >= t0) and (t1 is None or e[0] <= t1)]
    pulses = [(a[0], b[0] - a[0]) for a, b in zip(ev, ev[1:]) if a[1] == "1" and b[1] == "0" and b[0] - a[0] < 20000]
    print("%-8s %d transitions (%d in window); short 1-pulses %s" % (n, len(ev), len(ev2), pulses[:6]))
    print("   " + " ".join("%d:%s" % e for e in ev2[:40]))
