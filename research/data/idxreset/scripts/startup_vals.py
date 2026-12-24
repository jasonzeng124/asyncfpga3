#!/usr/bin/env python3
"""startup_vals.py ENVDIR REGEX [TMAX_PS] -- from a gen_xdump.py run (ENVDIR/xdump.vcd, ENVDIR/nets.map): for every
dumped net whose routed name matches REGEX, its value changes from t = 0 to TMAX_PS (default the whole dump), and
the first time it holds 0 / 1 (defined).  Prints one line per net:  name  first_defined_ps  changes(<=12)."""
import re, sys, collections
E, RX = sys.argv[1], re.compile(sys.argv[2]); TMAX = int(sys.argv[3]) if len(sys.argv) > 3 else None
nm = {}
for l in open(E + '/nets.map'):
    if not l.startswith('#'):
        a, _, b = l.strip().partition(' '); nm[a] = b
code = collections.defaultdict(list); hdr = True; t = 0
hist = collections.defaultdict(list)
for line in open(E + '/xdump.vcd'):
    if hdr:
        if line.startswith('$var'):
            p = line.split()
            if RX.search(nm.get(p[4], '')): code[p[3]].append(p[4])
        elif line.startswith('$enddef'): hdr = False
        continue
    c = line[0]
    if c == '#':
        t = int(line[1:])
        if TMAX is not None and t > TMAX: break
        continue
    if c in '01xz':
        k = line[1:].strip()
        if k in code:
            for n in code[k]: hist[n].append((t, c))
    elif c == 'b':
        v, k = line[1:].split()
        if k in code:
            for n in code[k]: hist[n].append((t, v))
for n in sorted(set(x for v in code.values() for x in v), key=lambda n: nm[n]):
    h = hist.get(n, [])
    fd = next((t for i, (t, v) in enumerate(h) if v in '01' and all(w in '01' for _, w in h[i:])), None)
    print("%-60s first_defined_ps %-9s %s" % (nm[n][:60], fd, " ".join("%d:%s" % tv for tv in h[:12])))
