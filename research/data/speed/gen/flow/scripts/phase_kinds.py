#!/usr/bin/env python3
"""phase_kinds.py LIST BATCH -- per farm request kind (results/<kind>/<task>/phases.txt on claude/cluster): tasks, total CPU
core-h, gls-sim / gls-compile / rule CPU, and gls-sim's split by image: run_baked.vvp (bench_gate.sh, replaced by the
patch), run.vvp + run_whole.vvp (fullstack_dump.sh / whole_dump.sh: NOT replaced), other images."""
import re, sys, collections
names = [l.strip() for l in open(sys.argv[1])]
data = open(sys.argv[2], 'rb').read().decode('latin-1')
# git cat-file --batch: "<sha> blob <size>\n<content>\n"
pos = 0; blobs = []
while pos < len(data):
    nl = data.index('\n', pos); hdr = data[pos:nl].split()
    size = int(hdr[2]); blobs.append(data[nl + 1:nl + 1 + size]); pos = nl + 1 + size + 1
agg = collections.defaultdict(lambda: collections.Counter())
for n, b in zip(names, blobs):
    kind = n.split('/')[1]
    a = agg[kind]; a['tasks'] += 1
    for ph in ('total', 'gls-sim', 'gls-compile', 'rule', 'eventgraph'):
        m = re.search(r'^%s\s+\d+\s+\S+\s+(\d+)' % re.escape(ph), b, re.M)
        if m: a[ph] += int(m.group(1))
    m = re.search(r'^# gls-sim top: (.*)$', b, re.M)
    if m:
        for img, s in re.findall(r'(\S+) (\d+)s', m.group(1)):
            k = 'baked' if img == 'run_baked.vvp' else 'dump' if img in ('run.vvp', 'run_whole.vvp') else 'other'
            a['sim_' + k] += int(s)
print('kind\ttasks\tcore_h\tsim%\tcompile%\trule%\tsim_baked%\tsim_dump%\tsim_other%')
rows = sorted(agg.items(), key=lambda kv: -kv[1]['total'])
for k, a in rows:
    t = a['total'] or 1; st = (a['sim_baked'] + a['sim_dump'] + a['sim_other']) or 1
    print('%s\t%d\t%.1f\t%.0f\t%.1f\t%.0f\t%.0f\t%.0f\t%.0f' % (k, a['tasks'], t / 3600, 100 * a['gls-sim'] / t, 100 * a['gls-compile'] / t,
          100 * a['rule'] / t, 100 * a['sim_baked'] / st, 100 * a['sim_dump'] / st, 100 * a['sim_other'] / st))
