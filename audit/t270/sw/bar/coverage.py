#!/usr/bin/env python3
"""coverage.py BARDIR REPO -- route universe vs the auditor's table (BARDIR/table.tsv from tally.py).

Route tables are read AT EACH PART'S FARM COMMIT (git show, read-only): suite/routes.tsv (ours parts a b c v R, '-'),
suite/routes_x2.tsv (x2a / x2c / x2r: req task -> route), suite/dyn/routes_dyn.tsv (dyn parts a / v; '# no route' lines).
Checks every task.txt's route against the table row (mapping), fills MISSING tasks' routes, and writes
BARDIR/routes.tsv (one row per route: all classes seen, per part) and BARDIR/coverage.tsv (one row per side, kernel,
form: routes, routes with a full SAME, with only weak SAME, with only NO-CHECK/REFUSED, unresolved DIFFERS, none).
Run: python3 -I coverage.py /tmp/bot/t270/sw/bar /tmp/bot/repo"""
import csv, subprocess, sys, os, collections

BAR, REPO = sys.argv[1], sys.argv[2]
def show(c, p):
    return subprocess.run(['git', '-C', REPO, 'show', '%s:%s' % (c, p)], capture_output=True, text=True).stdout.splitlines()
SU = 'research/data/speed/gen/suite/'
COMMIT = {'gensuite_a': 'b31ce792f7', 'gensuite_b': '17e4f2fe68', 'gensuite_c': '116c4da501', 'gensuite_v': '920108c0fd',
          'gensuite_x2a': '2964d84243', 'gensuite_x2c': '80387e3b99', 'gensuite_x2r': 'e16fce0a4e',
          'gendyn_a1': '702a60bb45', 'gendyn_a2': 'a19d13f47e', 'gendyn_v': '66d64b3813'}
T = list(csv.DictReader(open(os.path.join(BAR, 'table.tsv')), delimiter='\t'))

# the universe
U = collections.OrderedDict()   # key -> dict(side kernel seed form src)
for l in show(COMMIT['gensuite_a'], SU + 'routes.tsv'):
    if l.startswith('#'): continue
    c = l.split('\t')
    if len(c) < 7: continue
    key = c[5] if c[5].endswith('.spec') else 'nospec:%s:%s:%s' % (c[2], c[3], c[4])
    U[key] = dict(side='ours', part=c[1], n=c[0], kernel=c[2], seed=c[3], form=c[4], note='' if c[6] != 'NONE' else 'no reference: ' + c[7] if len(c) > 7 else 'no reference')
dynmiss = []
for l in show(COMMIT['gendyn_a1'], SU + 'dyn/routes_dyn.tsv'):
    if l.startswith('# no route:'):
        dynmiss.append(l[len('# no route: '):]); continue
    if l.startswith('#'): continue
    c = l.split('\t')
    if len(c) < 5: continue
    key = 'dyn:%s:%s:%s:%s' % (c[1], c[2], c[3], c[4])
    U[key] = dict(side='dyn', part=c[1], n=c[0], kernel=c[2], seed=c[3], form=c[4], note='')

# task -> route for MISSING tasks; mapping check for the others
def maproute(part, task):
    t = int(task)
    if part in ('gensuite_a', 'gensuite_b', 'gensuite_c', 'gensuite_v'):
        pl = part[-1]
        for k, u in U.items():
            if u['side'] == 'ours' and u['part'] == pl and u['n'] == str(t): return k
    elif part.startswith('gensuite_x2'):
        for l in show(COMMIT[part], SU + 'routes_x2.tsv'):
            c = l.split('\t')
            if len(c) > 7 and c[0] == part and c[1] == str(t): return c[6]
    else:
        pl = 'v' if part == 'gendyn_v' else 'a'
        for k, u in U.items():
            if u['side'] == 'dyn' and u['part'] == pl and u['n'] == str(t): return k
    return None
bad = []
for r in T:
    m = maproute(r['part'], r['task'])
    if r['spec'] in ('-', ''):
        r['spec'] = m or '-'
        if m in U: r['kernel'], r['seed'], r['form'] = U[m]['kernel'], U[m]['seed'], U[m]['form']
    elif m != r['spec']:
        bad.append('%s/%s task.txt %s, table %s' % (r['part'], r['task'], r['spec'], m))
print('task->route mapping disagreements:', len(bad)); [print('  ' + b) for b in bad[:20]]
nou = sorted({r['spec'] for r in T if r['spec'] not in U})
print('results whose route is not in the universe:', nou)

def best(classes):
    if any(c == 'SAME' for p, c in classes if p != 'gensuite_c'): return 'SAME'
    if any(c == 'SAME' for p, c in classes): return 'SAME-weak(verdicts+ship only)'
    for c in ('DIFFERS', 'FAILED', 'TOOL-FAILED', 'REF-CUT-SHORT', 'REFUSED', 'NO-CHECK'):
        if any(x == c for p, x in classes): return c
    if classes: return 'MISSING'
    return 'NOT-RUN'
