#!/usr/bin/env python3
"""rtl_check.py KERNEL DESIGN_DIR LOOPS_JSON TRACE -- PROGRAM 13 a (helper h13a): compares, per call and per loop, the
header executions, back edges and back-edge interval cycles that loops.py measured in dynamatic_est.py's model with
those of Dynamatic's exported Verilog (rtl_ii.py's trace of each header control_merge's outs transfers). Exit 1 on any
difference. --neg adds 1 cycle to the model's first loop's intervals in call 0 (negative control: must exit 1)."""
import collections
import json
import sys

a = sys.argv[1:]
neg = "--neg" in a
a = [x for x in a if x != "--neg"]
k, ddir, jp, tr = a
J = json.load(open(jp))
cm2h = {L["cm"]: h for h, L in J["loops"].items()}
fires = collections.defaultdict(list)
for ln in open(tr):
    _, cm, call, cyc, idx = ln.split()
    fires[(int(call), cm2h[cm])].append((int(cyc), int(idx)))
bad = 0
n = 0
for ci, c in enumerate(J["calls"]):
    for h, v in c["loops"].items():
        back = set(J["loops"][h]["back"])
        fs = fires.get((ci, h), [])
        rb = sum(1 for f in fs[1:] if f[1] in back)
        ri = sum(fs[j][0] - fs[j - 1][0] for j in range(1, len(fs)) if fs[j][1] in back)
        mi = v["incl"] + (1 if neg and ci == 0 and h == sorted(c["loops"], key=int)[0] else 0)
        ok = (len(fs), rb, ri) == (v["execs"], v["backs"], mi)
        n += 1
        if not ok:
            bad += 1
            print("  DIFF %s call %d h%s: rtl execs %d backs %d interval cycles %d | model %d %d %d" % (
                k, ci, h, len(fs), rb, ri, v["execs"], v["backs"], mi))
print("rtl_check %s %s: %d (call, loop) pairs, %d differ" % (k, ddir.split("/dyn38/")[-1], n, bad))
sys.exit(1 if bad else 0)
