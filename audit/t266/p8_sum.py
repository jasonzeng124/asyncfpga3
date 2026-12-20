#!/usr/bin/env python3
"""T266: the p8 fuzz per kernel: the p8 form at v30 judged right on the full run (plain) or on its first 6 calls (c6),
under jitter (j1), and the default form; any WRONG / HANG anywhere; how many p8 forms ran through the fallback (fb).
usage: p8_sum.py RESULTS PRED"""
import collections, sys
last = {}
for l in open(sys.argv[1]):
    p = [x.strip() for x in l.split(" | ")]
    if len(p) < 4: continue
    k, f, arm, mode = p[0].split()
    last[(k, f, arm, mode)] = (p[1] + " " + p[2], p[3])
ks = [l.strip() for l in open(sys.argv[2]) if l.strip()]
def v(key):
    x = last.get(key)
    if not x: return "-"
    s = x[0]
    return "OK" if s.startswith("OWN-OK") else "WRONG" if s.startswith("OWN-BAD") else "wall" if s.startswith("WALLTIMEOUT") \
        else "HANG" if "TIMEOUT" in s else "other"
c = collections.Counter(); bad = []
for k in ks:
    p8 = v((k, "p8", "NEW", "plain")); c6 = v((k, "p8", "NEW", "c6")); j1 = v((k, "p8", "NEW", "j1")); d = v((k, "def", "NEW", "plain"))
    judged = "full" if p8 == "OK" else "6 calls" if c6 == "OK" else "not judged"
    c[f"p8 at v30 judged right: {judged}"] += 1
    c[f"p8 jitter 1: {j1}"] += 1; c[f"default form: {d}"] += 1
    fb = last.get((k, "p8", "NEW", "plain"), ("", ""))[1]
    if judged != "not judged": c[f"p8 judged right, built through the fallback: {fb}"] += 1
    if "WRONG" in (p8, c6, j1, d) or "HANG" in (p8, c6, j1, d) or "other" in (p8, c6, j1, d): bad.append((k, p8, c6, j1, d))
print("predicated kernels:", len(ks))
for key in sorted(c): print(f"  {key}: {c[key]}")
print("any WRONG / HANG / other:", bad)
fb = collections.Counter((f, last[(k, f, "NEW", "plain")][1]) for k in ks for f in ("p8", "def") if (k, f, "NEW", "plain") in last)
for key in sorted(fb): print(f"  {key[0]} form at v30 (128), any verdict, built through the fallback: {key[1]}: {fb[key]}")
raw = collections.Counter((k[1], k[2], k[3], x[0].split()[0]) for k, x in last.items())
print("all runs (form arm mode first-word):")
for key in sorted(raw): print("  ", *key, raw[key])
