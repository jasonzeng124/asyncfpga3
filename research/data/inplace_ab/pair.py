#!/usr/bin/env python3
"""pair.py: v17ip (in place) against v17t8 per (kernel, seed), from claude/cluster results (git show)."""
import subprocess, re, math, statistics as st, sys
def sh(c):
    return subprocess.run(c, shell=True, capture_output=True, text=True, cwd="/tmp/bot/repo").stdout
def tasks(part):
    s = sh("git show origin/claude/cluster:results/%s/status.txt" % part)
    out = {}
    for l in s.splitlines():
        f = l.split()
        if f and f[0].isdigit(): out[int(f[0])] = (f[1], f[2] if len(f) > 2 else "-")
    return out
def res(part, t):
    r = sh("git show origin/claude/cluster:results/%s/%d/result.txt 2>/dev/null" % (part, t)).strip()
    return r.splitlines()[-1] if r else ""
def field(r, k):
    m = re.search(r"\b%s=(\S+)" % k, r); return m.group(1) if m else None
def secs(e):
    if e in ("-", None): return None
    d = 0
    if "-" in e: dd, e = e.split("-"); d = int(dd)
    h, m, s = (int(x) for x in e.split(":")); return d * 86400 + h * 3600 + m * 60 + s
rows = []
for p in ("1a", "1b", "2a", "2b", "3a", "3b", "4a", "4b"):
    ip = "suite13t_s5a_v17ip_" + p; ctl = "suite13t_s5a_v17_" + p
    ti, tc = tasks(ip), tasks(ctl)
    tb = tasks(ctl + "_bf1")
    for t, (stt, el) in sorted(ti.items()):
        if stt != "COMPLETED": continue
        a = res(ip, t)
        if not a: continue
        b = res(ctl + "_bf1", t) if t in tb else res(ctl, t)
        cel = tb[t][1] if t in tb else (tc.get(t, ("", "-"))[1])
        k = a.split()[0]; s = a.split()[1]
        rows.append((k, s, field(a, "status"), field(a, "P"), field(a, "lat_call_sum_ns"), secs(el),
                     field(b, "status") if b else "NONE", field(b, "P") if b else None, field(b, "lat_call_sum_ns") if b else None, secs(cel),
                     field(a, "it") , a))
pr, lr, tr = [], [], []
for r in rows:
    k, s, sa, pa, la, ea, sb, pb, lb, eb, it, a = r
    x = []
    if sa == "PASS" and sb == "PASS" and pa and pb and pa.isdigit() and pb.isdigit():
        pr.append(int(pa) / int(pb)); x.append("P %.3f" % (int(pa) / int(pb)))
    if sa == "PASS" and sb == "PASS" and la and lb and la.isdigit() and lb.isdigit():
        lr.append(int(la) / int(lb)); x.append("lat %.3f" % (int(la) / int(lb)))
    if ea and eb: tr.append(ea / eb); x.append("time %.2f" % (ea / eb))
    print("%-20s s%s  ip %-12s P=%-6s it=%-3s | v17t8 %-12s P=%-6s | %s" % (k, s, sa, pa, it, sb, pb, " ".join(x)))
g = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
print("tasks %d; ip PASS %d; v17t8 PASS %d" % (len(rows), sum(r[2] == "PASS" for r in rows), sum(r[6] == "PASS" for r in rows)))
print("P ratio: n %d geomean %.3f median %.3f range %.3f-%.3f" % (len(pr), g(pr), st.median(pr) if pr else 0, min(pr or [0]), max(pr or [0])))
print("call latency ratio: n %d geomean %.3f median %.3f" % (len(lr), g(lr), st.median(lr) if lr else 0))
print("task wall time ratio: n %d median %.2f" % (len(tr), st.median(tr) if tr else 0))
