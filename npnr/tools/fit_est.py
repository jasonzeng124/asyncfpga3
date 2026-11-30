#!/usr/bin/env python3
"""fit_est.py TABLE... : the judge's wire (flow column, band 0.288) of kernel LUT-input connections by placement class,
against nextpnr's async_wire_estimate fit; and a least-squares refit of the non-direct model."""
import csv, glob, math, sys
from collections import defaultdict
import numpy as np
rows = []
for f in sys.argv[1:]:
    for r in csv.DictReader(open(f), delimiter='\t'):
        if r['sink_type'] != 'SLICE_LUTX' or not r['sink'].startswith('bridge_i.udut.'):
            continue
        rows.append(r)
J = lambda r, b=0.288: float(r['min']) + b * (float(r['max']) - float(r['min']))
def old(r, band=0.288):
    dx, dy = int(r['dx']), int(r['dy'])
    same = 1 if r['rel'] == 'slice' else 0
    lf = math.log2(max(1, int(r['fanout'])))
    return max(150, 172.7 + 45.6*dx + 16.1*dy + 33.0*min(dy,3) + 25.7*min(dx,2) - 47.7*same + 20.3*lf + 616.7*band)
print('kernel LUT-input connections:', len(rows))
g = defaultdict(list)
for r in rows:
    if r['direct'] == '1':
        g[('direct', r['rel'], r['sport'])].append(r)
pins = defaultdict(list)
for r in rows:
    if r['direct'] == '1':
        pins[r['sport']].append(J(r))
print('direct pips by physical pin (judge mean / n):', {k: (round(sum(v)/len(v)), len(v)) for k, v in sorted(pins.items())})
cls = defaultdict(list)
for r in rows:
    if r['direct'] == '1': continue
    dx, dy = int(r['dx']), int(r['dy'])
    cls[(r['rel'], min(dx, 3), min(dy, 5))].append(r)
print('non-direct, by class: n judge-mean old-fit')
for k in sorted(cls):
    v = cls[k]
    if len(v) < 20: continue
    print('  %-5s dx %d dy %d  n %5d  judge %4.0f  old %4.0f' % (k[0], k[1], k[2], len(v), sum(J(r) for r in v)/len(v), sum(old(r) for r in v)/len(v)))
# refit (non-direct): features same_slice, same_clb, dx, dy, min(dy,3), min(dx,2), log2 fanout, 1
X, y = [], []
for r in rows:
    if r['direct'] == '1': continue
    dx, dy = int(r['dx']), int(r['dy'])
    if dx > 6 or dy > 12: continue
    ss = 1 if r['rel'] == 'slice' else 0
    sc = 1 if r['rel'] == 'clb' else 0
    X.append([1, ss, sc, dx, dy, min(dy, 3), min(dx, 2), math.log2(max(1, int(r['fanout'])))])
    y.append(J(r))
X, y = np.array(X, float), np.array(y, float)
c, *_ = np.linalg.lstsq(X, y, rcond=None)
pred = X @ c
print('refit on %d non-direct (dx<=6, dy<=12): const %.1f slice %.1f clb %.1f dx %.1f dy %.1f min(dy,3) %.1f min(dx,2) %.1f lf %.1f; rms %.0f (old fit rms %.0f)' % (
    len(y), *c, math.sqrt(np.mean((pred - y) ** 2)), math.sqrt(np.mean((np.array([old({'dx': str(int(a[3])), 'dy': str(int(a[4])), 'rel': 'slice' if a[1] else ('clb' if a[2] else 'other'), 'fanout': str(int(2 ** a[7]))}) for a in X]) - y) ** 2))))
