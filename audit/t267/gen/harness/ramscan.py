#!/usr/bin/env python3
"""ramscan.py DIR -- on a real route's vvp trace (DIR/v.tr, nettrace.vpi), for every RAMB18 port A: the time from
each data-class pin change (ADDR / DI / WE / EN / RST) to the nearest CLKARDCLK rising edge, before and after.  A 0 ps
distance is the F3 situation (gen and vvp may order the clk and data threads differently)."""
import sys, os, collections, bisect
sys.path.insert(0, '/tmp/bot/t267/gen/src')
import netparse
d = sys.argv[1]
ir = netparse.parse(os.path.join(d, 'netlist_split.v'))
rams = [(name, pt) for typ, name, pd, pt, ln in ir['cells'] if typ == 'RAMB18E1_RAMB18E1']
want = {}
for name, pt in rams:
    for p, s in pt.items():
        if s and not s.startswith("1'b"):
            want.setdefault(s, []).append((name, p))
ch = collections.defaultdict(list)
for line in open(os.path.join(d, 'v.tr')):
    a = line.split()
    if len(a) == 3 and a[0] != 'I' and a[1] in want:
        ch[a[1]].append((int(a[0]), a[2]))
for name, pt in rams:
    ck = pt.get('CLKARDCLK')
    rises = [t for i, (t, v) in enumerate(ch.get(ck, [])) if v == '1' and t > 0]
    cls = collections.defaultdict(lambda: [10 ** 9, 10 ** 9, 0])
    for p, s in pt.items():
        c = 'ADDR' if p.startswith('ADDRA') else 'DI' if p.startswith(('DIADI', 'DIPADIP')) else 'WE' if p.startswith('WEA') else \
            'EN' if p == 'ENARDEN' else 'RST' if p == 'RSTRAMARSTRAM' else None
        if not c or not s or s.startswith("1'b"):
            continue
        for t, v in ch.get(s, []):
            if t == 0:
                continue
            k = bisect.bisect_left(rises, t)
            if k < len(rises):
                cls[c][0] = min(cls[c][0], rises[k] - t)         # change before the next rise: setup margin
            if k > 0 or (k < len(rises) and rises[k] == t):
                prev = rises[k] if (k < len(rises) and rises[k] == t) else rises[k - 1]
                cls[c][1] = min(cls[c][1], t - prev)             # change after the last rise: hold margin
            if k < len(rises) and rises[k] == t:
                cls[c][2] += 1
    print(name, 'clk', ck, 'rises', len(rises), ' '.join('%s:setup>=%d hold>=%d same_ps=%d' % (c, v[0], v[1], v[2]) for c, v in sorted(cls.items())))
