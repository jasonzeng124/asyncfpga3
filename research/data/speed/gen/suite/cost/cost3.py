#!/usr/bin/env python3
"""cost3.py COST2.TSV GCC_S TRACE_S -- farm core-hours of gs_task.sh per part, from each reference edge task's own phase
profile (cost2.py): ours = what the edge task did minus vvp (gls-sim + gls-compile) minus the knife-edge rule, plus
gcc per judged rung (GCC_S, measured), the generated runs (gls-sim / 50: a bound; measured 94-295x on simulation), and
two trace windows (TRACE_S each: an iverilog compile + a 3 us vvp window, measured; bounded by gls-compile / runs +
gls-sim / runs when larger). The knife-edge rule's share of `rule` + unseen is not separable in the profile: lo = all
of it was the rule (ours skips it), hi = none of it was (all the in-place rebuild's sizer). Wall per task: hi / 1.6
(2 cores, J=2)."""
import sys
G = float(sys.argv[2]); TR = float(sys.argv[3])
H = None; tot = {}; mx = {}
for l in open(sys.argv[1]):
    f = l.rstrip('\n').split('\t')
    if H is None:
        H = f; continue
    d = dict(zip(H, f))
    if d['elapsed'] == 'NA': continue
    num = lambda k: float(d[k]) if d.get(k) not in (None, '', 'NA') else 0.0
    p = d['part']; runs = max(1.0, num('runs')); rungs = num('rungs')
    vvp = num('gls-sim') + num('gls-compile')
    base = num('total_cpu') + num('unseen') - vvp
    tr = 2 * max(TR, num('gls-compile') / runs + num('gls-sim') / runs)
    add = G * rungs + num('gls-sim') / 50 + tr
    hi = base + add; lo = max(0.0, base - num('rule') - num('unseen')) + add
    t = tot.setdefault(p, [0] * 8)
    for i, v in enumerate([1, vvp, lo, hi, num('total_cpu') + num('unseen'), rungs, num('runs'), num('elapsed')]):
        t[i] += v
    if hi / 1.6 > mx.get(p, (0, ''))[0]:
        mx[p] = (hi / 1.6, '%s s%s %s' % (d['kernel'], d['seed'], d['form']))
for p, t in sorted(tot.items()):
    print('part %s: %d routes, %d rungs, %d runs; reference edge tasks %.1f core-h (wall %.1f h), of it vvp %.1f core-h; '
          'gs_task.sh est %.1f-%.1f core-h; longest est wall %.0f min (%s)'
          % (p, t[0], t[5], t[6], t[4] / 3600, t[7] / 3600, t[1] / 3600, t[2] / 3600, t[3] / 3600, mx[p][0] / 60, mx[p][1]))
