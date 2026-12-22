#!/usr/bin/env python3
"""T269 esplit judge: one GLS log against OUR oracle (oracle/oracle, gcc on prime.c's own prime()).
usage: judge.py VECFILE LOG [steer-regex]
Per batch j: PASS iff BENCHRES batch=j is DONE, completed == n, odata == prime(op0) from the oracle, op0 == vector j,
mism_st bit0 (FIXED-mode repeatability mismatch) clear, sig == rotl(r)^r (2 runs, both r) and no x/z.
Also: HANG count, STEERMON (t83 monitor) final min rise margin + violations per steer (all, and the regex's),
LATCHMON violations."""
import re, subprocess, sys, os
vec, log = sys.argv[1], sys.argv[2]
rx = re.compile(sys.argv[3] if len(sys.argv) > 3 else r"ucond_br(9|1[0-5])\b")
ORA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "oracle", "oracle")
exp = {}
for l in subprocess.run([ORA, vec], capture_output=True, text=True, check=True).stdout.split("\n"):
    if l.strip():
        j, op, r = l.split(); exp[int(j)] = (op, int(r))
got, steer, latch_bad, hang = {}, {}, 0, 0
for l in open(log, errors="replace"):
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); d["state"] = l.split()[-1]; got[int(d["batch"])] = d
        if d["state"] == "HANG": hang += 1
    m = re.match(r"STEERMON t=(\d+) (\S+) rises=(\d+) min_rise_margin_ps=(-?\d+) violations=(\d+)", l)
    if m: steer[m[2]] = (int(m[3]), int(m[4]), int(m[5]))
    if l.startswith("STEERMON VIOLATION"): pass
    if l.startswith("LATCHMON") and re.search(r"violations=[1-9]", l): latch_bad += 1
def rotl(x): return ((x << 1) | (x >> 31)) & 0xFFFFFFFF
ok, bad = 0, []
for j, (op, r) in sorted(exp.items()):
    d = got.get(j)
    why = None
    if d is None: why = "missing"
    elif d["state"] != "DONE": why = d["state"]
    elif d["op0"] != op: why = "op0 %s != %s" % (d["op0"], op)
    elif d["completed"] != d["n"]: why = "completed %s/%s" % (d["completed"], d["n"])
    elif re.search(r"[xXzZ]", d.get("odata", "") + d.get("sig", "")): why = "x/z"
    elif int(d["odata"], 16) != r: why = "odata %s != %d" % (d["odata"], r)
    elif int(d.get("mism_st", "0"), 16) & 1: why = "mismatch_sticky"
    elif int(d.get("mism_st", "0"), 16) & 4: why = "mism_st bit2 (bench_gate.py's hf: not a pass)"
    elif "sig" in d and int(d["sig"], 16) != (rotl(r) ^ r): why = "sig %s != %08x" % (d["sig"], rotl(r) ^ r)
    if why: bad.append("batch %d n=%s exp %d: %s" % (j, op, r, why))
    else: ok += 1
sel = {k: v for k, v in steer.items() if rx.search(k)}
print("agreement %d/%d with own oracle; HANG %d; latch-monitor lines with violations %d" % (ok, len(exp), hang, latch_bad))
for b in bad[:12]: print("  FAIL " + b)
if steer:
    allmin = min(steer.items(), key=lambda kv: kv[1][1])
    print("steer monitor: %d steers, total violations %d, min rise margin %d ps at %s" % (
        len(steer), sum(v[2] for v in steer.values()), allmin[1][1], allmin[0]))
for k in sorted(sel, key=lambda s: int(re.search(r"br(\d+)", s).group(1)) * 10 + (s.endswith("LUT6"))):
    print("  %-40s rises %6d  min_rise_margin_ps %7d  violations %d" % (k, *sel[k]))
cyc = sum(int(d["cycles"]) for d in got.values() if d.get("cycles", "x").isdigit())
print("cycles (sum over batches) %d" % cyc)