def final(classes):
    # the latest part's result per route (x2 parts over a/b/c/v); a MISSING latest result = pending
    x2 = [c for p, c in classes if p.startswith('gensuite_x2')]
    if x2:
        if all(c == 'MISSING' for c in x2): return 'pending'
        return best([(p, c) for p, c in classes if p.startswith('gensuite_x2')])
    b = best(classes)
    return 'pending' if b == 'MISSING' else b
with open(os.path.join(BAR, 'routes.tsv'), 'w') as fo:
    fo.write('side\tpart\tn\tkernel\tseed\tform\tworst_open\tfinal\tresults\tnote\troute\n')
    for k, u in U.items():
        cl = [(r['part'], r['cls'].split(':')[0]) for r in T if r['spec'] == k]
        u['best'] = best(cl); u['final'] = final(cl)
        fo.write('\t'.join([u['side'], u['part'], u['n'], u['kernel'], u['seed'], u['form'], u['best'], u['final'],
                            ' '.join('%s/%s:%s' % (r['part'].replace('gensuite_', 'gs_').replace('gendyn_', 'gd_'), r['task'], r['cls'])
                                     for r in T if r['spec'] == k) or '-', u['note'] or '-', k]) + '\n')
# kernel-form pairs
KF = collections.OrderedDict()
for k, u in U.items():
    KF.setdefault((u['side'], u['kernel'], u['form']), []).append(u['best'])
with open(os.path.join(BAR, 'coverage.tsv'), 'w') as fo:
    fo.write('side\tkernel\tform\troutes\tSAME\tweakSAME\tDIFFERS\tREF-CUT-SHORT\tREFUSED\tNO-CHECK\tMISSING\tNOT-RUN\tpair\n')
    for (s, k, f), b in KF.items():
        c = collections.Counter(x.split('(')[0] for x in b)
        pair = 'SAME' if c['SAME'] else ('weak' if c['SAME-weak'] else ('only-NO-CHECK/REFUSED' if (c['REFUSED'] + c['NO-CHECK']) and not (c['DIFFERS'] + c['REF-CUT-SHORT'] + c['MISSING']) else 'open'))
        fo.write('\t'.join([s, k, f, str(len(b))] + [str(c[x]) for x in ('SAME', 'SAME-weak', 'DIFFERS', 'REF-CUT-SHORT', 'REFUSED', 'NO-CHECK', 'MISSING', 'NOT-RUN')] + [pair]) + '\n')
    for m in dynmiss:
        fo.write('dyn\t%s\t-\t0\t0\t0\t0\t0\t0\t0\t0\t0\tno-route(%s)\n' % (m.split(':')[0], m.split(':', 1)[1].strip()))
# totals
for s in ('ours', 'dyn'):
    rs = [u for u in U.values() if u['side'] == s]
    print(s, 'routes', len(rs), 'worst-open', dict(collections.Counter(u['best'] for u in rs)), 'final', dict(collections.Counter(u['final'] for u in rs)))
    for pt in sorted({u['part'] for u in rs}):
        print('   part', pt, dict(collections.Counter(u['final'] for u in rs if u['part'] == pt)))
    pr = [(k, v) for k, v in KF.items() if k[0] == s]
    print(s, 'kernel-form pairs', len(pr), 'with a SAME route', sum(1 for k, v in pr if 'SAME' in v),
          'all routes SAME', sum(1 for k, v in pr if all(x == 'SAME' for x in v)))

# census.tsv (research/data/speed/gen/census.tsv at research HEAD): which census routes have a suite route / a SAME
CEN = os.environ.get('CENSUS', '/tmp/bot/t270/research/research/data/speed/gen/census.tsv')
idx = collections.defaultdict(list)
for k, u in U.items():
    idx[(u['side'], u['kernel'], u['seed'], u['form'])].append(u)
cc = collections.Counter(); unm = collections.defaultdict(list)
for row in csv.DictReader(open(CEN), delimiter='\t'):
    side = 'ours' if row['side'] == 'ours' else 'dyn'
    form = row['form']
    if side == 'ours' and form == 'x8': form = 'u8'
    us = idx.get((side, row['kernel'], row['seed'], form), [])
    if not us:
        cc[(side, 'no-suite-route')] += 1; unm[(side, row['form'])].append('%s s%s' % (row['kernel'], row['seed']))
    else:
        b = sorted({u['best'] for u in us})
        cc[(side, 'route:' + '/'.join(b))] += 1
        if b != ['SAME']: unm[(side, row['form'] + ' not-SAME')].append('%s s%s=%s' % (row['kernel'], row['seed'], '/'.join(b)))
print('census rows by suite status:', dict(cc))
for k, v in sorted(unm.items()): print(' ', k, len(v), ' '.join(v))

# write table.tsv back with MISSING tasks' routes filled from the route tables (at the farm commits)
with open(os.path.join(BAR, 'table.tsv')) as f: cols = f.readline().rstrip('\n').split('\t')
with open(os.path.join(BAR, 'table.tsv'), 'w') as fo:
    fo.write('\t'.join(cols) + '\n')
    for r in T: fo.write('\t'.join(r.get(c, '-') or '-' for c in cols) + '\n')
