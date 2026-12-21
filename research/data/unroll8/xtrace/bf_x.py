#!/usr/bin/env python3
# bf_x.py ENVDIR -- the boundary flops (gsplit "BF" cells) and their Q / D nets: first time each is X after 1 us, from xdump.vcd
import re, sys, collections
E = sys.argv[1]
bf = [l.split()[1] for l in open(E + '/netlist_split.v.split.txt') if l.startswith('BF ')]
names = dict(l.split(None, 1) for l in open(E + '/names.map') if not l.startswith('#'))
q, dn = {}, {}
for l in open(E + '/netlist_split.v'):
    m = re.search(r'\) (c_\d+) \(.*\.D\((\w+)\).*\.Q\((\w+)\)', l)
    if m and m.group(1) in bf: q[m.group(3)] = m.group(1); dn[m.group(2)] = m.group(1)
ids = {}; want = set(q) | set(dn); t = 0; hdr = True; val = {}; firstx = {}; trans = collections.Counter()
for line in open(E + '/xdump.vcd'):
    if hdr:
        if line.startswith('$var'):
            p = line.split()
            if p[4] in want: ids[p[3]] = p[4]
        elif line.startswith('$enddef'): hdr = False
        continue
    if line[0] == '#': t = int(line[1:]); continue
    if line[0] in '01xz':
        i = line[1:].strip()
        if i in ids:
            n = ids[i]; trans[n] += 1
            if line[0] in 'xz' and t > 1000000 and n not in firstx: firstx[n] = t
            val[n] = line[0]
print("BF", len(bf), "Q nets found", len(q), "D nets", len(dn))
for n, tt in sorted(firstx.items(), key=lambda x: x[1])[:20]:
    c = q.get(n) or dn.get(n); print(tt, 'Q' if n in q else 'D', n, c, names.get(c, '?').strip()[:100], 'end', val.get(n), 'trans', trans[n])
