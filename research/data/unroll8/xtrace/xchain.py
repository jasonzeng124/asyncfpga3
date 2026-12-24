#!/usr/bin/env python3
# xchain.py ENVDIR NET T [STEPS] -- follow an X pulse back in time: at each step, the driver cell of NET, the input pin whose copy
# went to x most recently at or before t (its x time), then that pin copy's source net (ICBUF .I) at its own last x time <= that.
import re, sys, bisect, collections
E, NET, T = sys.argv[1], sys.argv[2], int(sys.argv[3]); STEPS = int(sys.argv[4]) if len(sys.argv) > 4 else 40
icb = {}; drv = {}; cins = {}; ctyp = {}
for l in open(E + '/netlist_split.v'):
    m = re.search(r'(\w+) \(\s*\.I\(\s*(\w+)\s*\)\s*,\s*\.O\(\s*(\w+)\s*\)\s*\)', l)
    if m and 'ICBUF' in l: icb[m.group(3)] = m.group(2); continue
    m = re.match(r'\s*(\w+) #\((.*?)\) (c_\d+) \((.*)\);', l)
    if m:
        c = m.group(3); ctyp[c] = m.group(1)
        for p, w in re.findall(r'\.(\w+)\((\w+)\)', m.group(4)):
            if re.match(r'^(O[56]|Q|O|P\d+|CO\d|O\d|OUT)$', p): drv[w] = (c, p)
            else: cins.setdefault(c, []).append((p, w))
nm = {}
for l in open(E + '/nets.map'):
    if not l.startswith('#'):
        a, _, b = l.strip().partition(' '); nm[a] = b
names = dict(l.split(None, 1) for l in open(E + '/names.map') if not l.startswith('#'))
ids = {}; t = 0; hdr = True; xt = collections.defaultdict(list); prev = {}
for line in open(E + '/xdump.vcd'):
    if hdr:
        if line.startswith('$var'): p = line.split(); ids[p[3]] = p[4]
        elif line.startswith('$enddef'): hdr = False
        continue
    if line[0] == '#':
        t = int(line[1:])
        if t > T: break
        continue
    if line[0] in '01xz':
        i = line[1:].strip(); n = ids[i]
        if line[0] in 'xz' and prev.get(n) != 'x': xt[n].append(t)
        prev[n] = 'x' if line[0] in 'xz' else line[0]
def lastx(n, t):
    L = xt.get(n, []); k = bisect.bisect_right(L, t) - 1
    return L[k] if k >= 0 else None
net, t = NET, T
for s in range(STEPS):
    tx = lastx(net, t)
    c, p = drv.get(net, ('?', '?'))
    print('%9s %-8s %-70s <- %s %s.%s %s' % (tx, net, nm.get(net, '')[:70], ctyp.get(c, '?'), c, p, names.get(c, '').strip()[:40]))
    if tx is None or c == '?': break
    best = None
    for pp, w in cins.get(c, []):
        x = lastx(w, tx)
        if x is not None and (best is None or x > best[0]): best = (x, pp, w)
    if not best: print('   no input pin went x by', tx); break
    x, pp, w = best; src = icb.get(w, w)
    print('   pin %s %s x at %s (src %s)' % (pp, w, x, src))
    net, t = src, x
