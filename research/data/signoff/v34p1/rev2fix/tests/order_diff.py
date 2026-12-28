#!/usr/bin/env python3
"""order_diff.py A.sdf B.sdf -- arcs whose (FAST_MIN, SLOW_MIN, SLOW_MAX, FAST_MAX) differ between two xray SDFs of one route
(here: xray_delay.py as is vs with research/data/static/patches/dynsta/xray_delay.patch's ORDER rule on): count, and per
column the change (B - A) range; how many of the changed arcs had FAST_MIN > FAST_MAX in A."""
import re, sys, collections
RE = re.compile(r"\((INTERCONNECT|IOPATH)\s+(\S+)\s+(\S+)\s+\((-?\d+):(-?\d+):(-?\d+)\).*?FAST_MAX (-?\d+)")
def load(p):
    d, inst = {}, None
    for ln in open(p):
        m = re.search(r"\(INSTANCE\s+(\S*)\s*\)", ln)
        if m: inst = m.group(1)
        m = RE.search(ln)
        if m:
            k = (m.group(1), inst if m.group(1) == "IOPATH" else "", m.group(2), m.group(3))
            d[k] = tuple(int(m.group(i)) for i in (4, 5, 6, 7))
    return d
a, b = load(sys.argv[1]), load(sys.argv[2])
ch = [(k, a[k], b[k]) for k in a if k in b and a[k] != b[k]]
print("arcs %d / %d, changed %d, only in one: %d" % (len(a), len(b), len(ch), len(set(a) ^ set(b))))
names = ("FAST_MIN", "SLOW_MIN", "SLOW_MAX", "FAST_MAX")
for i, n in enumerate(names):
    ds = [y[i] - x[i] for _, x, y in ch if y[i] != x[i]]
    if ds: print("  %s: %d changed, delta %d .. %d" % (n, len(ds), min(ds), max(ds)))
print("  changed arcs inverted (FAST_MIN > FAST_MAX) before: %d, after: %d" % (sum(1 for _, x, _ in ch if x[0] > x[3]),
                                                                            sum(1 for _, _, y in ch if y[0] > y[3])))
print("  kinds:", dict(collections.Counter(k[0] for k, _, _ in ch)))
