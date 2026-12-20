#!/usr/bin/env python3
"""T266: run2.sh results per (kernel, form): the LAST line of each (arm, mode), verdicts counted; a function is OK when every
judged run is OWN-OK; WALLTIMEOUT / bench mismatch are not judged.  usage: rtl_sum.py RESULTS [only-prefix]"""
import collections, sys
last = {}
for l in open(sys.argv[1]):
    p = [x.strip() for x in l.split(" | ")]
    if len(p) < 3: continue
    k, f, arm, mode = p[0].split()
    last[(k, f, arm, mode)] = (p[1], p[2] if len(p) > 3 else "", p[-3] if len(p) > 4 else "")
v = collections.Counter(); per = collections.defaultdict(dict)
def verdict(s):
    if s.startswith("OWN-OK"): return "OK"
    if s.startswith("OWN-BAD"): return "WRONG"
    if s.startswith("WALLTIMEOUT"): return "walltimeout"
    if "MEMTB TIMEOUT" in s or "TIMEOUT" in s: return "HANG"
    if s.startswith("EMIT-REFUSED"): return "refused"
    return "unjudged"
for (k, f, arm, mode), (s, summ, fb) in last.items():
    x = verdict(s + " " + summ); v[(f"{f} {arm} {mode}", x)] += 1; per[(k, f)][(arm, mode)] = x
for key in sorted(v): print(f"  {key[0]:18s} {key[1]:12s} {v[key]}")
bad = [(k, d) for k, d in per.items() if any(x in ("WRONG", "HANG") for x in d.values())]
print("functions:", len(per), "| any WRONG / HANG:", len(bad))
for k, d in bad: print("  ", k, d)
