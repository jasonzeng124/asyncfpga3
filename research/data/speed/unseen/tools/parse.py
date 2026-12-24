#!/usr/bin/env python3
"""parse.py LOG [OUT.pkl] -- proclog.so's event log -> one record per process life (pid between fork/first exec and exit).
A life: pid, ppid, t0, t1 (None: no exit seen = killed by a signal / not logged), cpu (s, self only, whole life),
segs: [(t, cpu_at_start, exe, argv)] one per image (the first may be ('fork', ...) = the fork child before any exec),
parent: index of the parent's life open at t0 (or None)."""
import sys, pickle

def parse(path):
    lives, open_ = [], {}
    with open(path, 'rb') as f:
        for raw in f:
            line = raw.decode('utf-8', 'replace').rstrip('\n')
            if not line:
                continue
            p = line.split(' ', 5)
            k = p[0]
            try:
                t = int(p[1]) / 1e9; pid = int(p[2]); ppid = int(p[3]); cpu = int(p[4]) / 1e9
            except (ValueError, IndexError):
                continue
            if k == 'F':
                if pid in open_:
                    open_.pop(pid)['t1'] = None     # pid reused before the old life logged an exit
                L = dict(pid=pid, ppid=ppid, t0=t, t1=None, cpu=None, segs=[(t, cpu, 'fork', '')], ch=None, rss=None)
                lives.append(L); open_[pid] = L
            elif k == 'E':
                rest = p[5] if len(p) > 5 else ''
                exe, _, argv = rest.partition(' ')
                argv = argv.split('\x1f')
                L = open_.get(pid)
                if L is None:
                    L = dict(pid=pid, ppid=ppid, t0=t, t1=None, cpu=None, segs=[], ch=None, rss=None)
                    lives.append(L); open_[pid] = L
                L['segs'].append((t, cpu, exe, argv))
            elif k == 'X':
                L = open_.pop(pid, None)
                if L is None:
                    continue
                L['t1'] = t; L['cpu'] = cpu
                try:
                    q = p[5].split(); L['ch'] = int(q[0]) / 1e9; L['rss'] = int(q[1])
                except (IndexError, ValueError):
                    pass
    # parents: the ppid's life open at t0
    bypid = {}
    for i, L in enumerate(lives):
        bypid.setdefault(L['pid'], []).append(i)
    for i, L in enumerate(lives):
        L['parent'] = None
        for j in bypid.get(L['ppid'], []):
            P = lives[j]
            if P['t0'] <= L['t0'] and (P['t1'] is None or P['t1'] >= L['t0'] - 1e-3):
                L['parent'] = j
        L['i'] = i
    return lives

if __name__ == '__main__':
    lives = parse(sys.argv[1])
    if len(sys.argv) > 2:
        with open(sys.argv[2], 'wb') as f:
            pickle.dump(lives, f)
    n = len(lives); ended = sum(1 for L in lives if L['t1'] is not None)
    print(f'{n} lives, {ended} with an exit, self CPU {sum(L["cpu"] or 0 for L in lives):.2f} s')
