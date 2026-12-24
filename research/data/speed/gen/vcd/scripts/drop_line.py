#!/usr/bin/env python3
"""drop_line.py IN.vcd OUT.vcd NAME K -- negative control: copy IN.vcd without the K-th body value line of NAME's identifier."""
import sys
src, dst, name, k = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
idc = None; body = False; n = 0; dropped = None; t = None
with open(src) as f, open(dst, 'w') as g:
    for l in f:
        if not body:
            if l.startswith('$var') and l.split()[4] == name: idc = l.split()[3]
            if l.startswith('$dumpvars'): body = 'dv'
            g.write(l); continue
        if body == 'dv':
            if l.startswith('$end'): body = True
            g.write(l); continue
        if l[0] == '#': t = int(l[1:])
        elif dropped is None and (l[1:].strip() if l[0] not in 'br' else l.split()[1]) == idc:
            n += 1
            if n == k: dropped = (t, l.strip()); continue
        g.write(l)
print('dropped %s change #%d of %s: %r' % (name, k, idc, dropped))
