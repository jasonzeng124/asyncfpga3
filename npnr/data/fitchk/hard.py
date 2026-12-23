#!/usr/bin/env python3
"""hard.py TSV...: the non-slice ends over the whole route (DSP48E1 / RAMB18 as driver or sink, DSP -> DSP cascades),
and the clock (global) nets the main tables leave out."""
import csv, math, sys
from collections import defaultdict
def s(rows):
    if len(rows) < 2: return 'n %d' % len(rows)
    e = [float(r['est']) - float(r['judge']) for r in rows]; n = len(e)
    j = [float(r['judge']) for r in rows]; a = [float(r['est']) for r in rows]
    return 'n %5d judge %5.0f A %5.0f bias %+5.0f rms %4.0f med %4.0f' % (n, sum(j) / n, sum(a) / n, sum(e) / n, math.sqrt(sum(x * x for x in e) / n), sorted(abs(x) for x in e)[n // 2])
for f in sys.argv[1:]:
    R = [r for r in csv.DictReader(open(f), delimiter='\t') if r['judge'] != '' and r['est'] != '' and r['const'] == '0' and float(r['jmax']) > 0]
    n = R[0]['route']
    cls = defaultdict(list)
    for r in R:
        if r['global'] == '1':
            cls['global (clock) net arcs'].append(r); continue
        d, t = r['dtype'], r['stype']
        if 'DSP' in d and 'DSP' in t: cls['DSP -> DSP (cascade / feedback)'].append(r)
        elif 'DSP' in t: cls['-> DSP48E1 pin'].append(r)
        elif 'DSP' in d: cls['DSP48E1 output ->'].append(r)
        elif 'RAMB' in t: cls['-> RAMB18 pin'].append(r)
        elif 'RAMB' in d: cls['RAMB18 output ->'].append(r)
        elif r['branch'] != 'slice': cls['other non-slice (PS7 / IOB)'].append(r)
    for k in sorted(cls):
        print('%-7s %-32s %s' % (n, k, s(cls[k])))
