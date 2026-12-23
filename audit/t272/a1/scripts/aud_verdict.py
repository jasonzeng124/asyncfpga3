#!/usr/bin/env python3
"""aud_verdict.py RUN.log ORACLE.exp -- auditor's own verdict (independent of bench_gate.sh's code).
PASS iff: one BENCHRES line per oracle line (batch 0..N-1, in order), each DONE, completed == n, mism_st == 2
(bit1 hold_valid only: no run mismatch bit0, no hold_fallback bit2), odata == the C oracle's value, no x/z in
sig/odata, and no RAMB18 line.  Prints: PASS k/N | FAIL k/N bad=<batches>(<why>)."""
import re, sys
exp = [l.split()[0].lower() for l in open(sys.argv[2]) if l.strip()]
rows = [dict(re.findall(r"(\w+)=(\S+)", l)) | {"_end": l.split()[-1]} for l in open(sys.argv[1], errors="replace") if l.startswith("BENCHRES ")]
ramb = sum(1 for l in open(sys.argv[1], errors="replace") if l.startswith("RAMB18"))
bad = []
for i, e in enumerate(exp):
    if i >= len(rows):
        bad.append("%d(missing)" % i); continue
    r = rows[i]; why = []
    if int(r["batch"]) != i: why.append("batchno")
    if r["_end"] != "DONE": why.append(r["_end"])
    if r["completed"] != r["n"]: why.append("completed=%s/%s" % (r["completed"], r["n"]))
    if r["mism_st"] != "2": why.append("mism_st=%s" % r["mism_st"])
    if re.search(r"[xzXZ]", r["sig"] + r["odata"]): why.append("x")
    elif r["odata"].lower() != e: why.append("odata=%s!=%s" % (r["odata"], e))
    if why: bad.append("%d(%s)" % (i, ",".join(why)))
if len(rows) > len(exp): bad.append("extra_rows=%d" % (len(rows) - len(exp)))
if ramb: bad.append("RAMB18_lines=%d" % ramb)
nb = len([b for b in bad if b[0].isdigit()])
print("%s %d/%d%s" % ("FAIL" if bad else "PASS", len(exp) - nb, len(exp), (" bad=" + " ".join(bad)) if bad else ""))
