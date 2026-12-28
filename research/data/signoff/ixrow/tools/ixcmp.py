#!/usr/bin/env python3
"""ixcmp.py HEAD_verdict.tsv PATCHED_verdict.tsv -- every Ix row's margin HEAD -> patched (and any non-Ix row that differs)."""
import sys
def rows(p):
    out = {}
    for ln in open(p):
        if ln.startswith("#"): continue
        f = ln.rstrip("\n").split("\t")
        if len(f) >= 4: out[(f[1], f[3])] = (f[0], f[2])
    return out
h, p = rows(sys.argv[1]), rows(sys.argv[2])
lower = other = 0
for k in sorted(set(h) | set(p)):
    a, b = h.get(k), p.get(k)
    if k[0] == "Ix" or (a and b and a[1] != b[1] and "Ix" in (a[0], b[0])):
        pass
    if k[0] != "Ix":
        if a != b: other += 1; print("NON-IX DIFF %s: %s -> %s" % (k, a, b))
        continue
    ma, mb = (int(a[1]) if a else None), (int(b[1]) if b else None)
    if ma is not None and mb is not None and mb < ma: lower += 1
    print("%-8s %-70s %8s -> %-8s %s" % (k[0], k[1].replace("bridge_i.udut.", "")[:70], ma, mb, "%s->%s" % (a[0] if a else "-", b[0] if b else "-")))
print("Ix rows lower under the patch: %d; non-Ix rows differing: %d" % (lower, other))
