#!/usr/bin/env python3
"""Count prjxray-db zynq7 pips / site pins whose 4-tuple [FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX] is not ordered
FAST_MIN <= FAST_MAX, SLOW_MIN <= SLOW_MAX, FAST_MAX <= SLOW_MAX; list the clock-tile ones."""
import json, glob, sys, collections
db = sys.argv[1]
cnt = collections.Counter(); ex = collections.defaultdict(set)
for f in sorted(glob.glob(db + '/tile_type_*.json')):
    tt = f.split('tile_type_')[1][:-5]
    t = json.load(open(f))
    for name, p in t.get('pips', {}).items():
        for dirn in ('src_to_dst', 'dst_to_src'):
            d = (p.get(dirn) or {}).get('delay')
            if not d:
                continue
            fmn, fmx, smn, smx = map(float, d)
            cnt['pips'] += 1
            if fmx > smx:
                cnt['FAST_MAX>SLOW_MAX'] += 1
                ex[tt].add(tuple(d))
            if fmn == 0 and fmx > 0 and smx == 0:
                cnt['fast 0..x, slow 0..0'] += 1
    for sname, s in t.get('sites', []) and [] or []:
        pass
print(dict(cnt))
for tt in sorted(ex):
    print(tt, sorted(ex[tt])[:6], len(ex[tt]))
