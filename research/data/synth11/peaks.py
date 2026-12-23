#!/usr/bin/env python3
"""peaks.py TIGHTEN_LOG... -- rule A rows of verify/tighten.py: per cell, the routed data peak (ps, the latest data
peer on nextpnr's SDF) and the request it is checked against; one column per log."""
import re, sys
cols = []
for f in sys.argv[1:]:
    d = {}; a = False
    for l in open(f):
        if l.startswith('A. '): a = True; continue
        if l.startswith('B. '): a = False
        if not a: continue
        m = re.match(r'^\s+bridge_i\.udut\.(\S+)\s+(\d+) links\s+(\d+) ps\s+req\s+(\d+)\s+peak\s+(\d+)', l)
        if m: d[m.group(1)] = (int(m.group(5)), int(m.group(4)))
    cols.append(d)
keys = sorted(set().union(*cols))
print('%-28s' % 'cell' + ''.join('%14s' % ('peak' + str(i)) for i in range(len(cols))))
for k in keys:
    print('%-28s' % k + ''.join('%14s' % (c[k][0] if k in c else '-') for c in cols))
