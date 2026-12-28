#!/usr/bin/env python3
"""farmcost.py PART... -- per farm task of the gensuite / gendyn parts on origin/claude/cluster: CPU (user+sys) of every
cost.tsv item, grouped: route (rebuild; Dynamatic build+gls), gcc, rest.  Prints one TSV line per task and a summary."""
import subprocess, sys, collections
C = 'origin/claude/cluster'
def sh(*a):
    return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
out = []
for part in sys.argv[1:]:
    tasks = [t for t in sh('ls-tree', '--name-only', '%s:results/%s' % (C, part)).split() if t.isdigit()]
    for t in sorted(tasks, key=int):
        txt = sh('show', '%s:results/%s/%s/cost.tsv' % (C, part, t))
        res = sh('show', '%s:results/%s/%s/result.txt' % (C, part, t)).split('\n')[0]
        if not txt.strip():
            continue
        g = collections.Counter()
        for l in txt.splitlines():
            f = l.split('\t')
            if len(f) < 4:
                continue
            try:
                cpu = float(f[2]) + float(f[3])
            except ValueError:
                continue
            it = f[0]
            if it in ('rebuild', 'build', 'gls'):
                g['route'] += cpu
            elif it.startswith('gcc') or it == 'gen_gcc':
                g['gcc'] += cpu
            else:
                g['rest'] += cpu
        tot = sum(g.values())
        kv = dict(x.split('=', 1) for x in res.split() if '=' in x)
        out.append((part, t, kv.get('kernel', '?'), kv.get('seed', '?'), kv.get('status', '?'), round(g['route'], 1), round(g['gcc'], 1), round(g['rest'], 1), round(tot, 1)))
print('part\ttask\tkernel\tseed\tstatus\troute_cpu_s\tgcc_cpu_s\trest_cpu_s\ttotal_cpu_s')
for o in out:
    print('\t'.join(map(str, o)))
by = collections.defaultdict(lambda: [0, 0, 0, 0, 0])
for o in out:
    b = by[o[0]]; b[0] += 1; b[1] += o[5]; b[2] += o[6]; b[3] += o[7]; b[4] += o[8]
for p, b in by.items():
    print('# %s: %d tasks, CPU s: route %.0f (%.0f%%), gcc %.0f (%.0f%%), rest %.0f, total %.0f; route per task mean %.0f' % (
        p, b[0], b[1], 100 * b[1] / max(b[4], 1), b[2], 100 * b[2] / max(b[4], 1), b[3], b[4], b[1] / max(b[0], 1)))
