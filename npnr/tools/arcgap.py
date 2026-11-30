#!/usr/bin/env python3
"""arcgap.py PREFIX: nextpnr's NEXTPNR_ASYNC_ARCDUMP files (PREFIX.after_placement.tsv, PREFIX.after_routing.tsv):
on the routed critical cycle, the routed wire against the placement estimate at the final placement (est) and against
what the placer saw (after placement), by the placement relation of driver and sink."""
import re, sys
from collections import defaultdict
pre = sys.argv[1]
def load(fn):
    rows = {}
    with open(fn) as f:
        hdr = f.readline().rstrip('\n').split('\t')
        for l in f:
            r = dict(zip(hdr, l.rstrip('\n').split('\t')))
            rows[int(r['arc'])] = r
    return rows
pl = load(pre + '.after_placement.tsv')
rt = load(pre + '.after_routing.tsv')
LB = re.compile(r'^SLICE_X(\d+)Y(\d+)/')
def rel(a, b):
    ma, mb = LB.match(a), LB.match(b)
    if not ma or not mb:
        return 'other'
    xa, ya, xb, yb = int(ma.group(1)), int(ma.group(2)), int(mb.group(1)), int(mb.group(2))
    if (xa, ya) == (xb, yb):
        return 'slice'
    if xa // 2 == xb // 2 and ya == yb:
        return 'clb'
    if abs(xa // 2 - xb // 2) + abs(ya - yb) <= 1:
        return 'adj'
    return 'far'
for which, rows in (('routed cycle', {k: v for k, v in rt.items() if v['cyc'] == '1'}),
                    ('placement cycle', {k: v for k, v in pl.items() if v['cyc'] == '1'})):
    g = defaultdict(lambda: [0, 0.0, 0.0, 0.0])
    for k, r in rows.items():
        r2 = rt.get(k)
        if r2 is None:
            continue
        key = (rel(r2['drv_bel'], r2['sink_bel']), 'dir' if float(r2['est']) <= 400 and rel(r2['drv_bel'], r2['sink_bel']) in ('slice', 'clb') and float(r2['est']) in (100, 160, 230, 265, 390, 400) else '-')
        s = g[key]
        s[0] += 1
        s[1] += float(r2['wire'])
        s[2] += float(r2['est'])
        s[3] += float(pl[k]['wire']) if k in pl else 0
    print('== %s: %d arcs; routed wire / estimate at the final placement / what the placer saw' % (which, len(rows)))
    tot = [0, 0, 0, 0]
    for key in sorted(g):
        n, w, e, p = g[key]
        tot = [tot[0] + n, tot[1] + w, tot[2] + e, tot[3] + p]
        print('  %-6s %-4s arcs %3d  routed %6.0f (%4.0f)  est %6.0f (%4.0f)  placer %6.0f (%4.0f)' % (key[0], key[1], n, w, w / n, e, e / n, p, p / n))
    print('  total       arcs %3d  routed %6.0f  est %6.0f  placer %6.0f' % tuple(tot))
