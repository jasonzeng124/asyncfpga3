#!/usr/bin/env python3
"""rowcmp.py HEAD_RULE_DIR PAT_RULE_DIR -- auditor helper c3: signoff_rows.tsv (key, rule, a, b) of two runs of the same
route and corner: rows whose (b) margin moved, sign changes, rows only on one side; gate rows (negative_sized.tsv) diff."""
import sys, collections
def rows(d):
    r = collections.defaultdict(list)
    for l in open(d + '/signoff_rows.tsv').read().splitlines()[1:]:
        f = l.split('\t'); r[(f[0], f[1])].append(int(f[3]))
    return r
def neg(d):
    return set(tuple(l.split('\t')[:3]) for l in open(d + '/negative_sized.tsv').read().splitlines()[1:])
h, p = rows(sys.argv[1]), rows(sys.argv[2])
mv = []; flips = []
for k in sorted(set(h) | set(p)):
    a, b = sorted(h.get(k, [])), sorted(p.get(k, []))
    if a != b:
        mv.append((k, a, b))
        if a and b and min(a) >= 0 > min(b): flips.append((k, a, b))
print('rows: head %d pat %d; moved %d; sign flips (>=0 -> <0) %d' % (sum(map(len, h.values())), sum(map(len, p.values())), len(mv), len(flips)))
for k, a, b in flips: print('  FLIP %-6s %-70s %s -> %s' % (k[1], k[0][:70], a, b))
for k, a, b in mv[:40]:
    d = (min(b) - min(a)) if a and b else None
    print('  moved %-6s %-70s %s -> %s (%s)' % (k[1], k[0][:70], a, b, d))
nh, np_ = neg(sys.argv[1]), neg(sys.argv[2])
print('gate rows: head %d pat %d; only pat: %s; only head: %s' % (len(nh), len(np_), sorted(np_ - nh), sorted(nh - np_)))
