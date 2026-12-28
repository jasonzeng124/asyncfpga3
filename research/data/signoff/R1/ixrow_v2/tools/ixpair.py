#!/usr/bin/env python3
"""ixpair.py HEAD_VERDICT V2_VERDICT -- every Ix row that is negative in HEAD: its controller, HEAD margin -> v2 margin
(v2 status) and v2's note in short (check passed / fell back: which leg, which cell kind)."""
import sys, re
def rows(p):
    out = {}
    for ln in open(p):
        if ln.startswith("#"): continue
        f = ln.rstrip("\n").split("\t")
        if len(f) < 5 or f[1] != "Ix": continue
        m = re.search(r"(bridge_i\.udut\.\S+)", f[3]); c = m.group(1).replace("bridge_i.udut.", "") if m else f[3]
        try: v = int(f[2])
        except ValueError: continue
        if c not in out or v < out[c][0]: out[c] = (v, f[0], f[4])
    return out
h, v = rows(sys.argv[1]), rows(sys.argv[2])
for c, (m, st, why) in sorted(h.items(), key=lambda kv: kv[1][0]):
    if m >= 0: continue
    m2, st2, why2 = v.get(c, (None, "-", ""))
    if "wait at every step" in why2: n = "check passed"
    elif "FELL BACK" in why2:
        legs = re.findall(r"(rise|fall) leg (?:enters \S+?\.(u\w+?)(?:\$\w+)?/A\d|: ([a-z ]+))", why2)
        n = "fell back: " + ", ".join("%s at %s" % (l[0], l[1] or l[2]) for l in legs)
    else: n = why2[-60:]
    print("%-50s %8d %-7s -> %8s %-7s %s" % (c, m, st, m2, st2, n))
