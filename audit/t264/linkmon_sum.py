#!/usr/bin/env python3
"""T264: linkmon_sum.py RUN_LOG OWN_EXP COL BENCH_VERDICT [KERNEL_BENCH_V] -- the audit's verdict on one monitored run:
the bench's BENCHRES lines against OWN_EXP (one expected result word per vector line, hex), then per storage stage the least
time its data was stable at its request's rise (MIN), the late changes, and which stages are fed by a fused region."""
import re, sys
log, exp, col, bg = sys.argv[1:5]
bv = sys.argv[5] if len(sys.argv) > 5 else None
txt = open(log, errors="replace").read()
e = [l.split()[0] for l in open(exp) if l.strip()]
got = {}
for l in txt.splitlines():
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); got[int(d["batch"])] = d
def clean(d):     # runs agreed (mism_st bit 0 clear; an x / z mism_st is not clean) and no x / z in sig (as T263's selmon_sum.py)
    m = d.get("mism_st", "0")
    return re.fullmatch(r"[0-9a-fA-F]+", m) is not None and not int(m, 16) & 1 and not re.search(r"[xXzZ]", d.get("sig", ""))
okn = sum(1 for j, x in enumerate(e) if j in got and got[j]["odata"] == x and clean(got[j]))
own = ("PASS" if okn == len(e) else "FAIL") + " %d/%d" % (okn, len(e))
mins, late, latn = {}, {}, {}
for m in re.finditer(r"^LINKMON MIN (\S+) (\d+) (\d+)", txt, re.M):
    mins[m.group(1)] = min(mins.get(m.group(1), 1 << 60), int(m.group(2)))
for m in re.finditer(r"^LINKMON LATE (\S+) (\d+) (\d+)", txt, re.M):
    late[m.group(1)] = [max(late.get(m.group(1), [0])[0], int(m.group(2)))]
for m in re.finditer(r"^LINKMON LATEN (\S+) (\d+)", txt, re.M):
    latn[m.group(1)] = int(m.group(2))
xch = {}
for m in re.finditer(r"^LINKMON XCHG (\S+) ", txt, re.M):
    xch[m.group(1)] = xch.get(m.group(1), 0) + 1
reg = set()
if bv:
    src = open(bv).read()
    for name, d in re.findall(r"(?:bd_link|bd_pipe)\s*#\((?:[^()]|\([^()]*\))*\)\s*(\w+)\s*\(.*?\.data_in\(([^)]*)\)", src, re.S):
        if "_zdata" in d or re.search(r"\.z_data\(%s\)" % re.escape(d.strip()), src):
            reg.add(name)
print("%s own-oracle %s | bench_gate: %s" % (col, own, bg))
print("%s monitored stages with a MIN line: %d; with late changes: %d; with a data bit going to / from x after reset: %d (%s)"
      % (col, len(mins), len(late), len(xch), " ".join(sorted(xch)[:8])))
for k in sorted(mins, key=lambda k: mins[k]):
    tag = " REGION-OUT" if k.split(".")[0] in reg else ""
    st = "stage0" if ".many.stage[" not in k or ".many.stage[0]" in k else "inner"
    print("%s %s %s min=%d late=%s%s" % (col, st, k, mins[k], ("%d(latest +%dps)" % (latn.get(k, 1), late[k][0])) if k in late else 0, tag))
