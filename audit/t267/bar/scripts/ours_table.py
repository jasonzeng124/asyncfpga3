#!/usr/bin/env python3
"""ours_table.py OJ ROLE... -- the our-side reproduction table from ours_judge.sh / ours_gen.sh / ours_vvp.sh / ours_cvc.sh
outputs under OJ.  ROLE: RUNG:META:label (e.g. d4:0:FIRST_FAIL).  Columns: vvp verdict (the kept judge), gen merged and
-faithful (verdict-equivalent outcome, run.log byte-equal to vvp's or not, refusal), CVC committed / fixed prep (verdict,
BENCHRES lines equal to vvp's), CPU user s of the run alone (vvp rerun when made, else '-'; gen; CVC fixed)."""
import os, re, sys

oj = sys.argv[1]

def rd(p, n=1):
    try:
        with open(p, errors='replace') as f:
            return [l.rstrip('\n') for l in f][:n] if n else [l.rstrip('\n') for l in f]
    except OSError:
        return None

def short(v):
    if v is None:
        return '-'
    m = re.match(r'(PASS|FAIL) (\d+/\d+) cycles (\d+)', v)
    if m:
        return '%s %s cyc %s' % m.groups()
    if v.startswith('ValueError') and "'X'" in v:
        return 'X (ValueError on X)'
    if v.startswith('ValueError') and "'x'" in v:
        return "X (ValueError on x)"
    if v.startswith('Traceback'):
        return 'X (Traceback)'
    return v[:40]

def user(p):
    t = rd(p, 0)
    if not t:
        return None
    for l in t:
        m = re.search(r'([\d.]+) wall ([\d.]+) user', l)
        if m:
            return m.group(2)
    return None

def benchres(p):
    t = rd(p, 0)
    return None if t is None else [l for l in t if l.startswith('BENCHRES')]

print('| run | rung | META | vvp | gen (merged) | gen -faithful | CVC committed prep | CVC fixed prep | CPU user s: vvp / gen / CVC fixed |')
print('|---|---|---|---|---|---|---|---|---|')
for role in sys.argv[2:]:
    r, m, lab = role.split(':', 2)
    base = os.path.join(oj, '%s_m%s' % (r, m))
    vv = (rd(os.path.join(base, 'verdict.txt')) or [None])[0]
    vlog = os.path.join(base, 'meas', 'env', 'run.log')
    vb = benchres(vlog)
    cells = []
    for md in ('', '-faithful'):
        g = os.path.join(base, 'gen' + md)
        t = rd(os.path.join(g, 'time.txt'), 0) or []
        rc = [l for l in t if l.startswith('rc ')]
        if not os.path.isdir(g):
            cells.append('-'); continue
        if rc and rc[0] == 'rc 4':
            first = (rd(os.path.join(g, 'run.log')) or [''])[0]
            cells.append('REFUSED (rc 4: %s)' % first[:40]); continue
        a = [l for l in rd(os.path.join(g, 'run.log'), 0) if not l.startswith('gensim: ')]
        b = [l for l in rd(vlog, 0) if not l.startswith('gensim: ')]
        cells.append('log byte-equal' if a == b else 'log DIFFERS')
    for e in ('cvch', 'cvcn'):
        c = os.path.join(oj, 'rerun', '%s_%s_m%s' % (e, r, m))
        cv = (rd(os.path.join(c, 'verdict.txt')) or [None])[0]
        if cv is None:
            cells.append('-'); continue
        cb = benchres(os.path.join(c, 'run.log'))
        same = 'verdict and BENCHRES = vvp' if (cv == vv and cb == vb) else ('**differs**' if not cv.startswith(('ValueError', 'Traceback')) else 'differs (X printed differently)')
        cells.append('%s; %s' % (short(cv), same))
    vu = user(os.path.join(oj, 'rerun', 'vvp_%s_m%s' % (r, m), 'time.txt')) or '-'
    gu = user(os.path.join(base, 'gen', 'time.txt')) or '-'
    cu = user(os.path.join(oj, 'rerun', 'cvcn_%s_m%s' % (r, m), 'time.txt')) or '-'
    print('| %s | %s | %s | %s | %s | %s | %s | %s | %s / %s / %s |' % (lab, r, m, short(vv), cells[0], cells[1], cells[2], cells[3], vu, gu, cu))
