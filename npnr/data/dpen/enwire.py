#!/usr/bin/env python3
"""enwire.py RULEDIR [...]: route-wide latch-enable geometry from the corner SDF: for every C node (*.ctl.u.u) driving >= 3
latch pins (.lat.), the slowest wire to them; prints count, sum, median, p90 (ps)."""
import re, sys, collections, statistics as st
unesc = lambda s: re.sub(r"\\(.)", r"\1", s)
RX = re.compile(r"\((\d+):\d+:\d+\)\s*\((\d+):\d+:\d+\)")
for rd in sys.argv[1:]:
    mx = collections.defaultdict(list)
    for ln in open(rd + "/soak.sdf"):
        if "INTERCONNECT" not in ln or ".ctl.u.u/" not in ln: continue
        f = ln.split(); a, b = unesc(f[1]), unesc(f[2]); m = RX.search(ln)
        if a.rsplit("/", 1)[0].endswith(".ctl.u.u") and ".lat." in b and m:
            mx[a].append(max(int(m.group(1)), int(m.group(2))))
    v = sorted(max(x) for x in mx.values() if len(x) >= 3)
    print("%-48s C nodes %3d  slowest enable wire: sum %6d  med %4d  p90 %4d ps" % (rd[-48:], len(v), sum(v), st.median(v), v[int(0.9 * len(v))]))
