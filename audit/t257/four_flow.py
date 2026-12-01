#!/usr/bin/env python3
"""T257 (audit, own code): the four-flow table over research's common kernels. Ours per kernel = median over research's
v1X_rows.tsv routes (every row checked equal to the farm's line by headline.py) and over the audit's own kept routes at
the same commit; Dynamatic per kernel = the audit's own T187 STA x cycles (the dyn columns of own_v14.txt, flow-free);
v10 per kernel = research/data/corner/README.md's table (T200: every entry = the audit's own data). Sensitivity: isprime
and stencil_2d at an OUTER-loop ratio, Dynamatic's per-cycle time x its median outer back-edge interval (isprime bb3 22,
stencil_2d bb1 54 cycles; research/data/suite/dynamatic/table.md) -- an estimate, labelled so.
usage: four_flow.py WORKDIR OUTDIR"""
import sys, os, re, math, statistics as st
W, O = sys.argv[1], sys.argv[2]
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v))
dyn, cyc = {}, {}
for l in open(os.path.join(O, 'own_v14.txt')):
    f = l.rstrip('\n').split('\t')
    if len(f) == 11 and f[0] != 'kernel': dyn[f[0]] = (float(f[5]), float(f[6]), float(f[7]))   # flow, meas, slowmax ns/iter
for l in open(os.path.join(W, 'dynamatic_ref.tsv')):
    f = l.rstrip('\n').split('\t'); m = re.search(r'x ([0-9.]+) simulated cycles per iteration', f[3]) if len(f) > 3 else None
    if m and f[2].startswith('measured'): cyc[f[0]] = float(m.group(1))
def ratios(rows):   # rows: kernel -> [(P, sm, meas)] in ps
    out = {}
    for k, v in rows.items():
        if k not in dyn: continue
        o = [st.median(x[i] for x in v) / 1000 for i in range(3)]          # flow, slowmax, meas
        out[k] = (o[0] / dyn[k][0], o[2] / dyn[k][1], o[1] / dyn[k][2])   # flow, meas, slowmax
    return out
def rrows(v):
    d = {}
    for l in open(os.path.join(W, '%s_rows.tsv' % v)):
        f = l.rstrip('\n').split('\t')
        if len(f) >= 6 and f[2].isdigit(): d.setdefault(f[0], []).append((int(f[2]), int(f[4].split('=')[1]), int(f[5].split('=')[1])))
    return d
per = {v: ratios(rrows(v)) for v in ('v14', 'v15', 'v16')}
per['v10'] = {}
for l in open(os.path.join(W, 'v10_corner_readme.md')):
    c = [x.strip() for x in l.split('|')]
    if len(c) >= 10 and re.match(r'^[a-z_0-9]+$', c[1] or '') and re.match(r'^[0-9.]+$', c[7] or ''): per['v10'][c[1]] = (float(c[9]), float(c[8]), float(c[7]))
common = [x.strip() for x in open(os.path.join(W, 'common.txt')) if x.strip()]
c34 = [k for k in common if k not in ('isprime', 'stencil_2d')]
print('common file %d names; minus the corner_table.py default --no-ratio isprime,stencil_2d: %d' % (len(common), len(c34)))
for v in ('v10', 'v14', 'v15', 'v16'):
    miss = [k for k in c34 if k not in per[v]]
    print('  %s over %d (research rows): flow %.3f meas %.3f slowmax %.3f %s' % (v, len(c34) - len(miss), *[gm([per[v][k][i] for k in c34 if k in per[v]]) for i in range(3)], miss or ''))
all38 = [k for k in per['v14'] if k not in ('isprime', 'stencil_2d')]
print('v14 over %d (research rows, no isprime / stencil_2d): flow %.3f meas %.3f slowmax %.3f' % (len(all38), *[gm([per['v14'][k][i] for k in all38]) for i in range(3)]))
v10_38 = [k for k in per['v10'] if k not in ('isprime', 'stencil_2d')]
print('v10 over %d (README table, no isprime / stencil_2d): flow %.3f meas %.3f slowmax %.3f' % (len(v10_38), *[gm([per['v10'][k][i] for k in v10_38]) for i in range(3)]))
outer = {'isprime': 22, 'stencil_2d': 54}
print('\nsensitivity: the two kernels at an outer-loop ratio (estimate: ours P / (Dynamatic ns per cycle x outer back-edge cycles))')
for v in ('v14', 'v15', 'v16'):
    rows = rrows(v); add = {}
    for k, n in outer.items():
        if k in rows and k in dyn:
            o = [st.median(x[i] for x in rows[k]) / 1000 for i in range(3)]
            add[k] = (o[0] / (dyn[k][0] / cyc[k] * n), o[2] / (dyn[k][1] / cyc[k] * n), o[1] / (dyn[k][2] / cyc[k] * n))
    ks = all38 if v == 'v14' else c34
    full = {**{k: per[v][k] for k in ks if k in per[v]}, **add}
    full34 = {**{k: per[v][k] for k in c34 if k in per[v]}, **{k: x for k, x in add.items() if k == 'isprime'}}
    print('  %s: outer-loop ratios %s' % (v, {k: tuple(round(x, 2) for x in r) for k, r in add.items()}))
    if v == 'v14': print('      v14 over %d with both: flow %.3f meas %.3f slowmax %.3f' % (len(full), *[gm([x[i] for x in full.values()]) for i in range(3)]))
    print('      %s over the 34 + isprime (35): flow %.3f meas %.3f slowmax %.3f' % (v, *[gm([x[i] for x in full34.values()]) for i in range(3)]))
