#!/usr/bin/env python3
"""fillroutes.py REPO OUT -- research/data/rcache/fill_routes.tsv: every distinct spec of routes.tsv (the headline and
validation routes) with its class (x2x4p8 / u8 / val), its key (rcache.py key-ours with npnr_a18) and the largest step-1
wall / CPU seconds any gensuite task spent rebuilding it on the farm (origin/claude/cluster results; NA if none)."""
import subprocess, sys, os, collections
R, OUT = sys.argv[1:]
C = 'origin/claude/cluster'
def sh(*a):
    return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
hist = collections.defaultdict(lambda: [0.0, 0.0])
for part in ('gensuite_a', 'gensuite_b', 'gensuite_c', 'gensuite_v', 'gensuite_x2a', 'gensuite_x2c', 'gensuite_x2r'):
    for t in [t for t in sh('ls-tree', '--name-only', '%s:results/%s' % (C, part)).split() if t.isdigit()]:
        task = sh('show', '%s:results/%s/%s/task.txt' % (C, part, t))
        spec = next((w for w in task.split() if w.endswith('.spec')), None)
        if not spec:
            continue
        for l in sh('show', '%s:results/%s/%s/cost.tsv' % (C, part, t)).splitlines():
            f = l.split('\t')
            if len(f) >= 4 and f[0] == 'rebuild':
                h = hist[spec]; h[0] = max(h[0], float(f[1])); h[1] = max(h[1], float(f[2]) + float(f[3]))
seen = []
for l in open(os.path.join(R, 'research/data/speed/gen/suite/routes.tsv')):
    if l.startswith('#'):
        continue
    f = l.rstrip('\n').split('\t')
    if len(f) > 5 and f[5].endswith('.spec') and f[5] not in [s[0] for s in seen]:
        seen.append((f[5], f[4], f[1]))
env = dict(os.environ, TC=os.path.join(os.environ['SHARED'], 'research_tc/npnr_a18'))
with open(OUT, 'w') as o:
    o.write('# n\tclass\tspec\tkey\thist_rebuild_wall_s\thist_rebuild_cpu_s (fillroutes.py: routes.tsv specs; history = max over gensuite_a/b/c/v/x2a/x2c/x2r farm tasks)\n')
    for i, (spec, form, part) in enumerate(seen, 1):
        cls = 'val' if part == 'v' else ('u8' if form in ('u8', 'x8') else 'x2x4p8')
        key = subprocess.run(['python3', os.path.join(R, 'research/tools/rcache/rcache.py'), 'key-ours', os.path.join(R, spec)],
                             capture_output=True, text=True, env=env).stdout.strip()
        h = hist.get(spec)
        o.write('%d\t%s\t%s\t%s\t%s\t%s\n' % (i, cls, spec, key, '%.0f' % h[0] if h else 'NA', '%.0f' % h[1] if h else 'NA'))
