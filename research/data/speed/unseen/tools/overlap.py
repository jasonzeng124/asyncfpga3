#!/usr/bin/env python3
"""overlap.py LIVES.pkl KEYSUBSTR -- for each life whose last image's argv contains KEYSUBSTR: its wall, its subtree's
CPU, and the CPU of everything else of the task that overlapped it (prorated by overlap): is the task's 2nd core idle?"""
import sys, pickle
lives = pickle.load(open(sys.argv[1], 'rb')); key = sys.argv[2]
def argv(L):
    s = [x for x in L['segs'] if x[2] != 'fork']
    return ' '.join(s[-1][3]) if s else ''
def anc(L):
    p = L['parent']
    while p is not None:
        yield p; p = lives[p]['parent']
tgt = [L for L in lives if key in argv(L) and argv(L).split(' ')[0].rsplit('/', 1)[-1].startswith('python') and L['t1']]
tot_w = tot_o = tot_s = 0
for T in tgt:
    a, b = T['t0'], T['t1']
    i = lives.index(T)
    sub = oth = 0.0
    for L in lives:
        if L['t1'] is None or L['cpu'] is None or L['t1'] <= a or L['t0'] >= b or 'phase_prof' in argv(L):
            continue
        if L is T or i in set(anc(L)):
            sub += L['cpu']; continue
        if lives.index(L) in set(anc(T)):
            continue
        life = max(L['t1'] - L['t0'], 1e-6)
        ov = min(b, L['t1']) - max(a, L['t0'])
        oth += L['cpu'] * ov / life
    tot_w += b - a; tot_o += oth; tot_s += sub
    print('%-60s wall %6.1f s  own subtree cpu %6.1f s  others overlapping %6.1f cpu-s (%.2f cores)' % (
        argv(T)[-60:], b - a, sub, oth, oth / (b - a)))
print('TOTAL wall %.0f s, own cpu %.0f s, others %.0f cpu-s (%.2f cores busy beside it)' % (tot_w, tot_s, tot_o, tot_o / max(tot_w, 1e-9)))
