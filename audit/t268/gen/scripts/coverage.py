#!/usr/bin/env python3
"""coverage.py -- T268 audit, Q3: our-side suite coverage of the gensuite campaign, per route and per kernel, from
routes.tsv (the suite = mkroutes.py's: ours_v30 x2/x4/p8 + ours_u8m x8; part v = the validation routes), routes_x.tsv
(predicted X refusals), and the landed results (my recount: results/recount/tasks.tsv).  Classes per route:
  FULL-SAME     landed, level=full (verdict + per-call lines of every judged run, edge, 2 traces), SAME
  VERDICT-SAME  landed, part c (verdict line only below ship; ship per-call lines by a fresh vvp), SAME
  DIFFERS / NO-CHECK  landed with that status
  PENDING-a / PENDING-c   filed, not landed (part a not started; part c running); +X when routes_x.tsv predicts an X refusal
  REFUSED-census  part R (generator refuses the route at this commit), not filed
  MISSING         no shipped route in the headline
usage: coverage.py RESEARCH_DIR RECOUNT_TASKS_TSV OUTDIR"""
import os, sys
from collections import defaultdict, Counter
RS, TT, OD = sys.argv[1], sys.argv[2], sys.argv[3]
S = os.path.join(RS, 'research/data/speed/gen/suite')
landed = {}
for l in open(TT):
    if l.startswith('#'):
        continue
    f = l.rstrip('\n').split('\t')
    landed[(f[0], f[1])] = f[6]
xr = {}
for l in open(os.path.join(S, 'routes_x.tsv')):
    if l.startswith('#') or not l.strip():
        continue
    f = l.rstrip('\n').split('\t')
    xr[(f[1], f[2])] = f[6]
rows = []
for l in open(os.path.join(S, 'routes.tsv')):
    if l.startswith('#') or not l.strip():
        continue
    f = l.rstrip('\n').split('\t')
    n, p, k, s, form = f[:5]
    if p == 'R':
        c = 'REFUSED-census'
    elif p == '-':
        c = 'MISSING'
    elif (p, n) in landed:
        st = landed[(p, n)]
        c = {'SAME': 'FULL-SAME' if p in 'abv' else 'VERDICT-SAME'}.get(st, st)
    else:
        c = 'PENDING-' + p + ('+X' if (p, n) in xr else '')
    rows.append((p, n, k, s, form, c, f[7].split(' (')[0] if p not in 'R-' else f[7][:80]))
os.makedirs(OD, exist_ok=True)
with open(os.path.join(OD, 'routes_class.tsv'), 'w') as fo:
    fo.write('# part n kernel seed form class source\n')
    for r in rows:
        fo.write('\t'.join(r) + '\n')
suite = [r for r in rows if r[0] != 'v']
val = [r for r in rows if r[0] == 'v']
print('our-side suite routes (parts a b c R -):', len(suite), dict(Counter(r[5] for r in suite)))
print('validation routes (part v):', len(val), dict(Counter(r[5] for r in val)))
byk = defaultdict(list)
for r in suite:
    byk[r[2]].append(r)
with open(os.path.join(OD, 'kernels.tsv'), 'w') as fo:
    fo.write('# kernel routes forms FULL-SAME VERDICT-SAME DIFFERS NO-CHECK pending refused missing best\n')
    for k in sorted(byk):
        c = Counter(r[5] for r in byk[k])
        pend = sum(v for x, v in c.items() if x.startswith('PENDING'))
        best = 'FULL-SAME' if c['FULL-SAME'] else 'VERDICT-SAME' if c['VERDICT-SAME'] else 'pending' if pend else \
            'none'
        fo.write('\t'.join([k, str(len(byk[k])), ','.join(sorted(set(r[4] for r in byk[k]))), str(c['FULL-SAME']),
                            str(c['VERDICT-SAME']), str(c['DIFFERS']), str(c['NO-CHECK']), str(pend),
                            str(c['REFUSED-census']), str(c['MISSING']), best]) + '\n')
ks = sorted(byk)
print('suite kernels:', len(ks))
print('  with >= 1 route FULL-SAME now:', sum(1 for k in ks if any(r[5] == 'FULL-SAME' for r in byk[k])))
print('  with >= 1 route SAME (any level) now:', sum(1 for k in ks if any(r[5] in ('FULL-SAME', 'VERDICT-SAME') for r in byk[k])))
print('  with every route SAME (any level) now:', sum(1 for k in ks if all(r[5] in ('FULL-SAME', 'VERDICT-SAME') for r in byk[k])))
print('  every route REFUSED-census (no check possible at HEAD):', [k for k in ks if all(r[5] == 'REFUSED-census' for r in byk[k])])
print('  some route REFUSED-census:', sorted(set(r[2] for r in suite if r[5] == 'REFUSED-census')))
print('  MISSING:', [(r[2], r[3], r[4]) for r in suite if r[5] == 'MISSING'])
fx = Counter((r[4], r[5]) for r in suite)
print('by form:', dict(sorted(fx.items())))
