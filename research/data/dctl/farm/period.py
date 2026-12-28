#!/usr/bin/env python3
"""period.py WORK NET -- every rise of NET (nets.map name, bridge_i.udut. prefix optional) in WORK/dump.vcd; the steady
main-loop iteration = the most frequent interval between consecutive rises (fid is deterministic: a steady loop gives one
value many times). Prints the counts of the most common intervals."""
import sys, os, collections
sys.path.insert(0, os.path.join(os.environ["DCTL_R"], "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, net = sys.argv[1], sys.argv[2]
ids = [p[0] for p in (l.split() for l in open(W + "/nets.map") if not l.startswith("#"))
       if len(p) >= 2 and (p[1] == "bridge_i.udut." + net or p[1] == net)]
if not ids: sys.exit("period: no net %s in nets.map" % net)
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in ids)
r = sorted(t for n in ids for t, v in ev.get(n, []) if v == "1")
iv = [b - a for a, b in zip(r, r[1:])]
c = collections.Counter(iv).most_common(6)
print("# %s (%s): %d rises" % (net, ",".join(ids), len(r)))
print("steady %d ps x%d" % c[0] if c else "steady NA")
print("# intervals (ps x count): " + ", ".join("%d x%d" % kv for kv in c))
