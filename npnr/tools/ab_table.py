#!/usr/bin/env python3
"""ab_table.py REQUEST [REQUEST ...] -- the suite A/B against flow v14: for each farm result request (np_NAME as it
lands on origin/claude/cluster, e.g. np_np_v14ab_p), every task's result line (status, P, rule, bits, draws) beside
flow v14's own seed-1 P for that kernel (npnr/data/specs/v14s1/K_s1.spec's header).  Prints one row per kernel, then
per request: tasks done, PASS counts (theirs and v14's), the geometric mean of P / P_v14 over kernels both PASS.
Run from the repo (it reads git objects, so `git fetch origin claude/cluster` first)."""
import math
import os
import re
import subprocess
import sys

REF = "origin/claude/cluster"


def git(*a):
    r = subprocess.run(["git"] + list(a), capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else ""


def field(line, key):
    m = re.search(r"\b%s=(\S+)" % key, line)
    return m.group(1) if m else None


def v14():
    """kernel -> (P or None, status, lat_call_sum_ns or None), from flow v14's own farm result line (the spec's header
    names the request and task) or, failing that, the header itself"""
    out = {}
    d = "npnr/data/specs/v14s1"
    for f in sorted(os.listdir(d)):
        if not f.endswith(".spec"):
            continue
        head = open(os.path.join(d, f)).readline()
        k = re.match(r"(.*)_s1\.spec$", f).group(1)
        m = re.search(r"farm results (\S+)/(\d+)\)", head)
        line = ""
        if m:
            res = git("show", "%s:results/%s/%s/result.txt" % (REF, m.group(1), m.group(2))).strip()
            line = res.splitlines()[-1] if res else ""
        if line:
            p = field(line, "P")
            lat = field(line, "lat_call_sum_ns")
            out[k] = (int(p) if p and p.isdigit() else None, field(line, "status") or "?",
                      int(lat) if lat and lat.isdigit() else None)
        else:
            mp = re.search(r"P=(\d+)", head)
            out[k] = (int(mp.group(1)) if mp else None, "PASS" if "PASS" in head else "?", None)
    return out


def v14_seeds():
    """kernel -> {seed: P} over every flow v14 part on the cluster branch (suite13t_s5a_v14_<s><a|b>[_r1|_pr]), PASS
    lines with a period only; a resume part's line wins over its part's"""
    out = {}
    parts = [l.rsplit("/", 1)[-1] for l in git("ls-tree", "--name-only", REF, "results/").split()]
    parts = sorted(p for p in parts if re.match(r"suite13t_s5a_v14_\d[ab](_r1|_pr)?$", p))
    for part in parts:
        for t in [l.rsplit("/", 1)[-1] for l in git("ls-tree", "--name-only", REF, "results/%s/" % part).split()]:
            if not t.isdigit():
                continue
            res = git("show", "%s:results/%s/%s/result.txt" % (REF, part, t)).strip()
            line = res.splitlines()[-1] if res else ""
            f = line.split()
            if len(f) < 3 or field(line, "status") != "PASS":
                continue
            pv = field(line, "P")
            if pv and pv.isdigit() and f[1].isdigit():
                out.setdefault(f[0], {})[int(f[1])] = int(pv)
    return out


def results(req):
    rows = {}
    tasks = [l.rsplit("/", 1)[-1] for l in git("ls-tree", "--name-only", REF, "results/%s/" % req).split()]
    for t in tasks:
        if not t.isdigit():
            continue
        txt = git("show", "%s:results/%s/%s/task.txt" % (REF, req, t))
        res = git("show", "%s:results/%s/%s/result.txt" % (REF, req, t)).strip()
        m = re.search(r"kernel (\S+) seed", txt)
        if not m:
            continue
        k = m.group(1)
        line = res.splitlines()[-1] if res else ""
        g = lambda key: field(line, key)
        rows[k] = {"status": g("status") or ("RUNNING/LOST" if not line else "?"), "P": g("P"), "rule": g("rule"),
                   "bits": g("bits"), "draws": g("draws"), "it": g("it"), "lat": g("lat_call_sum_ns")}
    return rows


def main():
    ref = v14()
    seeds = v14_seeds()
    for req in sys.argv[1:]:
        rows = results(req)
        print("== %s: %d of %d tasks with a result" % (req, sum(1 for r in rows.values() if r["status"] not in
                                                                ("RUNNING/LOST",)), len(ref)))
        lr, ll, lm = [], [], []
        npass = nv = 0
        for k in sorted(ref):
            pv, sv, lv = ref[k]
            r = rows.get(k)
            if r is None:
                print("  %-22s v14 P %6s lat %7s %s | (no task yet)" % (k, pv, lv, sv))
                continue
            p = int(r["P"]) if r["P"] and r["P"].isdigit() else None
            lat = int(r["lat"]) if r["lat"] and r["lat"].isdigit() else None
            ratio = "%.3f" % (p / pv) if p and pv else "-"
            lratio = "%.3f" % (lat / lv) if lat and lv else "-"
            sp = seeds.get(k, {})
            mean = sum(sp.values()) / len(sp) if sp else None
            mratio = "%.3f" % (p / mean) if p and mean else "-"
            print("  %-22s v14 P %6s lat %7s %s | %-6s P %6s (%s; v14 mean of %d seeds %s: %s) lat %7s (%s) rule %s bits %s "
                  "draws %s it %s" % (k, pv, lv, sv, r["status"], r["P"], ratio, len(sp), "%.0f" % mean if mean else "-",
                                      mratio, r["lat"], lratio, r["rule"], r["bits"], r["draws"], r["it"]))
            if r["status"] == "PASS" and p and mean:
                lm.append(math.log(p / mean))
            if r["status"] != "RUNNING/LOST":
                npass += r["status"] == "PASS"
                nv += sv == "PASS"
            both = r["status"] == "PASS" and sv == "PASS"
            if both and p and pv:
                lr.append(math.log(p / pv))
            elif both and lat and lv:
                ll.append(math.log(lat / lv))
        gm = lambda v: math.exp(sum(v) / len(v))
        print("  PASS %d (v14 %d on the same kernels)" % (npass, nv))
        if lr:
            print("  geomean P / P_v14 over %d kernels both PASS with a period: %.3f (%+.1f %%)" % (
                len(lr), gm(lr), 100 * (gm(lr) - 1)))
        if lm:
            print("  geomean P / (v14's mean over its seeds) over %d kernels: %.3f (%+.1f %%)" % (
                len(lm), gm(lm), 100 * (gm(lm) - 1)))
        if ll:
            print("  geomean call latency / v14's over %d kernels both PASS without one: %.3f (%+.1f %%)" % (
                len(ll), gm(ll), 100 * (gm(ll) - 1)))


if __name__ == "__main__":
    main()
