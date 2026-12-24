#!/usr/bin/env python3
"""cut_ab.py -- tripcut_a (arm + the rule-E lap cut, the flow v29 candidate) per task against the arm (tripfuse_a, as
ab_tf.py reads it) and flow v28 (ab_tf.py's control rows), same task numbers, latency summed over the calls.
Rows (tab-separated) to argv[1]; per-kernel summary to stdout.  Kernel ratios are mean/mean over the seeds where all
three are PASS; the geomean is over kernels with 4 such seeds."""
import math, os, re, statistics as st, sys
sys.argv, out = sys.argv[:1] + ["/dev/null"], sys.argv[1]
_stdout, sys.stdout = sys.stdout, open(os.devnull, "w")
import ab_tf                                    # its module body writes rows to argv[1] and prints; both discarded
sys.stdout = _stdout


def cut(t):
    return ab_tf.parse(ab_tf.show("results/tripcut_a/%d/result.txt" % t))


ok = lambda d: bool(d) and d.get("status") == "PASS" and d.get("clean") and d.get("lat_call_sum_ns")
per = {}
with open(out, "w") as f:
    f.write("task\tkernel\tseed\tcut_status\tcut_lat\tcut_form\tarm_lat\tarm_form\tv28_lat\tv28_form\n")
    for t in ab_tf.tasks:
        c, a, v = cut(t), ab_tf.arm(t), ab_tf.control(t)
        k, s = ab_tf.KS[t - 1], ab_tf.SS[t - 1]
        g = lambda d, x: (d or {}).get(x)
        f.write("\t".join(str(x) for x in (t, k, s, g(c, "status") if c else None, g(c, "lat_call_sum_ns"), g(c, "form"),
                                           g(a, "lat_call_sum_ns"), g(a, "form"), g(v, "lat_call_sum_ns"), g(v, "form"))) + "\n")
        per.setdefault(k, []).append((t, c, a, v))
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
r_cv, r_ca, r_av, back, bad = [], [], [], 0, []
print("%-16s %-4s %-9s %-9s %-9s  per seed cut/v28" % ("kernel", "n", "cut/v28", "cut/arm", "arm/v28"))
for k, lst in per.items():
    got = [x for x in lst if x[1]]
    back += len(got)
    bad += ["%s t%d %s" % (k, x[0], x[1].get("status")) for x in got if not ok(x[1])]
    both = [x for x in got if ok(x[1]) and ok(x[2]) and ok(x[3])]
    if not got:
        continue
    if not both:
        print("%-16s %d/%d  -" % (k, len(got), len(lst)))
        continue
    m = lambda i: st.mean(x[i]["lat_call_sum_ns"] for x in both)
    cv, ca, av = m(1) / m(3), m(1) / m(2), m(2) / m(3)
    if len(both) == 4:
        r_cv.append(cv); r_ca.append(ca); r_av.append(av)
    print("%-16s %d/%d  %.3f     %.3f     %.3f     %s" % (k, len(both), len(lst), cv, ca, av,
          " ".join("%.2f" % (x[1]["lat_call_sum_ns"] / x[3]["lat_call_sum_ns"]) for x in both)))
print("tasks back %d; not PASS-clean: %s" % (back, bad or "none"))
print("kernels with 4/4: %d; geomean cut/v28 %.3f, cut/arm %.3f, arm/v28 %.3f" % (len(r_cv), gm(r_cv), gm(r_ca), gm(r_av)))
