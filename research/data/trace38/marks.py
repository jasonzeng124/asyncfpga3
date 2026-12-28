#!/usr/bin/env python3
"""marks.py WORK NET T0_ps T1_ps -- the rises of one named net (routed name from nets.map, without bridge_i.udut.; e.g.
a header mux's output request) in [T0, T1] ps of the dump: the times (from T0) and the intervals between them, with
the intervals counted by value (a steady loop gives one value many times; fid is deterministic)."""
import sys, os, collections
R = os.path.join(os.environ.get("SHARED", ""), "helpers/trace38/wt")
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, net, t0, t1 = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
ids = [p[0] for p in (l.split() for l in open(W + "/nets.map") if not l.startswith("#"))
       if len(p) >= 2 and (p[1] == "bridge_i.udut." + net or p[1] == net)]
if not ids: sys.exit("marks: no net %s in nets.map" % net)
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in ids)
r = sorted(t for n in ids for t, v in ev.get(n, []) if v == "1" and t0 <= t <= t1)
iv = [b - a for a, b in zip(r, r[1:])]
print("# %s (%s): %d rises in [%d, %d]" % (net, ",".join(ids), len(r), t0, t1))
print("# intervals by value (ps x count): " + ", ".join("%d x%d" % kv for kv in collections.Counter(iv).most_common(8)))
for i, t in enumerate(r): print("%10d %+10d %s" % (t, t - t0, ("%8d" % iv[i - 1]) if i else ""))
