#!/usr/bin/env python3
"""comp_ab.py ROWS.tsv -- the flow v29 candidate COMPOSITION (v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 +
BDC_TRIP_SPLIT=3 + X4_ALWAYS=1) per task, against tripcut_a (the arm + cut), the arm (tripfuse_a) and flow v28, same task
numbers, latency summed over the calls.  The composition's row of a task comes from the request that ran that body:
  x4all_a / x4all_b  -- the 9 kernels with an x4 fixture (X4_ALWAYS can pick another form there);
  tripsplit3_a       -- image_resize, share_test_2 (=3 changes them, no x4 form); tasks 72 / 113 / 114 from their local reruns (114: the =1 pilot);
  tripcut_a          -- every other kernel: the composition emits the arm + cut's netlist byte for byte and has no x4
                        form, so its route is the arm + cut's.
Kernel ratios: mean / mean over the seeds where all four are PASS-clean; geomean over kernels with 4 such seeds."""
import math, os, re, statistics as st, sys
sys.argv, out = sys.argv[:1] + ["/dev/null"], sys.argv[1]
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
_o, sys.stdout = sys.stdout, open(os.devnull, "w")
import ab_tf
sys.stdout = _o
X4 = {"countloop", "fold64", "horner", "iterative_sqrt", "lfsrfind", "quadrec", "twoloops", "varshift", "xorshift"}
S3 = {"image_resize", "share_test_2"}
LOCAL3 = {72: "local_split3/t72_tripsplit3_result.txt", 113: "local_split3/t113_tripsplit3_result.txt",
          # the =1 pilot's run (tripsplit.sh): =3 emits share_test_2 byte for byte as =1, and the route rebuilds under
          # =3's env at its sdf a81ebe28 (tfedge_comp1's local start test, 2026-12-13 22:41 UTC)
          114: "local_split/t114_tripsplit_result.txt"}


def farm(req, t):
    return ab_tf.parse(ab_tf.show("results/%s/%d/result.txt" % (req, t)))


def comp(t, k):
    if k in X4:
        return farm("x4all_a", t) or farm("x4all_b", t), "x4all"
    if k in S3:
        r = farm("tripsplit3_a", t)
        if (not r or r.get("status") != "PASS") and t in LOCAL3:
            p = os.path.join(ab_tf.R, "research/data/tripfuse", LOCAL3[t])
            return ab_tf.parse(open(p).read()), "tripsplit3_a(local)"
        return r, "tripsplit3_a"
    return farm("tripcut_a", t), "tripcut_a"


ok = lambda d: bool(d) and d.get("status") == "PASS" and d.get("clean") and d.get("lat_call_sum_ns")
per = {}
with open(out, "w") as f:
    f.write("task\tkernel\tseed\tsrc\tcomp_status\tcomp_lat\tcomp_form\tcut_lat\tcut_form\tarm_lat\tv28_lat\n")
    for t in ab_tf.tasks:
        k, s = ab_tf.KS[t - 1], ab_tf.SS[t - 1]
        c, src = comp(t, k)
        u, a, v = farm("tripcut_a", t), ab_tf.arm(t), ab_tf.control(t)
        g = lambda d, x: (d or {}).get(x)
        f.write("\t".join(str(x) for x in (t, k, s, src, g(c, "status"), g(c, "lat_call_sum_ns"), g(c, "form"),
                                           g(u, "lat_call_sum_ns"), g(u, "form"), g(a, "lat_call_sum_ns"),
                                           g(v, "lat_call_sum_ns"))) + "\n")
        per.setdefault(k, []).append((t, c, u, a, v))
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
R = {"cv": [], "cu": [], "uv": []}
back, bad = 0, []
print("%-18s %-5s %-8s %-8s %-8s  per seed comp/v28" % ("kernel", "n", "comp/v28", "comp/cut", "cut/v28"))
for k, lst in per.items():
    got = [x for x in lst if x[1]]
    back += len(got)
    bad += ["%s t%d %s" % (k, x[0], x[1].get("status")) for x in got if not ok(x[1])]
    both = [x for x in got if all(ok(x[i]) for i in (1, 2, 3, 4))]
    if not both:
        print("%-18s %d/%d" % (k, len(got), len(lst)))
        continue
    m = lambda i: st.mean(x[i]["lat_call_sum_ns"] for x in both)
    cv, cu, uv = m(1) / m(4), m(1) / m(2), m(2) / m(4)
    if len(both) == 4:
        R["cv"].append(cv); R["cu"].append(cu); R["uv"].append(uv)
    print("%-18s %d/%d   %.3f    %.3f    %.3f     %s" % (k, len(both), len(lst), cv, cu, uv,
          " ".join("%.2f" % (x[1]["lat_call_sum_ns"] / x[4]["lat_call_sum_ns"]) for x in both)))
print("tasks with a composition row %d; not PASS-clean: %s" % (back, bad or "none"))
print("kernels with 4/4: %d; geomean comp/v28 %.3f, comp/cut %.3f, cut/v28 %.3f" % (len(R["cv"]), gm(R["cv"]), gm(R["cu"]), gm(R["uv"])))
