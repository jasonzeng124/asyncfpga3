#!/usr/bin/env python3
"""vvpgraph.py T.vvp LO HI -- the functor graph of the vvp lines LO..HI (one DSP48E1 instance), with every label's
fanout in vvp's link order: postponed links (input label defined later in the file) in file order, then the parse-time
links (input label defined earlier) in reverse file order (README stage 3)."""
import re, sys
f, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
lines = open(f).read().split('\n')
# join continuation lines (modpath)
defs, order = {}, []          # label -> (line, kind, text)
lab_re = re.compile(r'^([LVvoE][A-Za-z0-9_]*(?:/[a-z]+)?)\s+(\.\S+)\s*(.*)$')
items = []
for i, l in enumerate(lines, 1):
    m = lab_re.match(l)
    if not m: continue
    lab, kind, rest = m.groups()
    defs.setdefault(lab, i)
    items.append((i, lab, kind, rest))
names = {}
for i, lab, kind, rest in items:
    if kind in ('.net', '.net/s', '.var', '.net/2u', '.var/s', '.net/2s'):
        mm = re.match(r'\*?"([^"]+)"', rest)
        if mm: names[lab] = mm.group(1)
fan = {}
links = []   # (src, dst, line, postponed)
tok = re.compile(r'\b((?:L|LS|v|o)_?0x[0-9a-f]+(?:_\d+)?|C4<[01xz]+>)')
for i, lab, kind, rest in items:
    if kind in ('.scope', '.timescale', '.thread', '.modpath'): continue
    body = rest
    if kind in ('.net', '.net/s', '.net/2u', '.net/2s'):
        body = rest.split(',', 2)[-1] if rest.count(',') >= 2 else ''
        body = re.sub(r'\d+ drivers', '', body)
    if kind.startswith('.var'): continue
    srcs = [t for t in tok.findall(body) if not t.startswith('C4<')]
    for s in srcs:
        links.append((s, lab, i, defs.get(s, 1 << 30) > i))
for s in set(x[0] for x in links):
    ls = [x for x in links if x[0] == s]
    post = [x for x in ls if x[3]]
    pt = [x for x in ls if not x[3]]
    fan[s] = [x[1] for x in post] + [x[1] for x in reversed(pt)]
for i, lab, kind, rest in items:
    if lo <= i <= hi and not kind.startswith('.scope'):
        nm = names.get(lab, '')
        print('%6d %-26s %-14s %-10s %s' % (i, lab, kind, nm, rest[:110]))
        if lab in fan:
            print('        fanout: ' + ' '.join('%s(%s)' % (d, names.get(d, '')) for d in fan[lab]))
