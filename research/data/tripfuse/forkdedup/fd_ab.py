#!/usr/bin/env python3
"""fd_ab.py -- forkdd_a (arm + cut + BDC_FORK_DEDUP=1) against tripcut_a (arm + cut), same task numbers.  Latency sums.
forkdd_a ran suite_x4.sh's old oshare.py, which could not place the knob's ulink_<F>_fd<j> links (x4=not-tried(unknown=N)),
so the x2 forms are compared (each line's own x2: lat_call_sum_ns for a form=x2 line, x2_lat_call_sum_ns for form=x4),
and the shipped forms where both chose the same.  Per kernel: mean / mean over the tasks both PASS-clean."""
import re, statistics as st, subprocess, math

def row(req, t):
    p = subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%d/result.txt" % (req, t)], capture_output=True, text=True)
    ls = [l for l in p.stdout.splitlines() if "status=" in l]
    if not ls:
        return None
    l = ls[-1]; d = dict(re.findall(r"(\w+)=(\S+)", l))
    d["k"], d["s"] = l.split()[0], l.split()[1]
    d["ok"] = d.get("status") == "PASS" and d.get("rule") == "clean" and d.get("bits") == "EQUIVALENT"
    d["x2"] = int(d["lat_call_sum_ns"]) if d.get("form") == "x2" and d.get("lat_call_sum_ns", "").isdigit() else \
        (int(d["x2_lat_call_sum_ns"]) if d.get("x2_lat_call_sum_ns", "").isdigit() else None)
    d["lat"] = int(d["lat_call_sum_ns"]) if d.get("lat_call_sum_ns", "").isdigit() else None
    return d

src = open("research/cluster/requests/forkdd_a.sh").read()
arr = re.search(r"#CLUSTER array=(\S+)", src).group(1)
tasks = [t for part in arr.split(",") for t in (range(int(part.split("-")[0]), int(part.split("-")[1]) + 1) if "-" in part else [int(part)])]
per = {}
print("task kernel s | dedup: status form lat x2 x4note luts | cut: form lat x2 luts | x2 d/c  shipped d/c")
for t in tasks:
    d, c = row("forkdd_a", t), row("tripcut_a", t)
    if not d:
        continue
    x4n = d.get("x4", "-")
    r2 = (d["x2"] / c["x2"]) if d["ok"] and c and c["ok"] and d["x2"] and c["x2"] else None
    rs = (d["lat"] / c["lat"]) if d["ok"] and c and c["ok"] and d.get("form") == c.get("form") else None
    print("%3d %-18s %s | %s %s %s %s %s %s | %s %s %s %s | %s %s" % (t, d["k"], d["s"], d.get("status"), d.get("form"), d["lat"], d["x2"],
          x4n, d.get("luts"), c and c.get("form"), c and c["lat"], c and c["x2"], c and c.get("luts"),
          "%.3f" % r2 if r2 else "-", "%.3f" % rs if rs else "-"))
    if r2:
        per.setdefault(d["k"], []).append((d["x2"], c["x2"], int(d.get("luts", 0)), int(c.get("luts", 0))))
print()
g = []
for k, v in per.items():
    r = st.mean(a for a, _, _, _ in v) / st.mean(b for _, b, _, _ in v)
    lr = st.mean(a for _, _, a, _ in v) / st.mean(b for _, _, _, b in v)
    g.append(r)
    print("%-18s n=%d  x2 dedup / cut %.3f   luts %.3f" % (k, len(v), r, lr))
if g:
    print("geomean over %d kernels (any n): %.3f" % (len(g), math.exp(sum(map(math.log, g)) / len(g))))
