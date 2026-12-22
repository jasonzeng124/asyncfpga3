#!/usr/bin/env python3
"""farmrows.py SWEEP_SORTED.TSV RUNSDIR ENGINE -- the farm's sweep rows (val_dyn_s1m/1: period meta verdict calls right
wrong_result wrong_cycles hang echo_bad collision wrong_array ran wall) against ENGINE's judge38 lines for the same runs."""
import os, re, sys
f, rd, e = sys.argv[1:4]; keys = ['calls', 'right', 'wrong_result', 'wrong_cycles', 'hang', 'echo_bad', 'collision', 'wrong_array', 'ran']
n = same = 0
for l in open(f):
    x = l.split('\t')
    if len(x) < 12: continue
    p, m = x[0], x[1]; farm = [x[2]] + x[3:12]
    j = os.path.join(rd, e, 'p%s_m%s.judge' % (p, m))
    if not os.path.exists(j):
        print('%s %s: no %s run' % (p, m, e)); continue
    h = open(j).readline()
    ours = [re.search(r'VERDICT (\w+)', h).group(1)] + [re.search(r'\b%s=(\d+)' % k, h).group(1) for k in keys]
    n += 1; same += ours == farm
    if ours != farm: print('%s %s DIFFERS: farm %s, %s %s' % (p, m, farm, e, ours))
print('farm rows %d: %s identical on verdict and all 9 counts: %d' % (n, e, same))
