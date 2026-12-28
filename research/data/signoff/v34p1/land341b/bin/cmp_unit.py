#!/usr/bin/env python3
"""cmp_unit.py REF NEW -- exit codes per test block ("[name] ..." ... "exit N") of two run_unit outputs, in order."""
import sys, re
def rd(f):
    out, cur = [], None
    for l in open(f):
        m = re.match(r'^\[(.*)\] \d\d:\d\d:\d\d$', l.rstrip('\n'))
        if m: cur = m.group(1); continue
        m = re.match(r'^exit (\S+)$', l.strip())
        if m and cur is not None: out.append((cur, m.group(1))); cur = None
    return out
a, b = rd(sys.argv[1]), rd(sys.argv[2])
same = sum(1 for x, y in zip(a, b) if x == y)
print(("IDENTICAL" if a == b else "DIFFERENT") + " %d/%d (ref %d blocks, new %d)" % (same, max(len(a), len(b)), len(a), len(b)))
for i in range(max(len(a), len(b))):
    x = a[i] if i < len(a) else ("-", "-"); y = b[i] if i < len(b) else ("-", "-")
    print("[%s]\texit %s%s" % (y[0], y[1], "" if x == y else "\t<- ref [%s] exit %s" % x))
sys.exit(0 if a == b else 1)
