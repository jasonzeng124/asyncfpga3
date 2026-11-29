#!/usr/bin/env python3
"""own_pair_cmp.py (audit): same-(kernel, seed) P ratios between two flows, straight from the farm's raw result lines.

    python3 -I own_pair_cmp.py --commit CLUSTER_COMMIT --old PART[,PART...] --new PART[,PART...] [--seeds 1,2]
                               [--fixtures DIR]

A later part supersedes an earlier one for the same (kernel, seed), within each side. A pair counts when both sides are
status=PASS, rule=clean and have a numeric P. Ratio = P_new / P_old. Memory kernels are classified by the audit itself:
a kernel whose fixture (DIR/<k>/comp/handshake_transformed.mlir, default the research worktree's
cloud/fixtures/frontend) has a memref argument. Prints per pair, geometric means / medians over all, loop and memory
kernels, and the pairs left out with their reason. No research code imported.
"""
import argparse
import math
import os
import re
import statistics as st
import subprocess

ap = argparse.ArgumentParser()
ap.add_argument("--commit", required=True)
ap.add_argument("--old", required=True)
ap.add_argument("--new", required=True)
ap.add_argument("--seeds", default="")
ap.add_argument("--fixtures", default="/tmp/bot/wt-rhead/cloud/fixtures/frontend")
ap.add_argument("--repo", default="/tmp/bot/repo")
a = ap.parse_args()
git = lambda *c: subprocess.run(["git", "-C", a.repo] + list(c), capture_output=True, text=True).stdout


def lines(parts):
    best = {}
    for part in parts.split(","):
        base = "results/%s/" % part
        tasks = [t for t in git("ls-tree", "--name-only", a.commit, base).split() if t.rstrip("/").split("/")[-1].isdigit()]
        for t in sorted(tasks, key=lambda s: int(s.rstrip("/").split("/")[-1])):
            for l in git("show", "%s:%s/result.txt" % (a.commit, t.rstrip("/"))).splitlines():
                w = l.split()
                if len(w) >= 3 and "status=" in l:
                    best[(w[0], w[1])] = dict(re.findall(r"(\w+)=(\S+)", l))
    return best


def ok(kv):
    return kv.get("status") == "PASS" and kv.get("rule") == "clean" and kv.get("P", "").isdigit()


def is_mem(k):
    f = os.path.join(a.fixtures, k, "comp", "handshake_transformed.mlir")
    if not os.path.exists(f):
        return None
    head = open(f).read(20000)
    m = re.search(r"func\.func @\w+\(([^)]*)\)", head) or re.search(r"handshake\.func @\w+\(([^)]*)\)", head)
    return bool(m and "memref" in m.group(1))


old, new = lines(a.old), lines(a.new)
seeds = set(a.seeds.split(",")) if a.seeds else None
pairs, left = [], []
for key in sorted(set(old) | set(new)):
    if seeds and key[1] not in seeds:
        continue
    o, n = old.get(key), new.get(key)
    if o is None or n is None:
        left.append("%s s%s: only in %s" % (key[0], key[1], "new" if o is None else "old"))
        continue
    if not (ok(o) and ok(n)):
        left.append("%s s%s: old %s/%s/P=%s new %s/%s/P=%s" % (key[0], key[1], o.get("status"), o.get("rule"), o.get("P"),
                                                              n.get("status"), n.get("rule"), n.get("P")))
        continue
    pairs.append((key[0], key[1], int(o["P"]), int(n["P"]), int(n["P"]) / int(o["P"]), is_mem(key[0])))
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
for k, s, po, pn, r, m in pairs:
    print("%-22s s%s  old %6d  new %6d  ratio %.3f  %s" % (k, s, po, pn, r, "memory" if m else "loop" if m is False else "?"))
for name, sel in (("all", lambda m: True), ("loop", lambda m: m is False), ("memory", lambda m: m is True)):
    v = [p[4] for p in pairs if sel(p[5])]
    if v:
        print("%-7s pairs %3d  geomean %.3f  median %.3f" % (name, len(v), gm(v), st.median(v)))
print("left out %d:" % len(left))
for x in left:
    print("  " + x)
