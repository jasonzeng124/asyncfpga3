#!/usr/bin/env python3
"""dbdi.py -- auditor helper c3: prjxray-db CARRY4 DI arcs (my own parse of timings/CLBL{L,M}_{L,R}.sdf): per class and
site type, range over the tile types; O5 vs <x>X; the _LFF / _LBOTH variants against their base; vs prims.v's 100 ps."""
import os, re, collections
DB = os.environ['XRAY_DB']
d = collections.defaultdict(dict)
for tt in ('CLBLL_L', 'CLBLL_R', 'CLBLM_L', 'CLBLM_R'):
    ct = inst = None
    for line in open(os.path.join(DB, 'timings', tt + '.sdf')):
        m = re.search(r'\(CELLTYPE "([^"]*)"\)', line)
        if m: ct = m.group(1); continue
        m = re.search(r'\(INSTANCE\s+([^)]*)\)', line)
        if m: inst = m.group(1).strip(); continue
        m = re.search(r'\(IOPATH (\S+) (\S+) \(([\d.]*)::([\d.]*)\)\(([\d.]*)::([\d.]*)\)\)', line)
        if m and ct and ct.startswith('CARRY4'):
            d[(tt, ct, inst)][(m.group(1), m.group(2))] = tuple(int(round(float(x) * 1000)) for x in m.groups()[2:])
classes = sorted({k[1] for k in d})
print('classes:', classes)
print('tile types identical per (class, site type)?', all(d[('CLBLL_L', c, s)] == d[(t, c, s)] for (t, c, s) in d if ('CLBLL_L', c, s) in d))
for st in ('SLICEL', 'SLICEM'):
    print('== %s CARRY4_O5 vs <x>X (FAST_MIN FAST_MAX SLOW_MIN SLOW_MAX ps); prims.v placeholder 100' % st)
    o5 = d[('CLBLM_L', 'CARRY4_O5', st)]
    for (a, z), v in sorted(o5.items()):
        x = d[('CLBLM_L', 'CARRY4_%sX' % 'ABCD'[int(a[2])], st)].get((a, z))
        print('  %s->%-4s O5 %s   X %s   X-O5 %s' % (a, z, v, x, tuple(p - q for p, q in zip(x, v)) if x else '-'))
    for c in classes:
        if c.endswith('_LFF') or c.endswith('_LBOTH'):
            b = c.rsplit('_', 1)[0]
            dd = [tuple(p - q for p, q in zip(v, d[('CLBLM_L', b, st)].get(k, v))) for k, v in d[('CLBLM_L', c, st)].items()]
            miss = sorted(set(d[('CLBLM_L', b, st)]) - set(d[('CLBLM_L', c, st)]))
            print('  %-16s vs %-10s max delta per column %s; arcs the variant lacks: %s' % (c, b, tuple(max(x[k] for x in dd) for k in range(4)), miss))
