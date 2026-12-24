#!/usr/bin/env python3
"""v25_suite_rows.py -- the suite result line of every route in flow v25's headline (research/data/headline38/smax/
tasks_ours.txt's 148 specs + share_test_2's 4 v22 specs), for comparing a later flow's suite run like with like.

Each spec's first line names the suite task that shipped it: "(farm results NAME/T)".  NAME is a farm request
(origin/claude/cluster:results/NAME/T/result.txt) or one of three local names: part = suite13t_s5a_v23mc (v24's
video_filter), u4part = suite13t_s5a_v24u4r (v25's x4 routes), v22f_res = research/data/storegen/results_v22f.
A row counts only if the result line's sdf= equals the spec's SDF= (the shipped route itself).  Prints a TSV:
kernel seed spec source status sdf_match lat_call_sum_ns P luts ceret_int_ps."""
import os, re, subprocess, sys

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
ALIAS = {"part": "suite13t_s5a_v23mc", "u4part": "suite13t_s5a_v24u4r"}


def result_line(name, t):
    if name == "v22f_res":
        p = os.path.join(REPO, "research", "data", "storegen", "results_v22f", t, "result.txt")
        return open(p).read().split("\n")[0] if os.path.exists(p) else ""
    r = subprocess.run(["git", "-C", REPO, "show", "origin/claude/cluster:results/%s/%s/result.txt" % (ALIAS.get(name, name), t)],
                       capture_output=True, text=True)
    return r.stdout.split("\n")[0] if r.returncode == 0 else ""


specs = []
for l in open(os.path.join(REPO, "research", "data", "headline38", "smax", "tasks_ours.txt")):
    if l.startswith("#") or not l.strip():
        continue
    k, s, spec = l.rstrip("\n").split("\t")[:3]
    specs.append((k, s, spec))
specs += [("share_test_2", str(s), "research/data/suite/board/v22/share_test_2_s%d.spec" % s) for s in range(1, 5)]
print("kernel\tseed\tspec\tsource\tstatus\tsdf_match\tlat_call_sum_ns\tP\tluts\tceret_int_ps")
for k, s, spec in specs:
    t = open(os.path.join(REPO, spec)).read()
    m = re.search(r"farm results ([A-Za-z0-9_]+)/(\d+)\)", t.split("\n")[0])
    want = re.search(r"^SDF=(\S+)", t, re.M)
    if not m:
        print("\t".join([k, s, spec, "NO-SOURCE"] + ["NA"] * 6)); continue
    line = result_line(m.group(1), m.group(2))
    kv = dict(re.findall(r"(\w+)=(\S+)", line))
    ok = "yes" if want and kv.get("sdf") == want.group(1) else "NO(%s/%s)" % (kv.get("sdf"), want.group(1) if want else None)
    print("\t".join([k, s, spec, "%s/%s" % m.groups(), kv.get("status", "MISSING"), ok] +
                    [kv.get(x, "NA") for x in ("lat_call_sum_ns", "P", "luts", "ceret_int_ps")]))
