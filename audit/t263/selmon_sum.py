#!/usr/bin/env python3
"""T263: one monitored GLS run -> one line: the corner, the audit's own verdict (every batch's odata == the own oracle,
runs agreed: mism_st bit 0 clear, no x in sig), the RISK count (select moving while a gate's request is high, per LUT),
the least select-stable time at any gate rise and where, and research's bench_gate verdict for comparison."""
import re, sys
log, exp, col, rv = sys.argv[1:5]
e = [l.split()[0] for l in open(exp) if l.strip()]
got, risk, mn = {}, {}, {}
for l in open(log):
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); got[int(d["batch"])] = d
    elif l.startswith("SELMON RISK"):
        p = l.split(); risk[p[2]] = risk.get(p[2], 0) + 1
    elif l.startswith("SELMON MIN"):
        p = l.split(); mn[p[2]] = (int(p[3]), int(p[5]))
def clean(d):     # runs agreed (mism_st bit 0 clear; an x / z mism_st is not clean) and no x / z in sig
    m = d.get("mism_st", "0")
    return re.fullmatch(r"[0-9a-fA-F]+", m) is not None and not int(m, 16) & 1 and not re.search(r"[xXzZ]", d.get("sig", ""))
ok = sum(1 for j, x in enumerate(e) if j in got and got[j]["odata"] == x and clean(got[j]))
w = min(mn.items(), key=lambda kv: kv[1][0]) if mn else ("-", (-1, 0))
print(f"{col}: OWN {'PASS' if ok == len(e) else 'FAIL'} {ok}/{len(e)} | RISK {sum(risk.values())} {risk if risk else ''}| "
      f"min select-stable at a gate rise {w[1][0]} ps ({w[0]}) over {len(mn)} LUTs | research: {rv}")
