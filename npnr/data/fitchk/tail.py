#!/usr/bin/env python3
"""tail.py TSV...: where the fit domain's (kernel slice -> slice, LUT sinks) error sits: by fanout and distance, the
top-10 % arcs' make-up, and the nets with the largest share of the squared error."""
import csv, math, sys
from collections import defaultdict
def load(f): return [r for r in csv.DictReader(open(f), delimiter='\t') if r['judge'] != '' and r['est'] != '' and r['const'] == '0' and r['global'] == '0']
def s(rows):
    if len(rows) < 2: return 'n %d' % len(rows)
    e = [float(r['est']) - float(r['judge']) for r in rows]; n = len(e)
    return 'n %5d bias %+5.0f rms %4.0f med %4.0f' % (n, sum(e) / n, math.sqrt(sum(x * x for x in e) / n), sorted(abs(x) for x in e)[n // 2])
for f in sys.argv[1:]:
    R = load(f); n = R[0]['route']
    KL = [r for r in R if r['kernel'] == '1' and r['branch'] == 'slice' and r['stype'] == 'SLICE_LUTX']
    thr = sorted(float(r['judge']) for r in KL)[int(0.9 * len(KL))]
    top = [r for r in KL if float(r['judge']) >= thr]
    print(n, 'fit domain, fanout <= 32:', s([r for r in KL if int(r['nusers']) <= 32]), '| fanout > 32:', s([r for r in KL if int(r['nusers']) > 32]))
    print('   fit domain, dx+dy <= 10:', s([r for r in KL if int(r['dx']) + int(r['dy']) <= 10]), '| dx+dy > 10:', s([r for r in KL if int(r['dx']) + int(r['dy']) > 10]))
    print('   fit domain, fanout <= 32 and dx+dy <= 10:', s([r for r in KL if int(r['nusers']) <= 32 and int(r['dx']) + int(r['dy']) <= 10]))
    print('   top 10 %%: share with fanout > 32 %.2f, with dx+dy > 10 %.2f, mean fanout %.0f' % (
        sum(int(r['nusers']) > 32 for r in top) / len(top), sum(int(r['dx']) + int(r['dy']) > 10 for r in top) / len(top),
        sum(int(r['nusers']) for r in top) / len(top)))
    agg = defaultdict(list)
    for r in KL: agg[(r['net'], r['nusers'])].append(float(r['est']) - float(r['judge']))
    tot = sum(x * x for v in agg.values() for x in v)
    for (net, nu), v in sorted(agg.items(), key=lambda kv: -sum(x * x for x in kv[1]))[:5]:
        print('   net %-48s fanout %4s arcs %3d bias %+5.0f share of SSE %.2f' % (net[:48], nu, len(v), sum(v) / len(v), sum(x * x for x in v) / tot))
