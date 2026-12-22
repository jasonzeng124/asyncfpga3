#!/usr/bin/env python3
"""repro_table.py RUNSDIR -- the reproduction table (markdown) for the named runs of the fibcall s1 Dynamatic route."""
import os, re, sys
rd = sys.argv[1]
rows = [('ship-like: nextpnr period', 12145, 0), ('ladder top (1.5 x STA)', 13130, 0), ('EDGE', 6880, 0), ('EDGE META 1', 6880, 1),
        ('EDGE META 2', 6880, 2), ('FIRST_FAIL (must FAIL)', 6855, 0), ('FIRST_FAIL META 1 (not run by the search)', 6855, 1),
        ('FIRST_FAIL META 2 (not run by the search)', 6855, 2), ('ladder first fail', 6830, 0), ('negative control 0.5 x STA', 4380, 0),
        ('boundary at META 0 (1 ps grid)', 6861, 0), ('boundary at META 0 (1 ps grid)', 6862, 0)]
def get(e, p, m):
    b = os.path.join(rd, e, 'p%d_m%d' % (p, m))
    try:
        j = open(b + '.judge').readline(); t = open(b + '.time').read().split('\n')
        log = b''.join(l for l in open(b + '.log', 'rb').read().splitlines(True) if not l.startswith(b'gensim: '))
    except OSError:
        return None
    v = re.search(r'VERDICT (\w+)', j); r = re.search(r'right=(\d+)', j); u = re.search(r'([\d.]+) user', ' '.join(t))
    lines = [l for l in log.decode(errors='replace').split('\n') if l.startswith(('DYNRES', 'DYNSUMMARY'))]
    return dict(v='%s %s/13' % (v.group(1), r.group(1)) if v and r else '?', u=float(u.group(1)) if u else 0, log=log, lines=lines, j=j)
print('| run | period ps | META | vvp | gen | gen log = vvp | CVC committed prep | CVC fixed prep | CVC (fixed) calls = vvp | CPU user s vvp / gen / CVC fixed |')
print('|---|---|---|---|---|---|---|---|---|---|')
for name, p, m in rows:
    V, G, C1, C2 = (get(e, p, m) for e in ('vvp', 'gen', 'cvch', 'cvcn'))
    f = lambda x: x['v'] if x else '-'
    print('| %s | %d | %d | %s | %s | %s | %s | %s | %s | %s / %s / %s |' % (name, p, m, f(V), f(G),
        ('byte-equal' if G and V and G['log'] == V['log'] else ('-' if not (G and V) else 'DIFFER')),
        f(C1), f(C2), ('equal' if C2 and V and C2['lines'] == V['lines'] and C2['j'] == V['j'] else ('-' if not (C2 and V) else 'DIFFER')),
        '%.1f' % V['u'] if V else '-', '%.2f' % G['u'] if G else '-', '%.2f' % C2['u'] if C2 else '-'))
