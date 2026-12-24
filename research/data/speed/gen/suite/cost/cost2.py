#!/usr/bin/env python3
"""cost2.py ROUTES.TSV REFDIR OUT.tsv -- per route: the reference edge task's phase profile (farm phases.txt; part c:
the local edge's phases.txt if kept), its judged rungs and runs (from the ref). Run at the repo root."""
import os, re, subprocess, sys
routes, refdir, out = sys.argv[1:4]
keys = ['gls-sim', 'gls-compile', 'rule', 'bitstream', 'nextpnr', 'yosys', 'gls-decode', 'gls-gen', 'gls-delaycalc', 'gls-equiv']
o = open(out, 'w')
o.write('\t'.join(['n', 'part', 'kernel', 'seed', 'form', 'elapsed', 'total_cpu', 'unseen'] + keys + ['rungs', 'runs', 'src']) + '\n')
for l in open(routes):
    if l.startswith('#'): continue
    f = l.rstrip('\n').split('\t')
    if f[1] not in ('a', 'b', 'c', 'v'): continue
    src = f[7].split(' (')[0]
    if src.startswith('origin/'):
        ph = subprocess.run(['git', 'show', src + '/phases.txt'], capture_output=True, text=True).stdout
    else:
        p = os.path.join(src, 'phases.txt'); ph = open(p).read() if os.path.exists(p) else ''
    d = {}
    for k in keys + ['total']:
        m = re.search(r'^%s\s+(\d+)\s+\S+\s+(\d+)' % re.escape(k), ph, re.M)
        d[k] = m.group(2) if m else ('NA' if not ph else '0')
        if k == 'total': el = m.group(1) if m else 'NA'
    un = re.search(r'^unseen_cpu_s (\d+)', ph, re.M)
    ref = open(os.path.join(refdir, os.path.basename(f[6]))).read() if f[6] != '-' else ''
    nr = len(set(re.findall(r'^rungmd5 (\S+)', ref, re.M)))
    nruns = len(re.findall(r'^run \S+', ref, re.M))
    o.write('\t'.join(f[0:5] + [el, d['total'], un.group(1) if un else '0'] + [d[k] for k in keys] + [str(nr), str(nruns), src]) + '\n')
