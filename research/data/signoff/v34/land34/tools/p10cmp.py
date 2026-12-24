#!/usr/bin/env python3
"""p10cmp.py A B -- p10.sh's comparison: B (signoff_verdict.sh) output dirs A (parts 1-9) and B (v3). Text files compared
with each run's own output path masked (A and B are written under /tmp/bot/tmp/l34/p10/<tree>/); result.json compared with
"parts_terms" dropped and the cache's "code" (a hash of the code that ran: differs by construction) removed. PASS iff no
other difference and parts_terms appears on rule S rows only (and nowhere in A)."""
import json, os, sys
a, b = sys.argv[1:3]; ta, tb = a.split("/p10/")[1].split("/")[0], b.split("/p10/")[1].split("/")[0]
def m(t, tree): return t.replace("/p10/%s/" % tree, "/p10/T/")
def strip(o):
    if isinstance(o, dict): return {k: strip(v) for k, v in o.items() if k != "parts_terms"}
    if isinstance(o, list): return [strip(v) for v in o]
    return o
def count(o, rules):
    if isinstance(o, dict):
        if "parts_terms" in o: rules[o.get("rule")] = rules.get(o.get("rule"), 0) + 1
        for v in o.values(): count(v, rules)
    elif isinstance(o, list):
        for v in o: count(v, rules)
nf = nj = 0; bad = []; pa = {}; pb = {}
for root, _, files in os.walk(a):
    for f in files:
        p = os.path.join(root, f); q = os.path.join(b, os.path.relpath(p, a)); rel = os.path.relpath(p, a)
        if f.endswith((".time",)) or f == "time.txt": continue
        if not os.path.exists(q): bad.append("missing " + rel); continue
        if f.endswith(".json"):
            ja, jb = json.loads(m(open(p).read(), ta)), json.loads(m(open(q).read(), tb))
            for j in (ja, jb):
                if isinstance(j, dict): j.pop("code", None)
            count(ja, pa); count(jb, pb); nj += 1
            if strip(ja) != strip(jb): bad.append("json differs beyond parts_terms: " + rel)
        else:
            try: x, y = m(open(p).read(), ta), m(open(q).read(), tb)
            except UnicodeDecodeError: x, y = open(p, "rb").read(), open(q, "rb").read()
            nf += 1
            if x != y: bad.append("differs: " + rel)
ok = not bad and set(pb) == {"S"} and not pa
print("p10: %d text files compared (output path masked), %d json compared without parts_terms / code; parts_terms by rule: 1-9 %s, v3 %s; differences: %d %s" % (nf, nj, pa, pb, len(bad), bad[:6]))
print("p10 %s" % ("PASS" if ok else "FAIL"))
sys.exit(0 if ok else 1)
