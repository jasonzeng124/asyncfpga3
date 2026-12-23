#!/usr/bin/env python3
"""summary.py NAME... -- one row per route: equality verdicts and CPU (user+sys s) of both arms"""
import sys, os, re
R = '/tmp/bot/runs/gen_vcd'
def tv(path):                       # /usr/bin/time -v
    d = {}
    try:
        for l in open(path):
            l = l.strip()
            if l.startswith('User time'): d['u'] = float(l.split(':')[1])
            elif l.startswith('System time'): d['s'] = float(l.split(':')[1])
            elif l.startswith('Maximum resident'): d['rss'] = int(l.split(':')[1]) / 1e6
            elif l.startswith('Elapsed'): d['wall'] = l.split(': ')[1]
    except OSError: pass
    return d
def tsv(path):
    d = {}
    try:
        for l in open(path):
            p = l.split('\t')
            if len(p) >= 4: d[p[0]] = d.get(p[0], 0) + float(p[2]) + float(p[3])
    except OSError: pass
    return d
print('route | run.log | dump.vcd | steps reordered | readers (identical/total) | vvp arm CPU (iverilog+vvp) | gen arm CPU (gen+gcc+run) | maxRSS vvp/gen GB')
for n in sys.argv[1:]:
    c = open(os.path.join(R, n, 'cmp.txt')).read() if os.path.exists(os.path.join(R, n, 'cmp.txt')) else ''
    rl = 'IDENTICAL' if 'run.log IDENTICAL' in c else ('DIFFERENT' if 'run.log DIFFERENT' in c else '?')
    m = re.search(r'^(VCD-\S+)(?: \((\d+) of (\d+))?', c, re.M)
    vd = m.group(1) if m else '?'; ro = '%s of %s' % (m.group(2), m.group(3)) if m and m.group(2) else ('0' if m else '?')
    rows = [l for l in c.splitlines() if re.match(r'\s+\./', l) and 'dump_' not in l and './done' not in l]
    ide = sum(1 for l in rows if ' IDENTICAL ' in l)
    v, g = tv(os.path.join(R, n, 'vvp.time')), tv(os.path.join(R, n, 'gen.time'))
    pv, pg = tsv(os.path.join(R, n, 'vvp', 'phase.tsv')), tsv(os.path.join(R, n, 'gen', 'timing.tsv'))
    vs = pv.get('iverilog', 0) + pv.get('vvp', 0); gs = pg.get('gen', 0) + pg.get('gcc', 0) + pg.get('run', 0)
    print('%s | %s | %s | %s | %d/%d | %.1f (%.1f) | %.1f (%.1f) | %.2f/%.2f' % (n, rl, vd, ro, ide, len(rows),
          v.get('u', 0) + v.get('s', 0), vs, g.get('u', 0) + g.get('s', 0), gs, v.get('rss', 0), g.get('rss', 0)))
