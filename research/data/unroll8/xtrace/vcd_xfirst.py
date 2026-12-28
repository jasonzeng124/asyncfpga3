#!/usr/bin/env python3
# vcd_xfirst.py VCD [N] -- per 1-bit var: first time it is 0/1, first time it goes 0/1 -> x/z after that; prints the earliest N
# such x events (time, name, previous value) and how many vars are still x/z at the end.
import sys, collections
f = open(sys.argv[1]); N = int(sys.argv[2]) if len(sys.argv) > 2 else 40
ids = collections.defaultdict(list); t = 0; val = {}; defined = {}; xfirst = {}; prev = {}
inhdr = True
for line in f:
    if inhdr:
        if line.startswith('$var'):
            p = line.split(); ids[p[3]].append(p[4])
        elif line.startswith('$enddefinitions'): inhdr = False
        continue
    c = line[0]
    if c == '#': t = int(line[1:]); continue
    if c in '01xXzZ':
        v = c.lower(); i = line[1:].strip()
    elif c == 'b':
        p = line.split(); v = p[0][1:].lower(); i = p[1]
        if len(v) != 1: continue
    else: continue
    if v in '01':
        if i not in defined: defined[i] = t
    elif i in defined and i not in xfirst and val.get(i) in ('0', '1'):
        xfirst[i] = (t, val[i])
    val[i] = v
ev = sorted((tt, pv, i) for i, (tt, pv) in xfirst.items())
print("vars", sum(len(v) for v in ids.values()), "ids", len(ids), "defined", len(defined), "went x after defined", len(ev),
      "x/z at end", sum(1 for v in val.values() if v not in '01'), "never defined", len(ids) - len(defined), "end t", t)
for tt, pv, i in ev[:N]: print(tt, pv + '->x', ','.join(ids[i][:3]))
late = sorted((tt, i) for i, tt in defined.items())[-5:]
print("last first-defined:", [(tt, ids[i][0]) for tt, i in late])
