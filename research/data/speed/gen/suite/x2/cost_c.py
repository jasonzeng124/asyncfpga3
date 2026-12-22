#!/usr/bin/env python3
"""cost_c.py CLDIR STATUS ROUTES -- farm cost of part c at FULL level (gs_task.sh v2, GS_LADDER=1: a fresh vvp of every
judged run), per route, from what gensuite_c measured on the farm (CLDIR = results/gensuite_c of origin/claude/cluster).

Model (one route): fixed = the v1 task's elapsed seconds (status.txt) minus its vvp-ship wall (cost.tsv): rebuild, ladder,
rung environments, gcc, the generator's runs, the trace windows.  A fresh vvp of run X costs
vvp_ship_wall * events(X) / events(ship), events = the generator's own event count for that run (gensim.err): vvp's
time follows the events it processes (checked below on c/18, where the audit's local vvp runs are measured).  A run the
generator refused (no event count) is priced at the route's largest priced run.  Wall with J cores: fixed +
max(longest run, sum of runs / J).  Prints one TSV line per route; RUNS_OUT (4th argument): one line per run
(n, run, priced vvp seconds, events or "unpriced", the route's fixed seconds)."""
import os, re, sys
cl, st, routes = sys.argv[1:4]
runs_out = open(sys.argv[4], 'w') if len(sys.argv) > 4 else None   # per run: n run vvp_s (priced) events
el = {}
for l in open(st):
    f = l.split()
    if len(f) >= 5 and f[0].isdigit() and f[4].isdigit():
        el[int(f[0])] = (int(f[4]), f[1])
R = {}
for l in open(routes):
    if l.startswith('#'): continue
    f = l.rstrip('\n').split('\t')
    if f[1] == 'c': R[int(f[0])] = f
print('\t'.join(['n', 'kernel', 'seed', 'form', 'v1_state', 'v1_elapsed_s', 'vvp_ship_wall_s', 'fixed_s', 'runs', 'vvp_sum_s',
                 'vvp_max_s', 'max_run', 'wall_J2_s', 'wall_J4_s', 'note']))
for n in sorted(R):
    k, s, fm = R[n][2], R[n][3], R[n][4]
    d = os.path.join(cl, str(n))
    e, state = el.get(n, (None, 'NA'))
    vs = None
    try:
        for l in open(os.path.join(d, 'cost.tsv')):
            f = l.split('\t')
            if f[0] == 'vvp-ship': vs = float(f[1])
    except OSError:
        pass
    ev = {}
    gd = os.path.join(d, 'g')
    if os.path.isdir(gd):
        for x in sorted(os.listdir(gd)):
            if not re.match(r'.+_m\d$', x): continue
            p = os.path.join(gd, x, 'gensim.err')
            m = None
            if os.path.exists(p):
                m = re.search(r'gensim: (\d+) events', open(p).read())
            ev[x] = int(m.group(1)) if m else None
    runs = [l.split('\t')[0] + '_m' + l.split('\t')[1] for l in open(os.path.join(d, 'rows.tsv'))
            if not l.split('\t')[2].startswith('vvp-')] if os.path.exists(os.path.join(d, 'rows.tsv')) else []
    note = ''
    if not vs or not ev.get('ship_m0') or e is None:
        print('\t'.join(map(str, [n, k, s, fm, state, e, vs, 'NA', len(runs), 'NA', 'NA', 'NA', 'NA', 'NA', 'no farm data'])))
        continue
    pr = {x: vs * ev[x] / ev['ship_m0'] for x in runs if ev.get(x)}
    mx = max(pr.values()) if pr else vs
    for x in runs:
        if x not in pr:
            pr[x] = mx; note += '%s refused/unpriced (priced %d s); ' % (x, mx)
    fixed = e - vs
    if runs_out:
        for x in runs:
            runs_out.write('%d\t%s\t%d\t%s\t%d\n' % (n, x, round(pr[x]), ev.get(x) or 'unpriced', round(fixed)))
    oth = {x: v for x, v in pr.items() if x != 'ship_m0'}
    tot = sum(pr.values()); big = max(pr, key=pr.get)
    w2 = fixed + max(pr[big], tot / 2); w4 = fixed + max(pr[big], tot / 4)
    print('\t'.join(map(str, [n, k, s, fm, state, e, round(vs), round(fixed), len(runs), round(tot), round(pr[big]), big,
                              round(w2), round(w4), note.strip()])))
