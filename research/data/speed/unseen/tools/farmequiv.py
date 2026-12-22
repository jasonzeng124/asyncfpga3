#!/usr/bin/env python3
"""farmequiv.py LIVES.pkl -- E[unseen] share by source group for sampler periods P = 2 s x s (s = how much longer a
process lived here than on the farm: a life L here is L/s on the farm, and E[unseen] scales as with P*s)."""
import sys, pickle, os
lives = pickle.load(open(sys.argv[1], 'rb'))
def argv(L):
    s = [x for x in L['segs'] if x[2] != 'fork']
    return s[-1][3] if s else []
def exe(L):
    s = [x for x in L['segs'] if x[2] != 'fork']
    return os.path.basename(s[-1][2]) if s else 'fork'
def anc(L):
    p = L['parent']
    while p is not None:
        yield lives[p]; p = lives[p]['parent']
ppL = next(L for L in lives if any(a.endswith('phase_prof.py') for a in argv(L)))
a = argv(ppL); rp = int(a[[i for i, x in enumerate(a) if x.endswith('phase_prof.py')][0] + 1])
w0, w1 = ppL['t0'], ppL['t1']
root = max((L for L in lives if L['pid'] == rp and L['t0'] <= w0), key=lambda L: L['t0'])
W = [L for L in lives if L is not ppL and w0 <= L['t0'] <= w1 and any(x is root for x in anc(L))]
def grp(L):
    if exe(L) == 'fork':
        par = next((x for x in anc(L) if exe(x) != 'fork'), None)
        return 'rule forks' if par is not None and any('corner_audit.py' in y for y in argv(par)) else 'bash forks'
    if any('race_mc.py' in y for y in argv(L)): return 'race_mc'
    return 'other python' if exe(L).startswith('python') else 'other binaries'
tot = sum(L['cpu'] or 0 for L in W)
pre = sum(L['cpu'] or 0 for L in lives if L['t1'] and L['t1'] < w0)
print('window CPU %.0f s; CPU of lives that ended before phase_prof started (toolchain.sh etc.) %.0f s' % (tot, pre))
for s in (1.0, 1.59, 2.25):
    P = 2.0 * s
    g = {}
    for L in W:
        C = L['cpu'] or 0
        if not L['t1']:
            continue
        l = L['t1'] - L['t0']
        e = C * (1 - l / (2 * P)) if l < P else C * P / (2 * l)
        g[grp(L)] = g.get(grp(L), 0) + e
    E = sum(g.values())
    print('s %.2f (P_eff %.1f s): E[unseen] %.0f = %.0f %% of the window CPU; by group: %s' % (
        s, P, E, 100 * E / tot, ', '.join('%s %.0f %%' % (k, 100 * v / E) for k, v in sorted(g.items(), key=lambda x: -x[1]))))
