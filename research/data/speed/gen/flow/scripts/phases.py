#!/usr/bin/env python3
"""phases.py -- per draw and arm: each phase's wall / user+sys CPU (s) from bench_gate's COL.timing.tsv, plus the whole
bench_gate call's /usr/bin/time (wall, user+sys; children included). Prints a TSV."""
import glob, os
WD = os.environ['SHARED'] + '/helpers/gen_flow/routes'
print('route\tdraw\tarm\tphase\twall_s\tcpu_s')
for t in sorted(glob.glob(WD + '/*/*/d*.time')):
    route, arm, d = t.split('/')[-3], t.split('/')[-2], os.path.basename(t)[:-5]
    k = d[1:]
    tt = open(t).read().split('\n')[0].split()
    tf = os.path.join(t[:-5], 'draw_%s.timing.tsv' % k)
    if os.path.exists(tf):
        for l in open(tf):
            f = l.rstrip('\n').split('\t')
            if len(f) >= 4:
                print('%s\t%s\t%s\t%s\t%.1f\t%.1f' % (route, k, arm, f[0], float(f[1]), float(f[2]) + float(f[3])))
    if len(tt) >= 3:
        print('%s\t%s\t%s\tTOTAL bench_gate\t%.1f\t%.1f' % (route, k, arm, float(tt[0]), float(tt[1]) + float(tt[2])))
