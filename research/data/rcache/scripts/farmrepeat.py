#!/usr/bin/env python3
"""farmrepeat.py -- every board_rebuild.sh run on origin/claude/cluster (results/*/*/rebuild.txt with an OK line): how
many rebuilt a route (K, seed, SDF md5) that an earlier task had already rebuilt, and, where the task kept cost.tsv, the
rebuild CPU (user+sys) of those repeats (each route's repeats counted at that route's mean rebuild CPU)."""
import subprocess, re, collections
G = ['git', '-C', '/tmp/bot/repo']
paths = [p for p in subprocess.run(G + ['ls-tree', '-r', '--name-only', 'origin/claude/cluster', 'results/'],
                                   capture_output=True, text=True).stdout.split() if p.endswith('/rebuild.txt')]
dirs = [p.rsplit('/', 1)[0] for p in paths]
req = ''.join('origin/claude/cluster:%s/rebuild.txt\norigin/claude/cluster:%s/cost.tsv\n' % (d, d) for d in dirs)
out = subprocess.run(G + ['cat-file', '--batch'], input=req.encode(), capture_output=True).stdout
i = 0; objs = []
while i < len(out):
    nl = out.index(b'\n', i); hdr = out[i:nl].decode()
    if hdr.endswith('missing'):
        objs.append(None); i = nl + 1; continue
    n = int(hdr.split()[2]); objs.append(out[nl + 1:nl + 1 + n].decode('utf-8', 'replace')); i = nl + 1 + n + 1
rb = collections.defaultdict(list)
for k, d in enumerate(dirs):
    m = re.search(r'board_rebuild: (\S+) seed (\d+) OK -- sdf ([0-9a-f]{8})', objs[2 * k] or '')
    if not m:
        continue
    cpu = None
    for l in (objs[2 * k + 1] or '').splitlines():
        f = l.split('\t')
        if f[0] == 'rebuild' and len(f) >= 4:
            try: cpu = float(f[2]) + float(f[3])
            except ValueError: pass
    rb[m.groups()].append(cpu)
n = sum(len(v) for v in rb.values())
print('board_rebuild OK runs: %d; distinct routes (K, seed, SDF): %d; runs that rebuilt a route already rebuilt: %d (%.0f%%)'
      % (n, len(rb), n - len(rb), 100.0 * (n - len(rb)) / n))
print('runs per route (runs: routes):', sorted(collections.Counter(len(v) for v in rb.values()).items()))
tot = rep = 0.0; nc = 0
for v in rb.values():
    c = [x for x in v if x is not None]
    if not c: continue
    nc += len(c); tot += sum(c)
    if len(v) > 1: rep += sum(c) - sum(c) / len(c)
print('with cost.tsv: %d runs, rebuild CPU %.0f s (%.1f core-h); the repeats ~%.0f s (%.1f core-h, %.0f%%)'
      % (nc, tot, tot / 3600, rep, rep / 3600, 100 * rep / tot))
