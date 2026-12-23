#!/usr/bin/env python3
"""bar_counts.py: per-part / per-side route counts for the generator's bar from keep/tally/*.tsv (tally.sh / tally_dyn.sh
outputs: task, farm state, result status, ...).  Ours: final result per route = the x2 part's when the route is in
routes_x2.tsv (HEAD's generator 195dfdd5), else gensuite_a/b/c/v's (generator 184db0e5).  x2c tasks 7 + 8 (quadrec s1
u8, split) are one route (gs_merge.py merges them; here: SAME only if both SAME, else the worse, pending if either is)."""
import os, sys, collections
W = os.environ['SHARED'] + '/helpers/genbar'; K = W + '/keep/tally'; R = sys.argv[1] if len(sys.argv) > 1 else '/tmp/bot/repo'
def tab(n):
    p = K + '/%s.tsv' % n
    d = {}
    if os.path.exists(p):
        for l in open(p):
            f = l.rstrip('\n').split('\t')
            if len(f) > 3: d[f[0]] = f
    return d
ORDER = ['DIFFERS', 'FAILED', 'TOOL-FAILED', 'REF-CUT-SHORT', 'NO-CHECK', 'SAME']
def st(f):
    if f is None: return 'pending'
    s = f[2]
    if s == '-' or not s:
        fs = f[1].split()
        return 'FAILED-preempted' if fs[:1] == ['FAILED'] else ('pending' if not fs or fs[0] in ('RUNNING', 'PENDING', 'COMPLETED') else 'no-result(' + f[1] + ')')
    return s
# our side: routes.tsv parts and x2 mapping
rt = [l.rstrip('\n').split('\t') for l in open(R + '/research/data/speed/gen/suite/routes.tsv') if not l.startswith('#')]
x2 = [l.rstrip('\n').split('\t') for l in open(R + '/research/data/speed/gen/suite/routes_x2.tsv') if not l.startswith('#')]
X2 = collections.defaultdict(list)   # (part, kernel, seed, form) -> [(req, task)]
for f in x2: X2[(f[2], f[3], f[4], f[5])].append((f[0], f[1]))
T = {n: tab(n) for n in ['gensuite_a', 'gensuite_b', 'gensuite_c', 'gensuite_v', 'gensuite_x2a', 'gensuite_x2c', 'gensuite_x2r']}
REQ = {'a': 'gensuite_a', 'b': 'gensuite_b', 'c': 'gensuite_c', 'v': 'gensuite_v'}
rows = []
for f in rt:
    n, part, k, s, form = f[0], f[1], f[2], f[3], f[4]
    key = (part, k, s, form)
    if part == '-':
        rows.append((part, k, s, form, 'MISSING', '-', 'no reference edge (MISSING in the headline)')); continue
    if key in X2:
        sts = [st(T[q].get(t)) for q, t in X2[key]]
        src = ','.join('%s/%s' % (q.replace('gensuite_', ''), t) for q, t in X2[key])
        if any(x == 'pending' for x in sts): s_ = 'pending'
        elif any(x == 'FAILED-preempted' for x in sts): s_ = 'FAILED-preempted'
        else: s_ = min(sts, key=lambda x: ORDER.index(x) if x in ORDER else -1)
        gen = '195dfdd5'
        why = ' | '.join(T[q][t][-1][:150] for q, t in X2[key] if T[q].get(t) and T[q][t][-1])
    else:
        q = REQ[part]; s_ = st(T[q].get(n)); src = '%s/%s' % (part, n); gen = '184db0e5'; why = ''
    rows.append((part, k, s, form, s_, gen, src + ((' ' + why) if why else '')))
print('## Ours (routes.tsv: %d rows) -- final status per route' % len(rows))
c = collections.Counter((r[0], r[4], r[5]) for r in rows)
parts = ['a', 'b', 'c', 'v', 'R', '-']
stats = sorted(set(r[4] for r in rows), key=lambda x: (ORDER + ['FAILED-preempted', 'pending', 'MISSING']).index(x) if x in ORDER + ['FAILED-preempted', 'pending', 'MISSING'] else 99)
print('| part | routes | ' + ' | '.join(stats) + ' |'); print('|---' * (2 + len(stats)) + '|')
for p in parts:
    pr = [r for r in rows if r[0] == p]
    cells = []
    for s_ in stats:
        a = c[(p, s_, '195dfdd5')]; b = c[(p, s_, '184db0e5')]; m = c[(p, s_, '-')]
        txt = []
        if a: txt.append('%d' % a)
        if b: txt.append('%d old-gen' % b)
        if m: txt.append('%d' % m)
        cells.append(' + '.join(txt) if txt else '')
    print('| %s | %d | %s |' % (p, len(pr), ' | '.join(cells)))
tot = collections.Counter(r[4] for r in rows)
print('| all | %d | %s |' % (len(rows), ' | '.join(str(tot[s_]) for s_ in stats)))
print('\n(old-gen = SAME at full level on generator 184db0e5, gensuite_a/b/v, not rerun on HEAD\'s 195dfdd5)\n')
print('Not SAME (ours):')
for r in rows:
    if r[4] != 'SAME': print('- %s %s s%s %s: %s [%s] %s' % (r[0], r[1], r[2], r[3], r[4], r[5], r[6]))
# Dynamatic
print('\n## Dynamatic (routes_dyn.tsv) -- status per route')
dr = [l.rstrip('\n').split('\t') for l in open(R + '/research/data/speed/gen/suite/dyn/routes_dyn.tsv') if not l.startswith('#')]
D = {n: tab(n) for n in ['gendyn_a1', 'gendyn_a2', 'gendyn_v']}
drows = []
for f in dr:
    n, part, k, s, form = f[0], f[1], f[2], f[3], f[4]
    q = 'gendyn_v' if part == 'v' else ('gendyn_a1' if int(n) <= 75 else 'gendyn_a2')
    t = D[q].get(n)
    drows.append((part, k, s, form, st(t), '%s/%s' % (q, n), (t[-1][:150] if t else '')))
dc = collections.Counter((r[0], r[4]) for r in drows)
dst = sorted(set(r[4] for r in drows), key=lambda x: (ORDER + ['FAILED-preempted', 'pending']).index(x) if x in ORDER + ['FAILED-preempted', 'pending'] else 99)
print('| part | routes | ' + ' | '.join(dst) + ' |'); print('|---' * (2 + len(dst)) + '|')
for p in ['a', 'v']:
    print('| %s | %d | %s |' % (p, sum(1 for r in drows if r[0] == p), ' | '.join(str(dc[(p, s_)] or '') for s_ in dst)))
dt = collections.Counter(r[4] for r in drows)
print('| all | %d | %s |' % (len(drows), ' | '.join(str(dt[s_]) for s_ in dst)))
print('\nNot SAME, not pending (Dynamatic):')
for r in drows:
    if r[4] not in ('SAME', 'pending'): print('- %s %s s%s %s: %s [%s] %s' % r)
