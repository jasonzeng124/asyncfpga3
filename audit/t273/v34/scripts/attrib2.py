#!/usr/bin/env python3
"""attrib2.py RJDIR A B -- strict row-level attribution between two committed re-judge sets (e.g. head vs s5):
for every verdict_*.tsv, rows keyed by (rule, key); report rows whose status or margin changed, rows added/removed,
and rows where only the 'why' text changed, grouped by rule letter."""
import os, sys, collections
D, A, B = sys.argv[1:4]
def rows(p):
    r = {}
    for l in open(p, errors="replace"):
        if l.startswith("#") or l.startswith("status\t"): continue
        f = l.rstrip("\n").split("\t")
        if len(f) < 4: continue
        r.setdefault((f[1], f[3]), []).append((f[0], f[2], "\t".join(f[4:])))
    return r
tot = collections.Counter(); ex = []
for t in sorted(os.listdir(os.path.join(D, A)), key=lambda x: int(x) if x.isdigit() else 0):
    for f in sorted(os.listdir(os.path.join(D, A, t))):
        if not (f.startswith("verdict_") and f.endswith(".tsv")): continue
        pb = os.path.join(D, B, t, f)
        if not os.path.exists(pb): continue
        ra, rb = rows(os.path.join(D, A, t, f)), rows(pb)
        for k in sorted(set(ra) | set(rb)):
            a, b = ra.get(k), rb.get(k)
            if a == b: continue
            if a is None: c = "added"
            elif b is None: c = "removed"
            elif [(x[0], x[1]) for x in a] != [(x[0], x[1]) for x in b]: c = "status/margin"
            else: c = "why-text"
            tot[(t, f, k[0], c)] += 1
            if c != "why-text": ex.append("%s %s %s %s: %s -> %s" % (t, f, k[0], c, [(x[0], x[1]) for x in a or []], [(x[0], x[1]) for x in b or []]))
for k in sorted(tot): print("%4d %s %s rule=%s %s" % (tot[k], *k))
print("non-text changes:"); [print("  " + e[:200]) for e in ex]
