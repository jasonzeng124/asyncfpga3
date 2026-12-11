#!/usr/bin/env python3
"""farm_diff.py -- audit T260: suite_v27 vs suite_v26 task by task (same kernel, seed, env; claude/cluster results), the
inventories that should NOT change with the link cell: the C-element gate's n_ce on each build, the search's candidate /
modelled counts, the race step's verdict kind, the line count.  A v27 count below v26's on the same task is a tool that
lost something.  Reads git objects of origin/claude/cluster only."""
import re, subprocess, sys, collections
REF = "origin/claude/cluster"
def show(p):
    r = subprocess.run(["git", "show", "%s:%s" % (REF, p)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
ls = subprocess.run(["git", "ls-tree", "--name-only", REF, "results/suite_v27/"], capture_output=True, text=True).stdout.split()
tasks = sorted(int(x.rsplit("/", 1)[1]) for x in ls if x.rsplit("/", 1)[1].isdigit())
print("task\tkernel\tseed\tv27_status\tn_ce26\tn_ce27\tsearch26\tsearch27\tlines26\tlines27\tsearch_chosen26\tsearch_chosen27")
agg = collections.Counter()
for t in tasks:
    r27 = show("results/suite_v27/%d/result.txt" % t)
    if not r27 or "status=" not in r27: continue
    row = [t]
    tk = show("results/suite_v27/%d/task.txt" % t) or ""
    m = re.search(r"kernel (\S+) seed (\d+)", tk); row += [m.group(1), m.group(2)] if m else ["?", "?"]
    row.append((re.search(r"status=(\S+)", r27) or [None, "?"])[1])
    vals = {}
    for v in ("suite_v26", "suite_v27"):
        vv = v
        if v == "suite_v26":                      # the v26 row: suite_v26, else its reruns v26b / v26br / v26c
            for vv in ("suite_v26", "suite_v26b", "suite_v26br", "suite_v26c"):
                if show("results/%s/%d/auto/log.txt" % (vv, t)): break
        log = show("results/%s/%d/auto/log.txt" % (vv, t)) or ""
        nce = sorted(set(re.findall(r"CERET_GATE \S+ n_ce=(\d+)", log)))
        s = show("results/%s/%d/auto/search.txt" % (vv, t)) or ""
        m = re.search(r"all sites: (\d+) candidates, (\d+) modelled", s)
        ch = (re.search(r"^chosen: (.*?) ->", s, re.M) or [None, "NA"])[1]
        ln = (re.search(r"^(\d+) lines,", log, re.M) or [None, "?"])[1]
        vals[v] = (",".join(nce) or "-", "%s/%s" % (m.group(2), m.group(1)) if m else "-", ln, ch)
    a, b = vals["suite_v26"], vals["suite_v27"]
    row += [a[0], b[0], a[1], b[1], a[2], b[2], a[3], b[3]]
    print("\t".join(str(x) for x in row))
    if a[1] != "-" and b[1] != "-" and a[1] != b[1]: agg["search_count_differs"] += 1
    if a[0] != b[0]: agg["n_ce_differs"] += 1
    agg["tasks"] += 1
print("#", dict(agg), file=sys.stderr)
