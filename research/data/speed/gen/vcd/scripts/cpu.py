#!/usr/bin/env python3
"""cpu.py NAME... -- the CPU table of fullstack_dump.sh: arm vvp2 (HEAD's script, HW/gls_cache's fid result warm) against
arm gencold (the patched script, fid warm, HW/gls_cache/gensim_dump removed first: the generator compiles), user+sys s
from /usr/bin/time -v of the whole script, and the simulator phase (iverilog + vvp; gen_sim.py + gcc + run)"""
import sys, os
R = '/tmp/bot/runs/gen_vcd'
def tv(path):
    d = {}
    for l in open(path):
        l = l.strip()
        if l.startswith('User time'): d['u'] = float(l.split(':')[1])
        elif l.startswith('System time'): d['s'] = float(l.split(':')[1])
        elif l.startswith('Maximum resident'): d['rss'] = int(l.split(':')[1]) / 1e6
    return d
def tsv(path):
    d = {}
    for l in open(path):
        p = l.rstrip('\n').split('\t')
        if len(p) >= 4: d[p[0]] = d.get(p[0], 0) + float(p[2]) + float(p[3])
    return d
print('| route | vvp arm: script (iverilog + vvp) | gen arm: script (gen_sim.py + gcc -O0 + run) | script ratio | sim-phase ratio | maxRSS vvp / gen GB |')
print('|---|---|---|---|---|---|')
tot = [0, 0, 0, 0]
for n in sys.argv[1:]:
    v, g = tv(os.path.join(R, n, 'vvp2.time')), tv(os.path.join(R, n, 'gencold.time'))
    pv, pg = tsv(os.path.join(R, n, 'vvp2', 'phase.tsv')), tsv(os.path.join(R, n, 'gencold', 'timing.tsv'))
    vs, gs = v['u'] + v['s'], g['u'] + g['s']
    vi, vv = pv.get('iverilog', 0), pv.get('vvp', 0)
    gg, gc, gr = pg.get('gen', 0), pg.get('gcc', 0), pg.get('run', 0)
    tot[0] += vs; tot[1] += gs; tot[2] += vi + vv; tot[3] += gg + gc + gr
    print('| %s | %.1f (%.1f + %.1f) | %.1f (%.1f + %.1f + %.1f) | %.1fx | %.1fx | %.2f / %.2f |' % (
        n, vs, vi, vv, gs, gg, gc, gr, vs / gs, (vi + vv) / (gg + gc + gr), v['rss'], g['rss']))
print('| all %d | %.1f (sim %.1f) | %.1f (sim %.1f) | %.1fx | %.1fx | |' % (len(sys.argv) - 1, tot[0], tot[2], tot[1], tot[3], tot[0] / tot[1], tot[2] / tot[3]))
