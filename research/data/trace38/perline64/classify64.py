#!/usr/bin/env python3
"""classify64.py RUNDIR... -- per batch of one perline64 judge (RUNDIR = perline/fold64_s1/d4_UXORI7_L/g_mM): the bench's
BENCHRES line against the C's answer (task/exp.txt): ok, WRONG (odata != the C), X (x / z in sig), MISM (the batch's
runs disagree, mism_st bit 0), HOLD (mism_st bit 2), HANG (completed < n), MISSING (no BENCHRES for the batch)."""
import os, re, sys
WD = os.environ["SHARED"] + "/helpers/perline64"
EXP = open(WD + "/task/exp.txt").read().split()
for rd in sys.argv[1:]:
    got = {}
    for l in open(os.path.join(rd, "benchres.txt")):
        if l.startswith("BENCHRES"):
            d = dict(re.findall(r"(\w+)=(\S+)", l)); got[int(d["batch"])] = d
    out = []
    for j, e in enumerate(EXP):
        d = got.get(j)
        if d is None: out.append("%d:MISSING" % j); continue
        t = []
        if d["completed"] != d["n"]: t.append("HANG(%s/%s)" % (d["completed"], d["n"]))
        if re.search(r"[xXzZ]", d.get("sig", "")): t.append("X(sig=%s)" % d["sig"])
        ms = d.get("mism_st", "0")
        if re.search(r"[xXzZ]", ms): t.append("X(mism_st=%s)" % ms)
        else:
            if int(ms, 16) & 1: t.append("MISM")
            if int(ms, 16) & 4: t.append("HOLD")
        if d["odata"] != e: t.append("WRONG(%s!=%s)" % (d["odata"], e))
        out.append("%d:%s" % (j, "+".join(t) if t else "ok"))
    print("%s  %s" % (rd.replace(WD + "/", ""), " ".join(out)))
