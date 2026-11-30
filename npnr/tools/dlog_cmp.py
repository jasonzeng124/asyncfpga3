#!/usr/bin/env python3
"""dlog_cmp.py LOG_A LOG_B: DPATH's per-unit data-path delay D (NEXTPNR_ASYNC_DPATH_LOG=3, the routed section) of two
nextpnr runs on one netlist, side by side; sums over the units whose line criticality is >= 0.5 in A."""
import re, sys
def parse(fn):
    d, on = {}, False
    for l in open(fn, errors='replace'):
        if 'async-dpath: (routed delays)' in l:
            on, d = True, {}
            continue
        if on:
            m = re.search(r'async-dpath: (\S+): line crit ([\d.]+), (\d+) cone cells, (\d+) connections, D (\d+) ps', l)
            if m:
                d[m.group(1)] = (float(m.group(2)), int(m.group(5)), int(m.group(3)))
            elif 'async-dpath:   ' not in l and d:
                on = False
    return d
a, b = parse(sys.argv[1]), parse(sys.argv[2])
sa = sb = n = 0
for u in sorted(a, key=lambda k: -a[k][1]):
    if u not in b: continue
    ca, da, cells = a[u]; cb, db, _ = b[u]
    mark = '*' if ca >= 0.5 else ' '
    if ca >= 0.5:
        sa += da; sb += db; n += 1
    print('%s %-40s crit %.2f/%.2f  cells %3d  D %5d -> %5d (%+.1f %%)' % (mark, u[-40:], ca, cb, cells, da, db, 100.0 * (db - da) / max(1, da)))
print('units with line crit >= 0.5 in A: %d, sum D %d -> %d (%+.1f %%)' % (n, sa, sb, 100.0 * (sb - sa) / max(1, sa)))
