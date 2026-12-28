#!/usr/bin/env python3
"""rowcover.py HEAD_ROWS ARM_ROWS -- per-input mux lines (selline): every rule family that has a row at a mux cell
umux<n> in the one-line control (signoff_rows.tsv) must have a row at EVERY leg umux<n>.uleg<k> of the arm.
Families: A (tighten), A' (A' or A'm: which one depends on pairing), A'j, F (drain).  Exit 1 on a lost row."""
import re, sys
from collections import defaultdict

FAM = {"A": "A", "A'": "A'", "A'm": "A'", "A'j": "A'j", "F": "F"}


def rows(path):
    out = defaultdict(set)                                     # (family) -> {site}
    for line in open(path):
        f = line.rstrip("\n").split("\t")
        if not f or " " not in f[0]:
            continue
        kind, site = f[0].split(" ", 1)
        if kind in FAM:
            out[FAM[kind]].add(re.sub(r"\.udly$", "", site))
    return out


head, arm = rows(sys.argv[1]), rows(sys.argv[2])
legs = defaultdict(set)
for fam in arm.values():
    for s in fam:
        m = re.match(r"^(.*\.umux\d+)\.uleg(\d+)$", s)
        if m:
            legs[m.group(1)].add(int(m.group(2)))
bad = 0
for fam in sorted(head):
    for s in sorted(head[fam]):
        if not re.search(r"\.umux\d+$", s):
            continue
        ks = sorted(legs.get(s, ()))
        if not ks:
            print("LOST %s %s: no leg of this mux has any row in the arm" % (fam, s)); bad += 1; continue
        miss = [k for k in ks if "%s.uleg%d" % (s, k) not in arm.get(fam, ())]
        if miss:
            print("LOST %s %s: legs %s have no %s row" % (fam, s, miss, fam)); bad += 1
        else:
            print("ok   %s %s: legs %s" % (fam, s, ks))
print("rowcover: %d lost" % bad)
sys.exit(1 if bad else 0)
