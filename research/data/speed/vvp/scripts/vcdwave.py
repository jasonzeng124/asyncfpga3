#!/usr/bin/env python3
# vcdwave.py DUMP.VCD SCOPE_PREFIX [N] -- change times of every 1-bit wire under SCOPE_PREFIX (aliases resolved)
import sys, collections
f = open(sys.argv[1], errors="replace"); pre = sys.argv[2]; N = int(sys.argv[3]) if len(sys.argv) > 3 else 30
scope, names = [], collections.defaultdict(list)
for l in f:
    if l.startswith("$scope"): scope.append(l.split()[2])
    elif l.startswith("$upscope"): scope.pop()
    elif l.startswith("$var"):
        p = l.split(); names[p[3]].append(".".join(scope + [p[4]]))
    elif l.startswith("$enddefinitions"): break
want = {}
for k, ns in names.items():
    for n in ns:
        if n.startswith(pre): want[k] = n
ev = collections.defaultdict(list); t = 0
for l in f:
    if l[0] == "#": t = int(l[1:]); continue
    if l[0] in "01xz":
        k = l[1:].strip()
        if k in want: ev[want[k]].append((t, l[0]))
for n in sorted(ev):
    e = ev[n]; print("%-45s %4d  %s" % (n[len(pre):], len(e), " ".join("%d:%s" % (x[0] - 9400000, x[1]) for x in e[:N])))
