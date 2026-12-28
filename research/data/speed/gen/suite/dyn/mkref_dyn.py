#!/usr/bin/env python3
"""mkref_dyn.py ROUTES.tsv REFDIR -- the vvp reference of each Dynamatic route of routes_dyn.tsv, packed for dg_task.sh:
REFDIR/K_sS_FORM.ref, one text file of sections "=== NAME" followed by that file's lines, byte for byte: the farm task's
(or local run's) result.txt, task.txt, route.txt, sta.txt, edge.txt, sweep_sorted.tsv, flip.judge, gls_provenance.txt,
rtl_judge.txt when present.  A tsv: source (a result line only) gives one section "result.txt" made from its row.
The first line names the source and the commit of origin/claude/cluster it was read at.  Run at the repo root."""
import os, subprocess, sys, csv
routes, rd = sys.argv[1], sys.argv[2]
os.makedirs(rd, exist_ok=True)
FILES = ['result.txt', 'task.txt', 'route.txt', 'sta.txt', 'edge.txt', 'sweep_sorted.tsv', 'flip.judge',
         'gls_provenance.txt', 'rtl_judge.txt']
cl = subprocess.run(['git', 'rev-parse', 'origin/claude/cluster'], capture_output=True, text=True).stdout.strip()[:10]
n = 0
for l in open(routes):
    if l.startswith('#') or not l.strip():
        continue
    f = l.rstrip('\n').split('\t')
    num, part, k, s, form, src = f[0], f[1], f[2], f[3], f[4], f[8]
    name = '%s_s%s_%s.ref' % (k, s, form)
    o = ['# dg_task.sh reference (research/data/speed/gen/suite/dyn/mkref_dyn.py) from %s%s' %
         (src, (' @ %s' % cl) if src.startswith('origin/') else '')]
    if src.startswith('origin/'):
        tree, base = src.split(':', 1)
        for fn in FILES:
            p = subprocess.run(['git', 'show', '%s:%s/%s' % (tree, base, fn)], capture_output=True)
            if p.returncode == 0:
                o.append('=== ' + fn); o += p.stdout.decode('utf8', 'replace').rstrip('\n').split('\n')
    elif src.startswith('dir:'):
        d = src[4:]
        for fn in FILES:
            if os.path.isfile(os.path.join(d, fn)):
                o.append('=== ' + fn); o += open(os.path.join(d, fn), errors='replace').read().rstrip('\n').split('\n')
    elif src.startswith('tsv:'):
        for r in csv.DictReader(open(src[4:]), delimiter='\t'):
            if r['kernel'] == k and r['seed'] == s:
                o.append('=== result.txt')
                o.append('status=%s kernel=%s seed=%s nextpnr_ps=%s sta_meas_ps=%s sta_gls_ps=%s edge_ps=%s first_fail_ps=%s ratio=%s cycles=%s negctl_%s flip_%s runs=%s sim_wall_s=%s (from %s)'
                         % (r['status'], k, s, r['nextpnr_ps'], r['sta_dyncorner_ps'], r['sta_ps'], r['edge_ps'], r['first_fail_ps'],
                            r['ratio'], r['cycles'], r['negctl'], r['flipctl'], r['runs'], r['sim_wall_s'], src[4:]))
    if os.path.exists(os.path.join(rd, name)) and n and open(os.path.join(rd, name)).readline() != o[0] + '\n':
        sys.exit('two routes map to %s' % name)
    open(os.path.join(rd, name), 'w').write('\n'.join(o) + '\n')
    n += 1
print('%d refs written to %s' % (n, rd))
