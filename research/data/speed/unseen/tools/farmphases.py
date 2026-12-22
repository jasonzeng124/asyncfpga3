#!/usr/bin/env python3
"""farmphases.py DIR... -- per request kind: tasks, wall, sampled cpu by phase, unseen; and a least-squares fit of
unseen against each task's sampled rule / python-other / gls CPU (what the unseen CPU travels with)."""
import sys, os, glob
import numpy as np
for d in sys.argv[1:]:
    rows = []
    for p in sorted(glob.glob(os.path.join(d, '*', 'phases.txt'))):
        ph, tot, uns, wall = {}, None, None, None
        for ln in open(p):
            w = ln.split()
            if not w or w[0].startswith('#') or w[0] == 'phase':
                continue
            if w[0] == 'total':
                wall, tot = float(w[1]), float(w[3])
            elif w[0] == 'unseen_cpu_s':
                uns = float(w[1])
            elif len(w) >= 5:
                ph[w[0]] = float(w[3])
        if tot is None or uns is None:
            continue
        rows.append((p, wall, tot, uns, ph))
    if not rows:
        continue
    W = sum(r[1] for r in rows); S = sum(r[2] for r in rows); U = sum(r[3] for r in rows)
    R = sum(r[4].get('rule', 0) for r in rows); PO = sum(r[4].get('python-other', 0) for r in rows)
    G = sum(sum(v for k, v in r[4].items() if k.startswith('gls')) for r in rows)
    print('%-14s tasks %3d  wall %7.0f s  sampled %7.0f  unseen %7.0f (%.0f %% of sampled+unseen)  rule %7.0f  py-other %6.0f  gls %7.0f' % (
        d, len(rows), W, S, U, 100 * U / (S + U), R, PO, G))
    X = np.array([[r[4].get('rule', 0), r[4].get('python-other', 0), sum(v for k, v in r[4].items() if k.startswith('gls')), 1.0] for r in rows])
    y = np.array([r[3] for r in rows])
    if len(rows) >= 8:
        c, *_ = np.linalg.lstsq(X, y, rcond=None)
        pred = X @ c
        r2 = 1 - ((y - pred) ** 2).sum() / ((y - y.mean()) ** 2).sum()
        print('    fit unseen = %.2f*rule + %.2f*py-other + %.2f*gls + %.0f   (R^2 %.2f)' % (c[0], c[1], c[2], c[3], r2))
        cr = np.corrcoef(X[:, 0], y)[0, 1]
        print('    corr(unseen, rule) %.2f' % cr)
