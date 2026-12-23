#!/usr/bin/env python3
"""memcmp.py MEMEXP RUN_LOG -- every BENCHMEM batch=B mem=M data=... line against memexp.txt's call=B mem=M data=...
(the oracle's final arrays, as the draws judged them). Prints per (batch, mem) same / DIFF (n words differing)."""
import re, sys
exp = {}
for l in open(sys.argv[1]):
    m = re.match(r"call=(\d+) mem=(\d+) data=(\S+)", l)
    if m: exp[(int(m.group(1)), int(m.group(2)))] = m.group(3).split(",")
got = {}
for l in open(sys.argv[2]):
    m = re.match(r"BENCHMEM batch=(\d+) mem=(\d+) n=\d+ data=(\S+)", l)
    if m: got[(int(m.group(1)), int(m.group(2)))] = m.group(3).split(",")
bad = 0
for k in sorted(set(exp) | set(got)):
    e, g = exp.get(k), got.get(k)
    if e is None: print(k, "not in memexp (not judged)"); continue
    if g is None: print(k, "MISSING in run"); bad += 1; continue
    nd = sum(1 for a, b in zip(e, g) if a.lower() != b.lower()) + abs(len(e) - len(g))
    print(k, "same" if nd == 0 else "DIFF %d words" % nd); bad += nd > 0
print("memcmp: %s" % ("ALL SAME" if bad == 0 else "%d DIFFER" % bad))
