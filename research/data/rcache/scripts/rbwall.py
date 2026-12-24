#!/usr/bin/env python3
"""rbwall.py: per route, the step-1 wall / CPU seconds of the farm tasks that rebuilt it (gensuite_*: 'rebuild';
gendyn_*: 'build' + 'gls'), keyed by kernel / seed / form; the max over tasks."""
import subprocess, collections, sys
C = 'origin/claude/cluster'
def sh(*a):
    return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
rows = collections.defaultdict(list)
for part in sys.argv[1:]:
    for t in [t for t in sh('ls-tree', '--name-only', '%s:results/%s' % (C, part)).split() if t.isdigit()]:
        txt = sh('show', '%s:results/%s/%s/cost.tsv' % (C, part, t))
        task = sh('show', '%s:results/%s/%s/task.txt' % (C, part, t)).split('\n')[0]
        w = c = 0.0
        for l in txt.splitlines():
            f = l.split('\t')
            if len(f) >= 4 and f[0] in ('rebuild', 'build', 'gls'):
                w += float(f[1]); c += float(f[2]) + float(f[3])
        if w:
            rows[part].append((w, c, t, task[:120]))
for p, r in rows.items():
    r.sort()
    print('%s: n=%d wall max %.0f s (%s) median %.0f s; cpu max %.0f median %.0f' % (p, len(r), r[-1][0], r[-1][3], r[len(r) // 2][0], max(x[1] for x in r), sorted(x[1] for x in r)[len(r) // 2]))
