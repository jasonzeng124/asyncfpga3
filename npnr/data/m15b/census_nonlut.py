#!/usr/bin/env python3
"""census_nonlut.py XRAY_SDF -- m15b check b's static side: per non-SLICE_LUTX cell type of the route's xray SDF, the
outputs with two or more in-arcs from their own instance (IOPATH) and how many of those have in-arcs of different
value (the first value of the first triple, and the third: the corners' MIN / MAX ends) -- where elem_arc on every
through-cell hop could charge a hop less than its own arc.  SLICE_LUTX for comparison."""
import collections, re, sys
cell = None
arcs = collections.defaultdict(lambda: collections.defaultdict(list))   # (type, inst) -> out -> [(lo, hi)]
for ln in open(sys.argv[1]):
    m = re.search(r'\(CELLTYPE "([^"]*)"\)', ln)
    if m:
        typ = m.group(1)
        continue
    m = re.search(r"\(INSTANCE ([^)]*)\)", ln)
    if m:
        cell = (typ, m.group(1))
        continue
    m = re.search(r"\(IOPATH (\S+) (\S+) \((\d+):\d+:(\d+)\)", ln)
    if m and cell:
        arcs[cell][m.group(2)].append((int(m.group(3)), int(m.group(4))))
tot = collections.defaultdict(collections.Counter)
for (typ, inst), outs in arcs.items():
    tot[typ]["cells"] += 1
    for o, v in outs.items():
        if len(v) < 2:
            continue
        tot[typ]["outs_multi"] += 1
        tot[typ]["outs_differ"] += len(set(v)) > 1
print("  ".join("%s: %d cells, %d outputs with >= 2 own in-arcs, %d of them differing" % (
    t, c["cells"], c["outs_multi"], c["outs_differ"]) for t, c in sorted(tot.items()) if c["outs_multi"]))
