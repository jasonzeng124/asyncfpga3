#!/usr/bin/env python3
"""T200: recompute research's restated geomeans from its own per-kernel table (research/data/corner/README.md), and check
each non-fit kernel's 'ours' entry against the median of its route rows (data/**/rows*.tsv). usage: CORNER_DIR"""
import re, math, statistics as st, glob, sys
R = sys.argv[1]
lines = open(R + '/README.md').read().split('\n')
i = next(j for j, l in enumerate(lines) if l.startswith('| kernel | our routes |'))
tab = {}
for l in lines[i + 2:]:
    if not l.startswith('|'): break
    c = [x.strip() for x in l.strip('|').split('|')]
    tab[c[0]] = c
rows = {}
for f in glob.glob(R + '/data/**/rows*.tsv', recursive=True):
    if 'skip' in f: continue
    for ln in open(f):
        p = ln.rstrip('\n').split('\t')
        if len(p) >= 6 and p[1].isdigit():
            rows.setdefault((p[0], int(p[1])), {a: b for a, b in (q.split('=', 1) for q in p[3:] if '=' in q)})
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v))
cols = {'two': [], 'flow': [], 'slowmax': [], 'meas': []}; used = []; skipped = []; bad = []
for k, c in tab.items():
    o = [float(x) for x in re.findall(r'[0-9]+\.[0-9]+', c[2])[:3]]
    d = [float(x) for x in re.findall(r'[0-9]+\.[0-9]+', c[4])[:4]]
    if len(o) < 3 or len(d) < 4 or k in ('isprime', 'stencil_2d'): skipped.append(k); continue
    used.append(k)
    Rk = [v for (kk, s), v in rows.items() if kk == k and v.get('worst') not in (None, 'NA')]
    if Rk and k not in ('branchloop', 'brhash'):
        med = [st.median(float(v[x]) for v in Rk) / 1000 for x in ('worst', 'slowmax', 'meas')]
        if max(abs(a - b) for a, b in zip(med, o)) > 0.006: bad.append((k, o, [round(x, 3) for x in med]))
    cols['two'].append(o[0] / d[0]); cols['flow'].append(o[0] / d[3]); cols['slowmax'].append(o[1] / d[1]); cols['meas'].append(o[2] / d[2])
print('table: %d kernels with numbers, skipped %s' % (len(used), skipped))
print('ours vs median of its route rows (non-fit kernels): %d mismatches %s' % (len(bad), bad[:6]))
for k, v in cols.items(): print('geomean %-8s %.3f over %d' % (k, gm(v), len(v)))
once = [k for k in used if k != 'digitsum']
