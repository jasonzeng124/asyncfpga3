#!/usr/bin/env python3
"""data_windows.py NAMES TRACE -- on each divide trip: when the quotient's buses change, relative to the handshake that
bounds them.  Per rise of n30_req (link n30's node: its latch passes the divider's z_data = n29_data to mux3's y input):
  n29_data changes (divider output) and n30_data changes (n30's latch output) and n34_data changes (mux3's output),
  each listed as ps after n30_req+, up to the next n30_req+, with the times of n30_req- (link n30's node falls),
  mux3's z_req (n34_req) rise / fall.  A change of n30_data or n34_data while n34_req is high would be a bundling
  violation at mux3's output; a change ~100 ns after n30_req+ would be the rule's A'm path (z_ack -> divider hold OR ->
  enable chain -> datapath) actually carrying a transition."""
import sys, re, bisect, collections
namesf, tracef = sys.argv[1:3]
bus = collections.defaultdict(set); w2n = {}
for l in open(namesf):
    if l.startswith("#"): continue
    w, b, pin, ns = l.rstrip("\n").split("\t")
    for n in ns.split():
        w2n.setdefault(n, w)
        m = re.match(r"(n29_data|n30_data|n34_data)\[\d+\]$", n)
        if m: bus[m.group(1)].add(w)
ev = collections.defaultdict(list)
for l in open(tracef):
    t, w, v = l.split(); ev[w].append((int(t), v))
ch = {b: sorted(t for w in ws for t, v in ev[w]) for b, ws in bus.items()}
E = lambda n, v: [t for t, x in ev[w2n[n]] if x == v]
r30, f30 = E("n30_req", "1"), E("n30_req", "0")
r34, f34 = E("n34_req", "1"), E("n34_req", "0")
for i, t in enumerate(r30):
    t1 = r30[i + 1] if i + 1 < len(r30) else t + 400000
    nf = f30[bisect.bisect_left(f30, t)] - t
    z = [x - t for x in r34 if t <= x < t1][:1]
    zf = [x - t for x in f34 if t <= x < t1][:1]
    print("n30_req+ at %d: n30_req- +%d, n34_req + %s / - %s" % (t, nf, z, zf))
    for b in ("n29_data", "n30_data", "n34_data"):
        xs = [x - t for x in ch[b] if t - 5000 <= x < t1]
        # compress: first/last of bursts separated by > 2 ns
        bursts, cur = [], []
        for x in xs:
            if cur and x - cur[-1] > 2000: bursts.append(cur); cur = []
            cur.append(x)
        if cur: bursts.append(cur)
        print("   %s changes (ps after n30_req+): %s" % (b, " ".join("[%d..%d]x%d" % (c[0], c[-1], len(c)) for c in bursts)))
