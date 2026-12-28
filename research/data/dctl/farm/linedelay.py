#!/usr/bin/env python3
"""linedelay.py WORK INST -- the matched line INST.udly's delay in a GLS dump: per rise of chain.s[0], the time to the
next rise of the last chain.s[k] (the line's elements as named in nets.map); prints the mode and the count of k."""
import os, sys, re, collections
sys.path.insert(0, os.path.join(os.environ["DCTL_R"], "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, inst = sys.argv[1], sys.argv[2]
ids = {}
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) >= 2:
        m = re.fullmatch(r"bridge_i\.udut\." + re.escape(inst) + r"\.udly\.chain\.s\[(\d+)\]", p[1])
        if m: ids[int(m.group(1))] = p[0]
k0, k1 = min(ids), max(ids)
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in (ids[k0], ids[k1]))
r0 = sorted(t for t, v in ev.get(ids[k0], []) if v == "1"); r1 = sorted(t for t, v in ev.get(ids[k1], []) if v == "1")
d = []
j = 0
for t in r0:
    while j < len(r1) and r1[j] < t: j += 1
    if j < len(r1): d.append(r1[j] - t)
c = collections.Counter(d).most_common(3)
print("%s: s[%d] -> s[%d] (%d nets): rise-to-rise mode %s over %d rises" % (inst, k0, k1, len(ids), c, len(d)))
