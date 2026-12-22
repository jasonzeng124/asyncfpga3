#!/usr/bin/env python3
"""fuzzattr.py SUMMARY.tsv -- attribute every fuzz case that is not SAME / ORDER-only: F3 (a RAMB18 line differs
between vvp and gen), F2 (the run.log lines are the same multiset, only their order differs: RUNT lines), OTHER."""
import sys, os, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tgen import bench_lines
B = '/tmp/bot/t267/gen/fuzz'
cnt = collections.Counter()
other = []
for line in open(sys.argv[1]):
    seed, cl, v, plus = line.rstrip('\n').split('\t')
    if 'VALUE' not in cl and 'LOG' not in cl:
        cnt['SAME/ORDER-only'] += 1
        continue
    d = os.path.join(B, 'fz' + seed)
    lv = bench_lines(open(os.path.join(d, 'v.log')).read())
    lg = bench_lines(open(os.path.join(d, 'g.log')).read())
    if lg == lv:                                    # the difference is in the -faithful run
        lg = bench_lines(open(os.path.join(d, 'gf.log')).read())
    rv = sorted(l for l in lv if l.startswith('RAMB18 '))
    rg = sorted(l for l in lg if l.startswith('RAMB18 '))
    if rv != rg:
        a = 'F3 RAM (%s)' % ('verdict differs: RAMB18 lines on one side only' if bool(rv) != bool(rg) else 'kind/count of RAMB18 lines differs')
    elif sorted(lv) == sorted(lg) and 'VALUE' not in cl:
        a = 'F2 log order only (%s)' % ','.join(sorted(set(l.split()[0] for l, m in zip(lv, lg) if l != m)))
    else:
        a = 'OTHER'
        other.append(seed)
    cnt[a + (' +VALUE' if 'VALUE' in cl else '')] += 1
for k, n in sorted(cnt.items()):
    print('%5d  %s' % (n, k))
if other:
    print('OTHER seeds:', ' '.join(other))
