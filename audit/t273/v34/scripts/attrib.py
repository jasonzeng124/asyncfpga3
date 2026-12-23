#!/usr/bin/env python3
"""attrib.py RJDIR -- own attribution of land34's HEAD -> parts 1-5 re-judge diffs (committed rj/head vs rj/s5, 7 routes,
bands): every differing line of every common file, classed by MY patterns: Ch (a115_raw: 'RAM hold' / 'Ch '), I/Ix rows
(ixrow v2: lines naming rule I / Ix / 'one-edge' / 'COVERED' / 'leg'), header/path (runs dirs, rule_code, times, md5s
of rebuild), verdict header; everything else is printed as OTHER."""
import os, re, sys, difflib, collections
D = sys.argv[1]
SKIP = {"code.txt", "time.txt", "log.txt", "rj.log", "task.txt", "toolchain.txt", "rule.out", "rebuild_cache.txt"}
def cls(l):
    if re.search(r"RAM hold|^\s*[-+]?\s*Ch\b|\bCh\s+[-+]\d", l): return "Ch(a115_raw)"
    if re.search(r"\bIx?\b\s+[-+]?\d|rule I\b|\bIx\b|one-edge|COVERED|\bleg\b|rule_i|cross", l): return "I/Ix(ixrow_v2)"
    if re.search(r"/tmp/|rule_code=|code_head|wall|seconds|\d\d:\d\d:\d\d|bit md5|BITCFG|bits? [0-9a-f]{8}|rebuild", l): return "path/header"
    if re.search(r"^# verdict|verdict (CLEAN|NOT CLEAN)|status=", l): return "verdict-line"
    return "OTHER"
tot = collections.Counter(); others = []
for t in sorted(os.listdir(os.path.join(D, "head"))):
    a, b = os.path.join(D, "head", t), os.path.join(D, "s5", t)
    if not os.path.isdir(b): continue
    for f in sorted(set(os.listdir(a)) & set(os.listdir(b))):
        if f in SKIP: continue
        la = open(os.path.join(a, f), errors="replace").read().splitlines()
        lb = open(os.path.join(b, f), errors="replace").read().splitlines()
        if la == lb: continue
        for l in difflib.unified_diff(la, lb, lineterm="", n=0):
            if l.startswith(("---", "+++", "@@")): continue
            c = cls(l[1:]); tot[(t, f, c)] += 1
            if c == "OTHER": others.append("%s %s: %s" % (t, f, l[:220]))
for k in sorted(tot): print("%5d %s %s %s" % (tot[k], *k))
print("OTHER lines: %d" % len(others))
for o in others[:40]: print("  " + o)
