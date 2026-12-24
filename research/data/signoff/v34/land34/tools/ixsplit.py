#!/usr/bin/env python3
"""ixsplit.py A_VERDICT B_VERDICT -- part 9 item 3: per Ix row (keyed by its node), accepted (one-edge chain check used) or
FELL BACK (+ the reason with pin names kept), in verdict A and verdict B; prints rows whose class differs and a summary.
A row is 'accepted' when its why-text has no 'FELL BACK'. Exit 0 iff the same rows are accepted and every fallback reason
is equal (reason text after 'fail closed):', margins stripped)."""
import re, sys
def load(p):
    d = {}
    for l in open(p).read().splitlines()[2:]:
        f = l.split("\t")
        if len(f) < 5 or f[1] != "Ix": continue
        node = f[3].split()[-1]; w = f[4]
        if "FELL BACK" in w:
            r = w.split("FELL BACK", 1)[1]
            r = r.split("fail closed)", 1)[-1]
            r = re.sub(r"-?\d+ ps", "N ps", r).strip(" :")
            c = "fell back: " + r
        else:
            c = "accepted"
        d.setdefault(node, []).append((c, f[0], f[2]))
    return d
A, B = load(sys.argv[1]), load(sys.argv[2])
diff = 0
for k in sorted(set(A) | set(B)):
    ca = sorted(x[0] for x in A.get(k, [])); cb = sorted(x[0] for x in B.get(k, []))
    if ca != cb:
        diff += 1
        print("DIFF %s\n   A %s\n   B %s" % (k, [(x[0][:110], x[1], x[2]) for x in A.get(k, [])], [(x[0][:110], x[1], x[2]) for x in B.get(k, [])]))
def summ(D):
    a = sum(1 for v in D.values() for x in v if x[0] == "accepted"); n = sum(len(v) for v in D.values())
    return "%d Ix rows, %d accepted, %d fell back" % (n, a, n - a)
neg = lambda D: ["%s %s %s" % (k, x[1], x[2]) for k, v in sorted(D.items()) for x in v if int(x[2]) < 0]
print("A %s: %s; negative: %s" % (sys.argv[1], summ(A), neg(A)))
print("B %s: %s; negative: %s" % (sys.argv[2], summ(B), neg(B)))
print("ixsplit: %s -- rows whose accept / fall-back class or reason differs: %d" % ("SAME" if diff == 0 else "DIFFERENT", diff))
sys.exit(1 if diff else 0)
