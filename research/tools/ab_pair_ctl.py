#!/usr/bin/env python3
"""ab_pair_ctl.py REQ DIR -- the arm / same-checkout ctl ratio of an A/B whose tasks.txt (DIR/tasks.txt: kernel seed set arm)
holds both arms of each (kernel, seed). Reads origin/claude/cluster:results/REQ/N/result.txt (fetch first); writes nothing.
Per (kernel, seed): arm and ctl lat_call_sum_ns, status / bits / rule of each, ratio arm / ctl. Per kernel: geomean over the
seeds with both sides back, and the two decision tests of the A/B READMEs (1: no PASS / EQUIVALENT / clean lost against
the ctl; 2: no kernel's geomean above 1.03). A task with no result.txt is listed as missing (failed or running)."""
import math, re, subprocess, sys
from collections import defaultdict

REQ, D = sys.argv[1], sys.argv[2]


def res(i):
    r = subprocess.run(["git", "show", f"origin/claude/cluster:results/{REQ}/{i}/result.txt"], capture_output=True, text=True)
    if r.returncode or not r.stdout.strip():
        return None
    return dict(re.findall(r"(\w+)=(\S+)", r.stdout.splitlines()[0]))


tasks = [l.split() for l in open(f"{D}/tasks.txt").read().splitlines() if l.strip() and not l.startswith("#")]
side = defaultdict(dict)
for i, (k, s, st, arm) in enumerate(tasks, 1):
    side[(k, s)]["ctl" if arm == "ctl" else "arm"] = (i, res(i))
per, lost, missing = defaultdict(list), [], []
print("kernel\tseed\tarm_task\tarm_lat\tarm_status/bits/rule\tctl_task\tctl_lat\tctl_status/bits/rule\tratio")
for (k, s), d in sorted(side.items()):
    (ai, a), (ci, c) = d.get("arm", (None, None)), d.get("ctl", (None, None))
    for n, x in (("arm", (ai, a)), ("ctl", (ci, c))):
        if x[0] is not None and x[1] is None:
            missing.append(f"{k} s{s} {n} task {x[0]}")
    ratio = ""
    if a and c and a.get("lat_call_sum_ns", "NA") != "NA" and c.get("lat_call_sum_ns", "NA") != "NA":
        r = float(a["lat_call_sum_ns"]) / float(c["lat_call_sum_ns"])
        per[k].append(r)
        ratio = f"{r:.3f}"
    if a and c:
        for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
            if c.get(key) == good and a.get(key) != good:
                lost.append(f"{k} s{s} {key}={a.get(key)} (arm task {ai}; ctl task {ci} {good})")
    f = lambda x: "/".join(x.get(q, "?") for q in ("status", "bits", "rule")) if x else "-"
    print(f"{k}\t{s}\t{ai}\t{a.get('lat_call_sum_ns', '?') if a else '-'}\t{f(a)}\t{ci}\t"
          f"{c.get('lat_call_sum_ns', '?') if c else '-'}\t{f(c)}\t{ratio}")
print("\n# per kernel: geomean arm / ctl over the seeds with both sides back (test 2: none above 1.03)")
for k, rs in sorted(per.items()):
    g = math.exp(sum(map(math.log, rs)) / len(rs))
    print(f"{k}\t{len(rs)} seeds\tgeomean {g:.3f}\trange {min(rs):.3f}-{max(rs):.3f}{chr(9) + 'ABOVE 1.03' if g > 1.03 else ''}")
print(f"\n# test 1 (nothing lost against the ctl): {'none lost' if not lost else '; '.join(lost)}")
print(f"# missing results: {', '.join(missing) if missing else 'none'}")
