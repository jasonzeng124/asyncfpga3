#!/usr/bin/env python3
"""seeds4.py ARMS_DIR -- per region, mean [min-max] of the SLOW_MAX data peak over seeds 1-4 per arm, and arm/base ratios"""
import re, sys, os, math, statistics as st
D = sys.argv[1]
REG = ['uxori7', 'ucmpi1', 'ucmpi2', 'uxori11', 'ushli0', 'umux11', 'ucmpi0', 'uandi0', 'uaddi4', 'ucmpi3']
def peaks(f):
    d = {}; a = False
    for l in open(f):
        if l.startswith('A. '): a = True; continue
        if l.startswith('B. '): a = False
        m = a and re.match(r'^\s+bridge_i\.udut\.(\S+)\s+(\d+) links\s+(\d+) ps\s+req\s+(\d+)\s+peak\s+(\d+)', l)
        if m: d[m.group(1)] = int(m.group(5))
    return d
P = {}
for arm in ('base', 'abc9', 'depth'):
    for s in (1, 2, 3, 4):
        f = os.path.join(D, '%s_s%d' % (arm, s), 'slow_fix', 'tighten_slowmax.log')
        if os.path.exists(f): P[(arm, s)] = peaks(f)
seeds = {a: sorted(s for (x, s) in P if x == a) for a in ('base', 'abc9', 'depth')}
print('seeds:', seeds)
print('%-8s %-24s %-24s %-24s %7s %7s' % ('region', 'base', 'abc9', 'depth', 'abc9/b', 'depth/b'))
lr = {'abc9': [], 'depth': []}
for g in REG:
    cols = []; means = {}
    for a in ('base', 'abc9', 'depth'):
        v = [P[(a, s)][g] for s in seeds[a]]
        means[a] = st.mean(v); cols.append('%6.0f [%5d-%5d]' % (st.mean(v), min(v), max(v)))
    r1 = means['abc9'] / means['base']; r2 = means['depth'] / means['base']
    lr['abc9'].append(math.log(r1)); lr['depth'].append(math.log(r2))
    print('%-8s %-24s %-24s %-24s %7.3f %7.3f' % (g, cols[0], cols[1], cols[2], r1, r2))
sums = {a: [sum(P[(a, s)][g] for g in REG) for s in seeds[a]] for a in seeds}
for a in sums: print('%-5s sum of 10 peaks per seed %s mean %.0f' % (a, sums[a], st.mean(sums[a])))
for a in ('abc9', 'depth'):
    print('%s/base: geomean of region ratios %.3f; ratio of mean sums %.3f' % (a, math.exp(sum(lr[a]) / len(lr[a])), st.mean(sums[a]) / st.mean(sums['base'])))
