#!/usr/bin/env python3
"""ab_tf.py -- tripfuse_a (arm) vs flow v28's rows on the same task numbers (suite_v27; fold_v28a for its 28 tasks; the
two q-half reruns t83 / t90 from research/data/ceret/qhalf), plus the local collatz / collatz64 tasks 9-16.
Prints per-task rows (tab-separated) to argv[1] and a per-kernel summary to stdout."""
import os, re, statistics as st, subprocess, sys

R = "/tmp/bot/repo"
FOLD = set(list(range(5, 9)) + list(range(29, 33)) + list(range(37, 41)) + list(range(93, 97)) + list(range(109, 113))
           + list(range(125, 129)) + list(range(149, 153)))


def show(path):
    p = subprocess.run(["git", "-C", R, "show", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return p.stdout if p.returncode == 0 else None


def parse(txt):
    if not txt:
        return None
    for l in txt.splitlines():
        if "status=" in l:
            d = {"line": l}
            m = re.match(r"^(\S+) (\d+) status=(\S+)", l)
            if m:
                d.update(kernel=m.group(1), seed=int(m.group(2)), status=m.group(3))
            else:
                d.update(status=re.search(r"status=(\S+)", l).group(1))
            for k in ("P", "lat_call_sum_ns", "luts"):
                m = re.search(r"\b%s=(\d+)" % k, l)
                d[k] = int(m.group(1)) if m else None
            d["clean"] = "rule=clean" in l and "bits=EQUIVALENT" in l
            d["form"] = (re.search(r"form=(\S+)", l) or [None, None])[1]
            return d
    return None


def control(t):
    if t in (83, 90):
        return parse(open("%s/research/data/ceret/qhalf/t%d_result.txt" % (R, t)).read())
    return parse(show("results/%s/%d/result.txt" % ("fold_v28a" if t in FOLD else "suite_v27", t)))


def arm(t):
    if 9 <= t <= 16:
        p = "%s/research/data/tripfuse/local_a/t%d_result.txt" % (R, t)
        return parse(open(p).read()) if os.path.exists(p) else None
    if t == 84:   # the farm lost tripfuse_a task 84; rerun as tripfuse_a_r1 (body unchanged)
        return parse(show("results/tripfuse_a_r1/84/result.txt"))
    return parse(show("results/tripfuse_a/%d/result.txt" % t))


src = open(R + "/research/data/tripfuse/tripfuse_a.sh").read()
KS = re.search(r"^KS=\((.*?)\)", src, re.M).group(1).split()
SS = re.search(r"^SS=\((.*?)\)", src, re.M).group(1).split()
tasks = [t for t in range(1, 153) if KS[t - 1] not in ("digitdiv", "digitsum", "single_loop")]
rows, per = [], {}
with open(sys.argv[1], "w") as f:
    f.write("task\tkernel\tseed\tarm_status\tarm_clean\tarm_P\tarm_lat\tarm_luts\tarm_form\tctl_status\tctl_P\tctl_lat\tctl_luts\tctl_form\n")
    for t in tasks:
        a, c = arm(t), control(t)
        k, s = KS[t - 1], SS[t - 1]
        g = lambda d, x: (d or {}).get(x)
        f.write("\t".join(str(x) for x in (t, k, s, g(a, "status"), g(a, "clean"), g(a, "P"), g(a, "lat_call_sum_ns"),
                                           g(a, "luts"), g(a, "form"), g(c, "status"), g(c, "P"), g(c, "lat_call_sum_ns"),
                                           g(c, "luts"), g(c, "form"))) + "\n")
        per.setdefault(k, []).append((t, a, c))
n_back = n_pass = 0
ratios, lutr = [], []
print("kernel     n_arm  arm_ok  lat arm/ctl (seeds both PASS)  per-seed ratios            luts arm/ctl")
for k, lst in per.items():
    back = [x for x in lst if x[1]]
    ok = [x for x in back if x[1].get("status") == "PASS" and x[1].get("clean")]
    both = [x for x in ok if x[2] and x[2].get("status") == "PASS" and x[2].get("lat_call_sum_ns") and x[1].get("lat_call_sum_ns")]
    n_back += len(back); n_pass += len(ok)
    if not back:
        continue
    if both:
        ra = st.mean(x[1]["lat_call_sum_ns"] for x in both) / st.mean(x[2]["lat_call_sum_ns"] for x in both)
        per_seed = " ".join("%.2f" % (x[1]["lat_call_sum_ns"] / x[2]["lat_call_sum_ns"]) for x in both)
        lr = st.mean(x[1]["luts"] for x in both) / st.mean(x[2]["luts"] for x in both)
        if len(both) == 4:
            ratios.append(ra); lutr.append(lr)
        print("%-18s %d   %d   %.3f (%d)   %-26s %.3f" % (k, len(back), len(ok), ra, len(both), per_seed, lr))
    else:
        print("%-18s %d   %d   -   statuses %s" % (k, len(back), len(ok), [x[1].get("status") for x in back]))
gm = lambda v: (2.718281828 ** (sum(__import__("math").log(x) for x in v) / len(v))) if v else float("nan")
print("tasks back %d, PASS rule-clean %d; kernels with 4/4 paired: %d, geomean lat ratio %.3f, geomean luts ratio %.3f"
      % (n_back, n_pass, len(ratios), gm(ratios), gm(lutr)))
