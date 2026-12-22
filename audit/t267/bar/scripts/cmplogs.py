#!/usr/bin/env python3
"""cmplogs.py RUNSDIR JOBLIST REF ENGINE... -- per (period, META) job: each ENGINE's run against REF's (audit T267).
Columns: period meta ref_verdict, then per engine: verdict, judge line equal (Y/N), per-call lines (DYNRES/DYNSUMMARY)
equal, whole log byte-equal (gensim's stderr stats line dropped), user CPU s.  Prints a summary per engine at the end."""
import os, re, sys, hashlib
rd, jl, ref = sys.argv[1], sys.argv[2], sys.argv[3]; engs = sys.argv[4:]
def load(e, p, m):
    b = os.path.join(rd, e, 'p%s_m%s' % (p, m))
    try:
        log = open(b + '.log', 'rb').read()
        # gensim's one stderr statistics line ("gensim: N events, ...") is dropped before the byte comparison
        log = b''.join(l for l in log.splitlines(True) if not l.startswith(b'gensim: '))
        judge = open(b + '.judge').read().split('\n')[0]
        tm = open(b + '.time').read().strip().split('\n')[-1]
    except OSError:
        return None
    lines = [l for l in log.decode(errors='replace').split('\n') if l.startswith(('DYNRES', 'DYNSUMMARY'))]
    v = re.search(r'VERDICT (\w+)', judge); u = re.search(r'([\d.]+) user', tm)
    return dict(log=log, judge=judge, lines=lines, verdict=v.group(1) if v else '?', user=float(u.group(1)) if u else None)
jobs = [l.split() for l in open(jl) if l.strip()]
summ = {e: dict(n=0, v=0, j=0, c=0, b=0, cpu=0.0, missing=0) for e in engs}; rcpu = 0.0; rn = 0
print('\t'.join(['period', 'meta', ref] + ['%s\t%s_judge=\t%s_calls=\t%s_bytes=\t%s_cpu' % (e, e, e, e, e) for e in engs] + [ref + '_cpu']))
for p, m in jobs:
    R = load(ref, p, m)
    if R is None:
        print('%s\t%s\tMISSING' % (p, m)); continue
    row = [p, m, R['verdict']]; rcpu += R['user'] or 0; rn += 1
    for e in engs:
        X = load(e, p, m); s = summ[e]
        if X is None:
            row += ['-'] * 5; s['missing'] += 1; continue
        s['n'] += 1; s['cpu'] += X['user'] or 0
        jv = X['judge'] == R['judge']; cl = X['lines'] == R['lines']; by = X['log'] == R['log']
        s['v'] += X['verdict'] == R['verdict']; s['j'] += jv; s['c'] += cl; s['b'] += by
        row += [X['verdict'], 'Y' if jv else 'N', 'Y' if cl else 'N', 'Y' if by else 'N', '%.2f' % (X['user'] or 0)]
    row.append('%.2f' % (R['user'] or 0))
    print('\t'.join(row))
print('# %s: %d runs, user CPU %.1f s (mean %.2f s)' % (ref, rn, rcpu, rcpu / max(rn, 1)))
for e in engs:
    s = summ[e]
    print('# %s vs %s: %d runs (%d missing): verdict same %d, judge line same %d, per-call lines same %d, whole log byte-equal %d; user CPU %.1f s (mean %.3f s)'
          % (e, ref, s['n'], s['missing'], s['v'], s['j'], s['c'], s['b'], s['cpu'], s['cpu'] / max(s['n'], 1)))
