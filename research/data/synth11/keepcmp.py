#!/usr/bin/env python3
"""keepcmp.py A.json B.json -- the hand-instanced (keep) LUT cells of two synthesized netlists: same names, same types,
same INIT? (an arm may only change the LUTs ABC maps; a keep'd delay-line / latch / C-element LUT must come through as is)"""
import json, sys
def keeps(f):
    d = json.load(open(f)); r = {}
    for mn, m in d['modules'].items():
        for cn, c in m['cells'].items():
            if c['type'].startswith('LUT') and 'keep' in c.get('attributes', {}):
                r[(mn, cn)] = (c['type'], c['parameters'].get('INIT'))
    return r
a, b = keeps(sys.argv[1]), keeps(sys.argv[2])
print('keep LUTs: %d vs %d; only in A %d, only in B %d, type/INIT differ %d' % (
    len(a), len(b), len(set(a) - set(b)), len(set(b) - set(a)), sum(1 for k in set(a) & set(b) if a[k] != b[k])))
for k in list(set(a) - set(b))[:3]: print('  only A', k, a[k])
for k in list(set(b) - set(a))[:3]: print('  only B', k, b[k])
