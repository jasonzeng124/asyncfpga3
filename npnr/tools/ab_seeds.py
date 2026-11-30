#!/usr/bin/env python3
"""ab_seeds.py REQUEST [REQUEST ...] -- a farm A/B at any seed against flow v14's same kernel and seed: every task of
the requests (np_NAME on origin/claude/cluster; task.txt names "kernel K seed S") beside v14's own result for (K, S)
from its parts suite13t_s5a_v14_<s><a|b>[_r1|_pr] (a resume's line wins). Per seed and over all: PASS counts, the
geometric mean of P / P_v14 where both PASS with a period, and of call latency where both PASS and either has
no period (as ab_table.py). Run from
the repo after `git fetch origin claude/cluster`."""
import math
import re
import subprocess
import sys
from collections import defaultdict

REF = "origin/claude/cluster"


def git(*a):
    r = subprocess.run(["git"] + list(a), capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else ""


def field(line, key):
    m = re.search(r"\b%s=(\S+)" % key, line)
    return m.group(1) if m else None


def num(v):
    return int(v) if v and v.isdigit() else None


def lines(req):
    """(kernel, seed) -> (status, P, lat) for every task of request req with a task.txt"""
    out = {}
    for t in [l.rsplit("/", 1)[-1] for l in git("ls-tree", "--name-only", REF, "results/%s/" % req).split()]:
        if not t.isdigit():
            continue
        txt = git("show", "%s:results/%s/%s/task.txt" % (REF, req, t))
        res = git("show", "%s:results/%s/%s/result.txt" % (REF, req, t)).strip()
        line = res.splitlines()[-1] if res else ""
        m = re.search(r"kernel (\S+) seed (\d+)", txt)
        if m:
            k, s = m.group(1), int(m.group(2))
        else:  # flow v14's own parts: the result line starts "K S status=..."
            f = line.split()
            if len(f) < 2 or not f[1].isdigit():
                continue
            k, s = f[0], int(f[1])
        out[(k, s)] = (field(line, "status") or ("RUNNING/LOST" if not line else "?"), num(field(line, "P")),
                       num(field(line, "lat_call_sum_ns")))
    return out


def v14():
    out = {}
    parts = [l.rsplit("/", 1)[-1] for l in git("ls-tree", "--name-only", REF, "results/").split()]
    for part in sorted(p for p in parts if re.match(r"suite13t_s5a_v14_\d[ab](_r1|_pr)?$", p)):
        for key, v in lines(part).items():
            if v[0] == "PASS" or key not in out:
                out[key] = v
    return out


def main():
    ref = v14()
    gm = lambda v: math.exp(sum(v) / len(v))
    for req in sys.argv[1:]:
        rows = lines(req)
        per = defaultdict(lambda: {"p": [], "l": [], "n": 0, "nv": 0, "done": 0})
        for (k, s), (st, p, lat) in sorted(rows.items()):
            for key in (s, "all"):
                d = per[key]
                if st == "RUNNING/LOST":
                    continue
                d["done"] += 1
                vst, vp, vl = ref.get((k, s), ("?", None, None))
                d["n"] += st == "PASS"
                d["nv"] += vst == "PASS"
                if st == "PASS" and vst == "PASS":
                    if p and vp:
                        d["p"].append(math.log(p / vp))
                    elif lat and vl:  # as ab_table.py: latency where either has no period
                        d["l"].append(math.log(lat / vl))
        print("== %s" % req)
        for key in sorted(per, key=lambda x: (x == "all", x)):
            d = per[key]
            ps = "P %.3f (%+.1f %%) over %d" % (gm(d["p"]), 100 * (gm(d["p"]) - 1), len(d["p"])) if d["p"] else "P -"
            ls = "latency %.3f (%+.1f %%) over %d" % (gm(d["l"]), 100 * (gm(d["l"]) - 1), len(d["l"])) if d["l"] else "latency -"
            print("  seed %-3s tasks done %3d, PASS %3d (v14 %3d on them); %s; %s" % (key, d["done"], d["n"], d["nv"], ps, ls))


if __name__ == "__main__":
    main()
