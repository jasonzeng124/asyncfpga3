#!/usr/bin/env python3
"""forkstats.py EVLOG... -- per fork child of corner_audit.py (proclog2.so log): life, cpu, utime, stime, minflt;
and the parent's own numbers. Fork children = F lives that never exec, whose parent runs corner_audit.py."""
import sys, statistics as st
for path in sys.argv[1:]:
    E, F, X = {}, {}, {}
    for ln in open(path, 'rb'):
        p = ln.decode('utf-8', 'replace').rstrip('\n').split(' ', 5)
        k, t, pid, ppid, cpu = p[0], int(p[1]) / 1e9, int(p[2]), int(p[3]), int(p[4]) / 1e9
        if k == 'E':
            E[pid] = (t, ppid, p[5] if len(p) > 5 else '')
        elif k == 'F':
            F[pid] = (t, ppid)
        elif k == 'X':
            q = [int(x) for x in p[5].split()]
            X[pid] = dict(t=t, cpu=cpu, ch=q[0] / 1e9, rss=q[1], ut=q[2] / 1e6, stt=q[3] / 1e6, minflt=q[4], majflt=q[5])
    parents = [pid for pid, e in E.items() if 'corner_audit.py' in e[2] and e[2].split(' ')[0].rsplit('/', 1)[-1].startswith('python')]
    for par in parents:
        kids = [pid for pid, f in F.items() if f[1] == par and pid not in E and pid in X]
        lif = [X[k]['t'] - F[k][0] for k in kids]
        cpu = [X[k]['cpu'] for k in kids]; ut = [X[k]['ut'] for k in kids]; stt = [X[k]['stt'] for k in kids]
        mf = [X[k]['minflt'] for k in kids]
        P = X.get(par)
        print('%s: parent pid %d: cpu %.1f s (user %.1f sys %.1f, minflt %d, maxrss %d MB), children-reaped cpu %.1f s' % (
            path, par, P['cpu'], P['ut'], P['stt'], P['minflt'], P['rss'] // 1024, P['ch']))
        print('  forks %d: cpu sum %.1f s (user %.1f, sys %.1f = %.0f %%); per fork median: life %.2f s, cpu %.3f s, user %.3f, sys %.3f, minflt %d (%.0f MB touched)' % (
            len(kids), sum(cpu), sum(ut), sum(stt), 100 * sum(stt) / max(sum(cpu), 1e-9), st.median(lif), st.median(cpu),
            st.median(ut), st.median(stt), st.median(mf), st.median(mf) * 4 / 1024))
        print('  sys per minor fault %.2f us (sum sys / sum minflt); forks < 2 s: %d, their cpu %.1f s' % (
            1e6 * sum(stt) / max(sum(mf), 1), sum(1 for l in lif if l < 2), sum(c for c, l in zip(cpu, lif) if l < 2)))
